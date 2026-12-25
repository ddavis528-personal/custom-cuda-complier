// A cut-down compiler front end, for the device and for the host (AR 609,
// CP-117 (a), CP-118): a small-C-subset compiler to stack bytecode. A lexer, a
// symbol hash table over an arena, an iterative precedence-climbing
// expression parser and a statement parser, each with its own explicit stack,
// since CCV's frames are fixed and recursion is a compile error; code
// generation with constant folding, short-circuit && and ||, forward calls
// and break and continue chains. The phases are real calls and returns.
//
// The language: a file is functions `int f(int a, int b) { ... }`; a
// statement is a block, `int x [= e];`, `x = e;`, `e;`, `if (e) s [else s]`,
// `while (e) s`, `break;`, `continue;` or `return e;`. An expression has the
// binary operators || && | ^ & == != < <= > >= << >> + - * / % (C's
// precedence, left associative), unary - ! ~, numbers (decimal or 0x),
// names, calls and parentheses. Comments run from // to the line's end.
//
// Thread t compiles source files t, t + 1, ... (mod NF) of src_data.h into
// its own code buffer, CODE_MAX bytes a file, and writes each file's RES words.
// Everything is 32-bit integer arithmetic, so the host's bytes are the device's.
#ifndef FRONTEND_H
#define FRONTEND_H
#ifndef CCV_HD
#define CCV_HD
#endif
#ifndef CCV_DATA
#define CCV_DATA
#endif
#ifndef CCV_NOINLINE
#define CCV_NOINLINE __attribute__((noinline))
#endif
#include "src_data.h"
#ifdef FE_TRACE                             // the host's debugging aid: where each error is
#include <stdio.h>
#define ERR(w) (fprintf(stderr, "err at frontend.h:%d, source line %d, token %d\n", __LINE__, \
                        (w)->line, (w)->tok), (w)->err++)
#else
#define ERR(w) ((w)->err++)
#endif

#define MAXSYM 512          // the hash table's slots, a power of two
#define ARENA 4096          // name bytes a file
#define MAXUNDO 256         // scope bindings live at once
#define MAXST 64            // statement nesting
#define MAXOP 96            // pending operators and open parentheses
#define MAXFN 64            // functions a file
#define CODE_MAX 4096       // bytecode bytes a file
#define RES 8               // result words a file

// Tokens. The binary operators are consecutive, in precedence order.
enum {
  T_EOF, T_NUM, T_ID, T_INT, T_IF, T_ELSE, T_WHILE, T_RETURN, T_BREAK, T_CONTINUE,
  T_LP, T_RP, T_LB, T_RB, T_COMMA, T_SEMI, T_ASSIGN, T_NOT, T_TILDE, T_BAD,
  T_OROR, T_ANDAND, T_OR, T_XOR, T_AND, T_EQ, T_NE, T_LT, T_LE, T_GT, T_GE,
  T_SHL, T_SHR, T_ADD, T_SUB, T_MUL, T_DIV, T_MOD
};
// Bytecode. A binary operator's opcode is OP_BIN + its token - T_OR.
enum {
  OP_PUSH8 = 1, OP_PUSH32, OP_LOAD, OP_STORE, OP_POP, OP_JZ, OP_JMP, OP_JFK, OP_JTK,
  OP_CALL, OP_RET, OP_ENTER, OP_BOOL, OP_NEG, OP_NOT, OP_BNOT, OP_BIN = 32
};
// Symbol kinds.
enum { S_FREE, S_NAME, S_KW, S_FUNC, S_LOCAL };
// Statement frames.
enum { F_FUNC, F_BLOCK, F_IF, F_ELSE, F_WHILE };
// Operator-stack entries other than binary operators (which are their tokens).
enum { O_BASE = 1, O_PAREN, O_CALL, O_NEG, O_NOT, O_BNOT };

typedef struct { unsigned hash; int name, len, kind, val, depth; } Sym;
typedef struct { int sym, kind, val, depth; } Undo;
typedef struct { int kind, a, b, c, d; } Frame;
typedef struct { int op, fix, fn, argc; } OpEnt;
typedef struct { int start, isc, val; } Val;   // an operand: where its code starts, its constant

typedef struct {
  Sym sym[MAXSYM];
  Undo undo[MAXUNDO];
  Frame st[MAXST];
  OpEnt ops[MAXOP];
  Val vs[MAXOP];                           // the operands of the expression being parsed
  int vsp;
  int fn_sym[MAXFN], fn_pos[MAXFN], fn_arity[MAXFN];
  int calls[MAXFN * 8], ncalls;           // call sites: code position of the fn byte
  char arena[ARENA];
  int narena, nsym, nfn, nundo, depth, nslot, maxslot;
  const char *src;
  int pos, line, ntok, err;
  int tok, val;                            // the current token
  int ntk, nval, npos;                     // the next one, and where it ends
  unsigned char *code;
  int pc;
} Work;

// The keywords, in token order from T_INT, each ended by a space.
CCV_DATA const char fe_kw[] = "int if else while return break continue ";

static CCV_HD inline unsigned fnv(unsigned h, unsigned c) { return (h ^ c) * 16777619u; }

// The symbol a name interns to: found, or added as S_NAME.
static CCV_HD CCV_NOINLINE int intern(Work *w, const char *s, int len, unsigned h) {
  int i = (int)(h & (MAXSYM - 1));
  for (;;) {
    Sym *y = &w->sym[i];
    if (y->kind == S_FREE) break;
    if (y->hash == h && y->len == len) {
      const char *n = &w->arena[y->name];
      int k = 0;
      while (k < len && n[k] == s[k]) ++k;
      if (k == len) return i;
    }
    i = (i + 1) & (MAXSYM - 1);
  }
  if (w->nsym >= MAXSYM * 3 / 4 || w->narena + len > ARENA) { ERR(w); return 0; }
  Sym *y = &w->sym[i];
  y->hash = h; y->len = len; y->name = w->narena; y->kind = S_NAME; y->val = 0; y->depth = 0;
  for (int k = 0; k < len; ++k) w->arena[w->narena++] = s[k];
  w->nsym++;
  return i;
}

static CCV_HD inline int is_alpha(int c) { return ((c | 32) >= 'a' && (c | 32) <= 'z') || c == '_'; }
static CCV_HD inline int is_digit(int c) { return c >= '0' && c <= '9'; }

// Lexes the token after the current one into ntk/nval.
static CCV_HD CCV_NOINLINE void lex(Work *w) {
  const char *s = w->src;
  int i = w->npos;
  for (;;) {
    int c = s[i];
    if (c == ' ' || c == '\t' || c == '\r') { ++i; continue; }
    if (c == '\n') { ++i; w->line++; continue; }
    if (c == '/' && s[i + 1] == '/') {
      i += 2;
      while (s[i] && s[i] != '\n') ++i;
      continue;
    }
    break;
  }
  int c = s[i], t = T_BAD, v = 0;
  if (c == 0) {
    t = T_EOF;
  } else if (is_alpha(c)) {
    unsigned h = 2166136261u;
    int b = i;
    while (is_alpha(s[i]) || is_digit(s[i])) h = fnv(h, (unsigned char)s[i++]);
    v = intern(w, s + b, i - b, h);
    Sym *y = &w->sym[v];
    t = y->kind == S_KW ? y->val : T_ID;
  } else if (is_digit(c)) {
    unsigned u = 0;
    if (c == '0' && (s[i + 1] | 32) == 'x') {
      for (i += 2;; ++i) {
        int d = s[i];
        if (is_digit(d)) u = u * 16 + (unsigned)(d - '0');
        else if ((d | 32) >= 'a' && (d | 32) <= 'f') u = u * 16 + (unsigned)((d | 32) - 'a' + 10);
        else break;
      }
    } else {
      while (is_digit(s[i])) u = u * 10 + (unsigned)(s[i++] - '0');
    }
    t = T_NUM; v = (int)u;
  } else {
    int d = s[i + 1];
    ++i;
    switch (c) {
    case '(': t = T_LP; break;
    case ')': t = T_RP; break;
    case '{': t = T_LB; break;
    case '}': t = T_RB; break;
    case ',': t = T_COMMA; break;
    case ';': t = T_SEMI; break;
    case '~': t = T_TILDE; break;
    case '^': t = T_XOR; break;
    case '+': t = T_ADD; break;
    case '-': t = T_SUB; break;
    case '*': t = T_MUL; break;
    case '/': t = T_DIV; break;
    case '%': t = T_MOD; break;
    case '=': if (d == '=') { t = T_EQ; ++i; } else t = T_ASSIGN; break;
    case '!': if (d == '=') { t = T_NE; ++i; } else t = T_NOT; break;
    case '|': if (d == '|') { t = T_OROR; ++i; } else t = T_OR; break;
    case '&': if (d == '&') { t = T_ANDAND; ++i; } else t = T_AND; break;
    case '<':
      if (d == '<') { t = T_SHL; ++i; } else if (d == '=') { t = T_LE; ++i; } else t = T_LT;
      break;
    case '>':
      if (d == '>') { t = T_SHR; ++i; } else if (d == '=') { t = T_GE; ++i; } else t = T_GT;
      break;
    default: break;
    }
  }
  w->ntk = t; w->nval = v; w->npos = i;
  w->ntok++;
}

static CCV_HD inline void next(Work *w) { w->tok = w->ntk; w->val = w->nval; lex(w); }

static CCV_HD inline int expect(Work *w, int t) {
  if (w->tok != t) { ERR(w); return 0; }
  next(w);
  return 1;
}

// Code emission.
static CCV_HD inline void byte(Work *w, int b) {
  if (w->pc < CODE_MAX) w->code[w->pc] = (unsigned char)b;
  else ERR(w);
  w->pc++;
}
static CCV_HD inline void op(Work *w, int o) { byte(w, o); }
static CCV_HD inline void half(Work *w, int v) { byte(w, v & 255); byte(w, (v >> 8) & 255); }
static CCV_HD inline int rd16(Work *w, int at) {
  return (int)(short)(w->code[at] | w->code[at + 1] << 8);
}
static CCV_HD inline void patch(Work *w, int at, int to) {   // a jump's s16 field, from its end
  int r = to - (at + 2);
  if (at + 1 < CODE_MAX) { w->code[at] = (unsigned char)r; w->code[at + 1] = (unsigned char)(r >> 8); }
}
static CCV_HD inline int jump(Work *w, int o, int to) {   // returns the field's position
  op(w, o);
  int at = w->pc;
  half(w, to - (at + 2));
  return at;
}
static CCV_HD CCV_NOINLINE void push_const(Work *w, int v) {
  if (v >= -128 && v < 128) { op(w, OP_PUSH8); byte(w, v); }
  else { op(w, OP_PUSH32); half(w, v); half(w, v >> 16); }
}
// Pushes an operand's descriptor.
static CCV_HD inline void vpush(Work *w, int start, int isc, int val) {
  if (w->vsp >= MAXOP) { ERR(w); return; }
  Val *v = &w->vs[w->vsp++];
  v->start = start; v->isc = isc; v->val = val;
}

// The value of a binary operator over constants; 0 in *ok when it does not fold.
static CCV_HD CCV_NOINLINE int fold(int t, int a, int b, int *ok) {
  unsigned ua = (unsigned)a, ub = (unsigned)b;
  *ok = 1;
  switch (t) {
  case T_OR: return a | b;
  case T_XOR: return a ^ b;
  case T_AND: return a & b;
  case T_EQ: return a == b;
  case T_NE: return a != b;
  case T_LT: return a < b;
  case T_LE: return a <= b;
  case T_GT: return a > b;
  case T_GE: return a >= b;
  case T_SHL: return (int)(ua << (ub & 31));
  case T_SHR: return a >> (b & 31);
  case T_ADD: return (int)(ua + ub);
  case T_SUB: return (int)(ua - ub);
  case T_MUL: return (int)(ua * ub);
  case T_DIV: if (b == 0 || (a == (int)0x80000000 && b == -1)) break; return a / b;
  case T_MOD: if (b == 0 || (a == (int)0x80000000 && b == -1)) break; return a % b;
  default: break;
  }
  *ok = 0;
  return 0;
}

// Emits the operator an operator-stack entry stands for, over the operands
// on top of the operand stack. An operator over constants folds: its operands'
// pushes, the last code emitted, give way to a push of its value.
static CCV_HD CCV_NOINLINE void reduce(Work *w, OpEnt *e) {
  int ok;
  if (e->op == T_ANDAND || e->op == T_OROR || e->op >= T_OR) {
    if (w->vsp < 2) { ERR(w); return; }
    Val *b = &w->vs[--w->vsp], *a = b - 1;
    if (e->op >= T_OR) {
      if (a->isc && b->isc) {
        int v = fold(e->op, a->val, b->val, &ok);
        if (ok) {
          w->pc = a->start;
          push_const(w, v);
          a->val = v;
          return;
        }
      }
      op(w, OP_BIN + e->op - T_OR);
    } else {
      // a && b: a JFK L; POP; b; BOOL; L:   a || b: a JTK L; POP; b; L: BOOL
      if (e->op == T_OROR) patch(w, e->fix, w->pc);
      op(w, OP_BOOL);
      if (e->op == T_ANDAND) patch(w, e->fix, w->pc);
    }
    a->isc = 0;
  } else if (e->op == O_NEG || e->op == O_NOT || e->op == O_BNOT) {
    if (w->vsp < 1) { ERR(w); return; }
    Val *a = &w->vs[w->vsp - 1];
    if (a->isc) {
      int v = a->val;
      v = e->op == O_NEG ? (int)(0u - (unsigned)v) : e->op == O_NOT ? !v : ~v;
      w->pc = a->start;
      push_const(w, v);
      a->val = v;
      return;
    }
    op(w, e->op == O_NEG ? OP_NEG : e->op == O_NOT ? OP_NOT : OP_BNOT);
  }
}

static CCV_HD inline int prec(int t) {      // binding power: || 1 .. * / % 10
  return t == T_OROR ? 1 : t == T_ANDAND ? 2 : t >= T_OR && t <= T_MOD ?
         (t <= T_AND ? 3 + t - T_OR : t <= T_NE ? 6 : t <= T_GE ? 7 : t <= T_SHR ? 8 :
          t <= T_SUB ? 9 : 10) : 0;
}

// Parses an expression from the current token: precedence climbing with an
// explicit operator stack. Operands are emitted as they are read; a binary
// operator waits on the stack until one of no higher binding power arrives.
static CCV_HD CCV_NOINLINE void expr(Work *w) {
  int sp = 0;
  OpEnt *ops = w->ops;
  w->vsp = 0;
  ops[sp].op = O_BASE; sp++;
  for (;;) {
    // An operand: its prefix operators, then a primary.
    while (w->tok == T_SUB || w->tok == T_NOT || w->tok == T_TILDE || w->tok == T_LP) {
      if (sp >= MAXOP) { ERR(w); return; }
      ops[sp].op = w->tok == T_SUB ? O_NEG : w->tok == T_NOT ? O_NOT :
                   w->tok == T_TILDE ? O_BNOT : O_PAREN;
      sp++;
      next(w);
    }
    if (w->tok == T_NUM) {
      vpush(w, w->pc, 1, w->val);
      push_const(w, w->val);
      next(w);
    } else if (w->tok == T_ID && w->ntk == T_LP) {
      Sym *y = &w->sym[w->val];
      int fn = -1;
      if (y->kind == S_FUNC) fn = y->val;
      else if (y->kind == S_NAME && w->nfn < MAXFN) {   // a forward call declares it
        fn = w->nfn++;
        y->kind = S_FUNC; y->val = fn;
        w->fn_sym[fn] = w->val; w->fn_pos[fn] = -1; w->fn_arity[fn] = -1;
      } else ERR(w);
      next(w); next(w);
      if (sp >= MAXOP) { ERR(w); return; }
      ops[sp].op = O_CALL; ops[sp].fn = fn; ops[sp].argc = 0;
      sp++;
      if (w->tok != T_RP) continue;           // the first argument
      ops[sp - 1].argc = -1;                  // no arguments: close it below
    } else if (w->tok == T_ID) {
      Sym *y = &w->sym[w->val];
      vpush(w, w->pc, 0, 0);
      if (y->kind == S_LOCAL) { op(w, OP_LOAD); byte(w, y->val); }
      else ERR(w);
      next(w);
    } else {
      ERR(w);
      return;
    }
    // After an operand: prefix operators bind tighter than any binary one.
    for (;;) {
      while (ops[sp - 1].op >= O_NEG && ops[sp - 1].op <= O_BNOT) reduce(w, &ops[--sp]);
      int t = w->tok, p = prec(t);
      if (p) {
        while (prec(ops[sp - 1].op) >= p) reduce(w, &ops[--sp]);
        if (sp >= MAXOP) { ERR(w); return; }
        ops[sp].op = t; ops[sp].fix = 0;
        if (t == T_ANDAND || t == T_OROR) {
          ops[sp].fix = jump(w, t == T_ANDAND ? OP_JFK : OP_JTK, 0);
          op(w, OP_POP);
        }
        sp++;
        next(w);
        break;                                 // the right operand
      }
      if (t == T_COMMA || t == T_RP) {
        while (prec(ops[sp - 1].op)) reduce(w, &ops[--sp]);
        OpEnt *e = &ops[sp - 1];
        if (e->op == O_PAREN && t == T_RP) { sp--; next(w); continue; }
        if (e->op == O_CALL) {
          e->argc++;
          if (t == T_COMMA) { next(w); break; } // the next argument
          if (e->fn >= 0) {
            op(w, OP_CALL);
            if (w->ncalls < MAXFN * 8) w->calls[w->ncalls++] = w->pc;
            byte(w, e->fn); byte(w, e->argc);
          }
          if (w->vsp < e->argc) { ERR(w); return; }
          w->vsp -= e->argc;
          vpush(w, 0, 0, 0);
          sp--;
          next(w);
          continue;
        }
        if (e->op != O_BASE) { ERR(w); return; }
      }
      while (prec(ops[sp - 1].op)) reduce(w, &ops[--sp]);
      if (sp != 1 || w->vsp != 1) ERR(w);
      return;
    }
  }
}

// Binds a name in the current scope, remembering the binding it hides.
static CCV_HD inline void bind(Work *w, int s, int kind, int val) {
  Sym *y = &w->sym[s];
  if (y->kind == S_LOCAL && y->depth == w->depth) { ERR(w); return; }  // redeclared
  if (y->kind == S_KW || w->nundo >= MAXUNDO) { ERR(w); return; }
  Undo *u = &w->undo[w->nundo++];
  u->sym = s; u->kind = y->kind; u->val = y->val; u->depth = y->depth;
  y->kind = kind; y->val = val; y->depth = w->depth;
}

static CCV_HD inline void unbind(Work *w, int mark) {
  while (w->nundo > mark) {
    Undo *u = &w->undo[--w->nundo];
    Sym *y = &w->sym[u->sym];
    y->kind = u->kind; y->val = u->val; y->depth = u->depth;
  }
}

static CCV_HD inline void new_slot(Work *w, int s) {
  bind(w, s, S_LOCAL, w->nslot++);
  if (w->nslot > w->maxslot) w->maxslot = w->nslot;
  if (w->nslot > 255) ERR(w);
}

// A function's body, from its '{': the statement parser, iterative over
// an explicit stack of the open blocks, ifs, elses and whiles.
static CCV_HD CCV_NOINLINE void body(Work *w, int enter) {
  Frame *st = w->st;
  int sp = 0;
  st[sp].kind = F_FUNC; st[sp].a = w->nundo; st[sp].b = w->nslot;
  sp++; w->depth++;
  next(w);                                     // past '{'
  for (;;) {
    if (w->err) return;
    // A statement's start: open a frame, or parse a simple statement whole.
    int t = w->tok;
    if (t == T_RB) {                           // closes the innermost block
      if (st[sp - 1].kind != F_BLOCK && st[sp - 1].kind != F_FUNC) { ERR(w); return; }
    } else if (t == T_LB) {
      if (sp >= MAXST) { ERR(w); return; }
      st[sp].kind = F_BLOCK; st[sp].a = w->nundo; st[sp].b = w->nslot;
      sp++; w->depth++;
      next(w);
      continue;
    } else if (t == T_IF || t == T_WHILE) {
      if (sp >= MAXST) { ERR(w); return; }
      int top = w->pc;
      next(w);
      expect(w, T_LP);
      expr(w);
      expect(w, T_RP);
      st[sp].kind = t == T_IF ? F_IF : F_WHILE;
      st[sp].a = jump(w, OP_JZ, 0);
      st[sp].b = top; st[sp].c = -1;           // c: the break chain
      sp++;
      continue;                                // the controlled statement
    } else {
      if (t == T_INT) {
        next(w);
        if (w->tok != T_ID) { ERR(w); return; }
        int s = w->val;
        next(w);
        int has = w->tok == T_ASSIGN;
        if (has) { next(w); expr(w); }         // the initialiser sees the outer name
        new_slot(w, s);
        if (has) { op(w, OP_STORE); byte(w, w->sym[s].val); }
      } else if (t == T_ID && w->ntk == T_ASSIGN) {
        Sym *y = &w->sym[w->val];
        int slot = y->kind == S_LOCAL ? y->val : (ERR(w), 0);
        next(w); next(w);
        expr(w);
        op(w, OP_STORE); byte(w, slot);
      } else if (t == T_RETURN) {
        next(w);
        expr(w);
        op(w, OP_RET);
      } else if (t == T_BREAK || t == T_CONTINUE) {
        int k = sp - 1;
        while (k > 0 && st[k].kind != F_WHILE) --k;
        if (k <= 0) { ERR(w); return; }
        if (t == T_CONTINUE) jump(w, OP_JMP, st[k].b);
        else {                                 // chained through the jump fields
          int at = jump(w, OP_JMP, 0);
          w->code[at] = (unsigned char)st[k].c; w->code[at + 1] = (unsigned char)(st[k].c >> 8);
          st[k].c = at;
        }
        next(w);
      } else if (t != T_SEMI) {
        expr(w);
        op(w, OP_POP);
      }
      if (!expect(w, T_SEMI)) return;
    }
    // A statement ended (or a '}' is here): close the frames it completes.
    for (;;) {
      Frame *f = &st[sp - 1];
      if (f->kind == F_BLOCK || f->kind == F_FUNC) {
        if (w->tok != T_RB) break;             // the block's next statement
        next(w);
        unbind(w, f->a);
        w->nslot = f->b;
        w->depth--;
        if (--sp == 0) {
          push_const(w, 0);
          op(w, OP_RET);
          w->code[enter + 2] = (unsigned char)w->maxslot;
          return;
        }
        continue;
      }
      if (f->kind == F_IF && w->tok == T_ELSE) {
        int at = jump(w, OP_JMP, 0);
        patch(w, f->a, w->pc);
        f->kind = F_ELSE; f->a = at;
        next(w);
        break;                                 // the else's statement
      }
      if (f->kind == F_WHILE) {
        jump(w, OP_JMP, f->b);
        for (int at = f->c; at >= 0;) {        // the break chain
          int nx = rd16(w, at);
          patch(w, at, w->pc);
          at = nx;
        }
      }
      patch(w, f->a, w->pc);                   // F_IF's, F_ELSE's or F_WHILE's exit
      sp--;
    }
  }
}

// Compiles source file f into code; writes its result words.
static CCV_HD CCV_NOINLINE void compile(Work *w, int f, unsigned char *code, int *res) {
  for (int i = 0; i < MAXSYM; ++i) w->sym[i].kind = S_FREE;
  w->narena = w->nsym = w->nfn = w->nundo = w->depth = w->ncalls = 0;
  w->ntok = w->err = w->pc = 0; w->line = 1;
  w->code = code;
  for (int k = 0, b = 0; fe_kw[b]; ++k) {   // each file interns the keywords anew
    unsigned h = 2166136261u;
    int len = 0;
    while (fe_kw[b + len] != ' ') h = fnv(h, (unsigned char)fe_kw[b + len++]);
    Sym *y = &w->sym[intern(w, fe_kw + b, len, h)];
    y->kind = S_KW; y->val = T_INT + k;
    b += len + 1;
  }
  w->src = fe_src + fe_off[f];
  w->npos = 0;
  lex(w);
  next(w);
  while (w->tok != T_EOF && !w->err) {
    expect(w, T_INT);
    if (w->tok != T_ID) { ERR(w); break; }
    int s = w->val, fn;
    Sym *y = &w->sym[s];
    if (y->kind == S_FUNC) fn = y->val;         // called before, or defined twice
    else if (y->kind == S_NAME && w->nfn < MAXFN) {
      fn = w->nfn++;
      y->kind = S_FUNC; y->val = fn;
      w->fn_sym[fn] = s; w->fn_pos[fn] = -1; w->fn_arity[fn] = -1;
    } else { ERR(w); break; }
    if (w->fn_pos[fn] >= 0) { ERR(w); break; }
    next(w);
    expect(w, T_LP);
    w->depth = 1; w->nslot = w->maxslot = 0;
    int mark = w->nundo;
    while (w->tok == T_INT) {
      next(w);
      if (w->tok != T_ID) { ERR(w); break; }
      new_slot(w, w->val);
      next(w);
      if (w->tok != T_COMMA) break;
      next(w);
    }
    expect(w, T_RP);
    w->fn_pos[fn] = w->pc; w->fn_arity[fn] = w->nslot;
    int enter = w->pc;
    if (enter + 2 >= CODE_MAX) { ERR(w); break; }
    op(w, OP_ENTER); byte(w, w->nslot); byte(w, 0);
    if (w->tok != T_LB) { ERR(w); break; }
    w->depth = 1;
    body(w, enter);
    unbind(w, mark);
    w->depth = 0;
  }
  // Every call must name a defined function with its count of arguments.
  for (int i = 0; i < w->ncalls; ++i) {
    int at = w->calls[i];
    if (at + 1 >= CODE_MAX) break;
    int fn = code[at], argc = code[at + 1];
    if (fn >= w->nfn || w->fn_pos[fn] < 0 || w->fn_arity[fn] != argc) ERR(w);
  }
  unsigned h = 2166136261u;
  int n = w->pc < CODE_MAX ? w->pc : CODE_MAX;
  for (int i = 0; i < n; ++i) h = fnv(h, code[i]);
  res[0] = w->pc; res[1] = w->ntok; res[2] = w->nsym; res[3] = w->err;
  res[4] = (int)h; res[5] = w->nfn; res[6] = w->line; res[7] = w->narena;
}

// Thread t of the launch compiles nfiles files, t, t + 1, ... mod NF. The
// first file is the cold region and has its own call; the loop over files
// 2..nfiles is the warm region, and its first instruction is the boundary the
// export writes to launch.txt (FA's F17 (8)).
static CCV_HD inline void compile_all(Work *w, int t, int nfiles, unsigned char *code, int *res) {
  if (nfiles > 0) compile(w, t % NF, code, res);
  for (int i = 1; i < nfiles; ++i)
    compile(w, (t + i) % NF, code + i * CODE_MAX, res + i * RES);
}
#endif
