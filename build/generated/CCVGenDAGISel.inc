/*===- TableGen'erated file -------------------------------------*- C++ -*-===*\
|*                                                                            *|
|* DAG Instruction Selector for the CCV target                                *|
|*                                                                            *|
|* Automatically generated file, do not edit!                                 *|
|*                                                                            *|
\*===----------------------------------------------------------------------===*/

// *** NOTE: This file is #included into the middle of the target
// *** instruction selector class.  These functions are really methods.

// If GET_DAGISEL_DECL is #defined with any value, only function
// declarations will be included when this file is included.
// If GET_DAGISEL_BODY is #defined, its value should be the name of
// the instruction selector class. Function bodies will be emitted
// and each function's name will be qualified with the name of the
// class.
//
// When neither of the GET_DAGISEL* macros is defined, the functions
// are emitted inline.

#if defined(GET_DAGISEL_DECL) && defined(GET_DAGISEL_BODY)
#error GET_DAGISEL_DECL and GET_DAGISEL_BODY cannot be both defined, undef both for inline definitions
#endif

#ifdef GET_DAGISEL_BODY
#define LOCAL_DAGISEL_STRINGIZE(X) LOCAL_DAGISEL_STRINGIZE_(X)
#define LOCAL_DAGISEL_STRINGIZE_(X) #X
static_assert(sizeof(LOCAL_DAGISEL_STRINGIZE(GET_DAGISEL_BODY)) > 1,
   "GET_DAGISEL_BODY is empty: it should be defined with the class name");
#undef LOCAL_DAGISEL_STRINGIZE_
#undef LOCAL_DAGISEL_STRINGIZE
#endif

#if !defined(GET_DAGISEL_DECL) && !defined(GET_DAGISEL_BODY)
#define DAGISEL_INLINE 1
#else
#define DAGISEL_INLINE 0
#endif

#if !DAGISEL_INLINE
#define DAGISEL_CLASS_COLONCOLON GET_DAGISEL_BODY ::
#else
#define DAGISEL_CLASS_COLONCOLON
#endif

#ifdef GET_DAGISEL_DECL
void SelectCode(SDNode *N);
#endif
#if defined(GET_DAGISEL_BODY) || DAGISEL_INLINE
void DAGISEL_CLASS_COLONCOLON SelectCode(SDNode *N)
{
  // Some target values are emitted as 2 bytes, TARGET_VAL handles
  // this.
  #define TARGET_VAL(X) X & 255, unsigned(X) >> 8
  static const unsigned char MatcherTable[] = {
/*     0*/ OPC_SwitchOpcode /*48 cases */, 112|128,7/*1008*/, TARGET_VAL(ISD::LOAD),// ->1013
/*     5*/  OPC_RecordMemRef,
/*     6*/  OPC_RecordNode, // #0 = 'ld' chained node
/*     7*/  OPC_Scope, 38|128,1/*166*/, /*->176*/ // 6 children in Scope
/*    10*/   OPC_MoveChild1,
/*    11*/   OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*    14*/   OPC_RecordChild0, // #1 = $rbase
/*    15*/   OPC_RecordChild1, // #2 = $ri
/*    16*/   OPC_CheckTypeI32,
/*    17*/   OPC_MoveParent,
/*    18*/   OPC_CheckPredicate6,  // Predicate_unindexedload
/*    19*/   OPC_SwitchType /*2 cases */, 125, MVT::i32,// ->147
/*    22*/    OPC_Scope, 19, /*->43*/ // 6 children in Scope
/*    24*/     OPC_CheckPredicate, 9, // Predicate_extload
/*    26*/     OPC_CheckPredicate5,  // Predicate_extloadi8
/*    27*/     OPC_CheckPredicate0,  // Predicate_ld_shared_u8
/*    28*/     OPC_EmitMergeInputChains1_0,
/*    29*/     OPC_EmitInteger32, 0, 
/*    31*/     OPC_EmitInteger32, 0, 
/*    33*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U8), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi8>><<P:Predicate_ld_shared_u8>> - Complexity = 107
               // Dst: (SZ_SHARED_LD_U8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*    43*/    /*Scope*/ 19, /*->63*/
/*    44*/     OPC_CheckPredicate, 10, // Predicate_zextload
/*    46*/     OPC_CheckPredicate5,  // Predicate_zextloadi8
/*    47*/     OPC_CheckPredicate0,  // Predicate_ld_shared_z8
/*    48*/     OPC_EmitMergeInputChains1_0,
/*    49*/     OPC_EmitInteger32, 0, 
/*    51*/     OPC_EmitInteger32, 0, 
/*    53*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U8), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi8>><<P:Predicate_ld_shared_z8>> - Complexity = 107
               // Dst: (SZ_SHARED_LD_U8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*    63*/    /*Scope*/ 19, /*->83*/
/*    64*/     OPC_CheckPredicate, 11, // Predicate_sextload
/*    66*/     OPC_CheckPredicate5,  // Predicate_sextloadi8
/*    67*/     OPC_CheckPredicate0,  // Predicate_ld_shared_s8
/*    68*/     OPC_EmitMergeInputChains1_0,
/*    69*/     OPC_EmitInteger32, 0, 
/*    71*/     OPC_EmitInteger32, 0, 
/*    73*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_S8), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi8>><<P:Predicate_ld_shared_s8>> - Complexity = 107
               // Dst: (SZ_SHARED_LD_S8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*    83*/    /*Scope*/ 20, /*->104*/
/*    84*/     OPC_CheckPredicate, 9, // Predicate_extload
/*    86*/     OPC_CheckPredicate, 13, // Predicate_extloadi16
/*    88*/     OPC_CheckPredicate0,  // Predicate_anonymous_7402
/*    89*/     OPC_EmitMergeInputChains1_0,
/*    90*/     OPC_EmitInteger32, 0, 
/*    92*/     OPC_EmitInteger32, 0, 
/*    94*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U16), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi16>><<P:Predicate_anonymous_7402>> - Complexity = 107
               // Dst: (SZ_SHARED_LD_U16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*   104*/    /*Scope*/ 20, /*->125*/
/*   105*/     OPC_CheckPredicate, 10, // Predicate_zextload
/*   107*/     OPC_CheckPredicate, 13, // Predicate_zextloadi16
/*   109*/     OPC_CheckPredicate0,  // Predicate_anonymous_7403
/*   110*/     OPC_EmitMergeInputChains1_0,
/*   111*/     OPC_EmitInteger32, 0, 
/*   113*/     OPC_EmitInteger32, 0, 
/*   115*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U16), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi16>><<P:Predicate_anonymous_7403>> - Complexity = 107
               // Dst: (SZ_SHARED_LD_U16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*   125*/    /*Scope*/ 20, /*->146*/
/*   126*/     OPC_CheckPredicate, 11, // Predicate_sextload
/*   128*/     OPC_CheckPredicate, 13, // Predicate_sextloadi16
/*   130*/     OPC_CheckPredicate0,  // Predicate_anonymous_7409
/*   131*/     OPC_EmitMergeInputChains1_0,
/*   132*/     OPC_EmitInteger32, 0, 
/*   134*/     OPC_EmitInteger32, 0, 
/*   136*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_S16), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi16>><<P:Predicate_anonymous_7409>> - Complexity = 107
               // Dst: (SZ_SHARED_LD_S16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*   146*/    0, /*End of Scope*/
/*   147*/   /*SwitchType*/ 26, MVT::i16,// ->175
/*   149*/    OPC_CheckPredicate3,  // Predicate_load
/*   150*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   151*/    OPC_EmitMergeInputChains1_0,
/*   152*/    OPC_EmitInteger32, 0, 
/*   154*/    OPC_EmitInteger32, 0, 
/*   156*/    OPC_EmitNode1, TARGET_VAL(CCV::SZ_SHARED_LD_U16), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::i32, 4/*#Ops*/, 1, 2, 3, 4,  // Results = #5
/*   166*/    OPC_EmitInteger32, 0, 
/*   168*/    OPC_MorphNodeTo1Chain, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                  MVT::i16, 2/*#Ops*/, 5, 6, 
              // Src: (ld:{ *:[i16] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 107
              // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (SZ_SHARED_LD_U16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] }), 0:{ *:[i32] })
/*   175*/   0, // EndSwitchType
/*   176*/  /*Scope*/ 124|128,1/*252*/, /*->430*/
/*   178*/   OPC_RecordChild1, // #1 = $rbase
/*   179*/   OPC_Scope, 88|128,1/*216*/, /*->398*/ // 2 children in Scope
/*   182*/    OPC_CheckChild1TypeI32,
/*   183*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   184*/    OPC_SwitchType /*2 cases */, 45|128,1/*173*/, MVT::i32,// ->361
/*   188*/     OPC_Scope, 27, /*->217*/ // 6 children in Scope
/*   190*/      OPC_CheckPredicate, 9, // Predicate_extload
/*   192*/      OPC_CheckPredicate5,  // Predicate_extloadi8
/*   193*/      OPC_CheckPredicate0,  // Predicate_ld_shared_u8
/*   194*/      OPC_EmitMergeInputChains1_0,
/*   195*/      OPC_EmitInteger32, 0, 
/*   197*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   203*/      OPC_EmitInteger32, 0, 
/*   205*/      OPC_EmitInteger32, 0, 
/*   207*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 3, 4, 5, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi8>><<P:Predicate_ld_shared_u8>> - Complexity = 104
                // Dst: (SZ_SHARED_LD_U8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*   217*/     /*Scope*/ 27, /*->245*/
/*   218*/      OPC_CheckPredicate, 10, // Predicate_zextload
/*   220*/      OPC_CheckPredicate5,  // Predicate_zextloadi8
/*   221*/      OPC_CheckPredicate0,  // Predicate_ld_shared_z8
/*   222*/      OPC_EmitMergeInputChains1_0,
/*   223*/      OPC_EmitInteger32, 0, 
/*   225*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   231*/      OPC_EmitInteger32, 0, 
/*   233*/      OPC_EmitInteger32, 0, 
/*   235*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 3, 4, 5, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi8>><<P:Predicate_ld_shared_z8>> - Complexity = 104
                // Dst: (SZ_SHARED_LD_U8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*   245*/     /*Scope*/ 27, /*->273*/
/*   246*/      OPC_CheckPredicate, 11, // Predicate_sextload
/*   248*/      OPC_CheckPredicate5,  // Predicate_sextloadi8
/*   249*/      OPC_CheckPredicate0,  // Predicate_ld_shared_s8
/*   250*/      OPC_EmitMergeInputChains1_0,
/*   251*/      OPC_EmitInteger32, 0, 
/*   253*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   259*/      OPC_EmitInteger32, 0, 
/*   261*/      OPC_EmitInteger32, 0, 
/*   263*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_S8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 3, 4, 5, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi8>><<P:Predicate_ld_shared_s8>> - Complexity = 104
                // Dst: (SZ_SHARED_LD_S8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*   273*/     /*Scope*/ 28, /*->302*/
/*   274*/      OPC_CheckPredicate, 9, // Predicate_extload
/*   276*/      OPC_CheckPredicate, 13, // Predicate_extloadi16
/*   278*/      OPC_CheckPredicate0,  // Predicate_anonymous_7402
/*   279*/      OPC_EmitMergeInputChains1_0,
/*   280*/      OPC_EmitInteger32, 0, 
/*   282*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   288*/      OPC_EmitInteger32, 0, 
/*   290*/      OPC_EmitInteger32, 0, 
/*   292*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U16), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 3, 4, 5, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi16>><<P:Predicate_anonymous_7402>> - Complexity = 104
                // Dst: (SZ_SHARED_LD_U16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*   302*/     /*Scope*/ 28, /*->331*/
/*   303*/      OPC_CheckPredicate, 10, // Predicate_zextload
/*   305*/      OPC_CheckPredicate, 13, // Predicate_zextloadi16
/*   307*/      OPC_CheckPredicate0,  // Predicate_anonymous_7403
/*   308*/      OPC_EmitMergeInputChains1_0,
/*   309*/      OPC_EmitInteger32, 0, 
/*   311*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   317*/      OPC_EmitInteger32, 0, 
/*   319*/      OPC_EmitInteger32, 0, 
/*   321*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_U16), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 3, 4, 5, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi16>><<P:Predicate_anonymous_7403>> - Complexity = 104
                // Dst: (SZ_SHARED_LD_U16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*   331*/     /*Scope*/ 28, /*->360*/
/*   332*/      OPC_CheckPredicate, 11, // Predicate_sextload
/*   334*/      OPC_CheckPredicate, 13, // Predicate_sextloadi16
/*   336*/      OPC_CheckPredicate0,  // Predicate_anonymous_7409
/*   337*/      OPC_EmitMergeInputChains1_0,
/*   338*/      OPC_EmitInteger32, 0, 
/*   340*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   346*/      OPC_EmitInteger32, 0, 
/*   348*/      OPC_EmitInteger32, 0, 
/*   350*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::SZ_SHARED_LD_S16), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 3, 4, 5, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi16>><<P:Predicate_anonymous_7409>> - Complexity = 104
                // Dst: (SZ_SHARED_LD_S16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*   360*/     0, /*End of Scope*/
/*   361*/    /*SwitchType*/ 34, MVT::i16,// ->397
/*   363*/     OPC_CheckPredicate3,  // Predicate_load
/*   364*/     OPC_CheckPredicate0,  // Predicate_ld_shared
/*   365*/     OPC_EmitMergeInputChains1_0,
/*   366*/     OPC_EmitInteger32, 0, 
/*   368*/     OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                   MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   374*/     OPC_EmitInteger32, 0, 
/*   376*/     OPC_EmitInteger32, 0, 
/*   378*/     OPC_EmitNode1, TARGET_VAL(CCV::SZ_SHARED_LD_U16), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i32, 4/*#Ops*/, 1, 3, 4, 5,  // Results = #6
/*   388*/     OPC_EmitInteger32, 0, 
/*   390*/     OPC_MorphNodeTo1Chain, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                   MVT::i16, 2/*#Ops*/, 6, 7, 
               // Src: (ld:{ *:[i16] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 104
               // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (SZ_SHARED_LD_U16:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] }), 0:{ *:[i32] })
/*   397*/    0, // EndSwitchType
/*   398*/   /*Scope*/ 30, /*->429*/
/*   399*/    OPC_MoveChild1,
/*   400*/    OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*   403*/    OPC_CheckPredicate, 14, // Predicate_shared_const_addr
/*   405*/    OPC_CheckTypeI32,
/*   406*/    OPC_MoveParent,
/*   407*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   408*/    OPC_CheckPredicate3,  // Predicate_load
/*   409*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   410*/    OPC_CheckTypeI32,
/*   411*/    OPC_EmitMergeInputChains1_0,
/*   412*/    OPC_EmitInteger32, 0, 
/*   414*/    OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                  MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   420*/    OPC_EmitConvertToTarget1,
/*   421*/    OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::i32, 2/*#Ops*/, 3, 4, 
              // Src: (ld:{ *:[i32] } (imm:{ *:[i32] })<<P:Predicate_shared_const_addr>>:$a)<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 28
              // Dst: (LD_SHARED:{ *:[i32] } (MOVI:{ *:[i32] } 0:{ *:[i32] }), (imm:{ *:[i32] }):$a)
/*   429*/   0, /*End of Scope*/
/*   430*/  /*Scope*/ 40|128,2/*296*/, /*->728*/
/*   432*/   OPC_MoveChild1,
/*   433*/   OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*   436*/   OPC_Scope, 31, /*->469*/ // 3 children in Scope
/*   438*/    OPC_RecordChild0, // #1 = $rbase
/*   439*/    OPC_MoveChild1,
/*   440*/    OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*   443*/    OPC_RecordChild0, // #2 = $ri
/*   444*/    OPC_CheckChild1Integer, 4, 
/*   446*/    OPC_CheckChild1TypeI32,
/*   447*/    OPC_MoveParent,
/*   448*/    OPC_CheckTypeI32,
/*   449*/    OPC_MoveParent,
/*   450*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   451*/    OPC_CheckPredicate3,  // Predicate_load
/*   452*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   453*/    OPC_CheckTypeI32,
/*   454*/    OPC_EmitMergeInputChains1_0,
/*   455*/    OPC_EmitInteger32, 2, 
/*   457*/    OPC_EmitInteger32, 0, 
/*   459*/    OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
              // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] })))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 15
              // Dst: (LD_SHARED_IDX:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*   469*/   /*Scope*/ 31, /*->501*/
/*   470*/    OPC_MoveChild0,
/*   471*/    OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*   474*/    OPC_RecordChild0, // #1 = $ri
/*   475*/    OPC_CheckChild1Integer, 4, 
/*   477*/    OPC_CheckChild1TypeI32,
/*   478*/    OPC_MoveParent,
/*   479*/    OPC_RecordChild1, // #2 = $rbase
/*   480*/    OPC_CheckTypeI32,
/*   481*/    OPC_MoveParent,
/*   482*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   483*/    OPC_CheckPredicate3,  // Predicate_load
/*   484*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   485*/    OPC_CheckTypeI32,
/*   486*/    OPC_EmitMergeInputChains1_0,
/*   487*/    OPC_EmitInteger32, 2, 
/*   489*/    OPC_EmitInteger32, 0, 
/*   491*/    OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::i32, 4/*#Ops*/, 2, 1, 3, 4, 
              // Src: (ld:{ *:[i32] } (add:{ *:[i32] } (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] }), GPR:{ *:[i32] }:$rbase))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 15
              // Dst: (LD_SHARED_IDX:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*   501*/   /*Scope*/ 96|128,1/*224*/, /*->727*/
/*   503*/    OPC_RecordChild0, // #1 = $rbase
/*   504*/    OPC_RecordChild1, // #2 = $off
/*   505*/    OPC_Scope, 104, /*->611*/ // 2 children in Scope
/*   507*/     OPC_MoveChild1,
/*   508*/     OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*   511*/     OPC_MoveParent,
/*   512*/     OPC_CheckTypeI32,
/*   513*/     OPC_MoveParent,
/*   514*/     OPC_CheckPredicate6,  // Predicate_unindexedload
/*   515*/     OPC_SwitchType /*2 cases */, 78, MVT::i32,// ->596
/*   518*/      OPC_Scope, 12, /*->532*/ // 4 children in Scope
/*   520*/       OPC_CheckPredicate3,  // Predicate_load
/*   521*/       OPC_CheckPredicate0,  // Predicate_ld_shared
/*   522*/       OPC_EmitMergeInputChains1_0,
/*   523*/       OPC_EmitConvertToTarget2,
/*   524*/       OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                     MVT::i32, 2/*#Ops*/, 1, 3, 
                 // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 10
                 // Dst: (LD_SHARED:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*   532*/      /*Scope*/ 14, /*->547*/
/*   533*/       OPC_CheckPredicate, 9, // Predicate_extload
/*   535*/       OPC_CheckPredicate5,  // Predicate_extloadi8
/*   536*/       OPC_CheckPredicate0,  // Predicate_ld_shared_u8
/*   537*/       OPC_EmitMergeInputChains1_0,
/*   538*/       OPC_EmitConvertToTarget2,
/*   539*/       OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                     MVT::i32, 2/*#Ops*/, 1, 3, 
                 // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi8>><<P:Predicate_ld_shared_u8>> - Complexity = 10
                 // Dst: (LD_SHARED_W8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*   547*/      /*Scope*/ 14, /*->562*/
/*   548*/       OPC_CheckPredicate, 10, // Predicate_zextload
/*   550*/       OPC_CheckPredicate5,  // Predicate_zextloadi8
/*   551*/       OPC_CheckPredicate0,  // Predicate_ld_shared_z8
/*   552*/       OPC_EmitMergeInputChains1_0,
/*   553*/       OPC_EmitConvertToTarget2,
/*   554*/       OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                     MVT::i32, 2/*#Ops*/, 1, 3, 
                 // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi8>><<P:Predicate_ld_shared_z8>> - Complexity = 10
                 // Dst: (LD_SHARED_W8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*   562*/      /*Scope*/ 32, /*->595*/
/*   563*/       OPC_CheckPredicate, 11, // Predicate_sextload
/*   565*/       OPC_CheckPredicate5,  // Predicate_sextloadi8
/*   566*/       OPC_CheckPredicate0,  // Predicate_ld_shared_s8
/*   567*/       OPC_EmitMergeInputChains1_0,
/*   568*/       OPC_EmitConvertToTarget2,
/*   569*/       OPC_EmitNode1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                     MVT::i32, 2/*#Ops*/, 1, 3,  // Results = #4
/*   577*/       OPC_EmitInteger32, 48, 
/*   579*/       OPC_EmitNode1None, TARGET_VAL(CCV::SHLI),
                     MVT::i32, 2/*#Ops*/, 4, 5,  // Results = #6
/*   586*/       OPC_EmitInteger32, 48, 
/*   588*/       OPC_MorphNodeTo1Chain, TARGET_VAL(CCV::SRAI),
                     MVT::i32, 2/*#Ops*/, 6, 7, 
                 // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi8>><<P:Predicate_ld_shared_s8>> - Complexity = 10
                 // Dst: (SRAI:{ *:[i32] } (SHLI:{ *:[i32] } (LD_SHARED_W8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off), 24:{ *:[i32] }), 24:{ *:[i32] })
/*   595*/      0, /*End of Scope*/
/*   596*/     /*SwitchType*/ 12, MVT::i16,// ->610
/*   598*/      OPC_CheckPredicate3,  // Predicate_load
/*   599*/      OPC_CheckPredicate0,  // Predicate_ld_shared
/*   600*/      OPC_EmitMergeInputChains1_0,
/*   601*/      OPC_EmitConvertToTarget2,
/*   602*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W16), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i16, 2/*#Ops*/, 1, 3, 
                // Src: (ld:{ *:[i16] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 10
                // Dst: (LD_SHARED_W16:{ *:[i16] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*   610*/     0, // EndSwitchType
/*   611*/    /*Scope*/ 114, /*->726*/
/*   612*/     OPC_CheckTypeI32,
/*   613*/     OPC_MoveParent,
/*   614*/     OPC_CheckPredicate6,  // Predicate_unindexedload
/*   615*/     OPC_CheckTypeI32,
/*   616*/     OPC_Scope, 17, /*->635*/ // 4 children in Scope
/*   618*/      OPC_CheckPredicate3,  // Predicate_load
/*   619*/      OPC_CheckPredicate0,  // Predicate_ld_shared
/*   620*/      OPC_EmitMergeInputChains1_0,
/*   621*/      OPC_EmitInteger32, 0, 
/*   623*/      OPC_EmitInteger32, 0, 
/*   625*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 4/*#Ops*/, 1, 2, 3, 4, 
                // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 7
                // Dst: (LD_SHARED_IDX:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*   635*/     /*Scope*/ 23, /*->659*/
/*   636*/      OPC_CheckPredicate, 9, // Predicate_extload
/*   638*/      OPC_CheckPredicate5,  // Predicate_extloadi8
/*   639*/      OPC_CheckPredicate0,  // Predicate_ld_shared_u8
/*   640*/      OPC_EmitMergeInputChains1_0,
/*   641*/      OPC_EmitNode1None, TARGET_VAL(CCV::ADD),
                    MVT::i32, 3/*#Ops*/, 1, 2, 1,  // Results = #3
/*   649*/      OPC_EmitInteger32, 0, 
/*   651*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 3, 4, 
                // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi8>><<P:Predicate_ld_shared_u8>> - Complexity = 7
                // Dst: (LD_SHARED_W8:{ *:[i32] } (ADD:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, GPR:{ *:[i32] }:$rbase), 0:{ *:[i32] })
/*   659*/     /*Scope*/ 23, /*->683*/
/*   660*/      OPC_CheckPredicate, 10, // Predicate_zextload
/*   662*/      OPC_CheckPredicate5,  // Predicate_zextloadi8
/*   663*/      OPC_CheckPredicate0,  // Predicate_ld_shared_z8
/*   664*/      OPC_EmitMergeInputChains1_0,
/*   665*/      OPC_EmitNode1None, TARGET_VAL(CCV::ADD),
                    MVT::i32, 3/*#Ops*/, 1, 2, 1,  // Results = #3
/*   673*/      OPC_EmitInteger32, 0, 
/*   675*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 3, 4, 
                // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi8>><<P:Predicate_ld_shared_z8>> - Complexity = 7
                // Dst: (LD_SHARED_W8:{ *:[i32] } (ADD:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, GPR:{ *:[i32] }:$rbase), 0:{ *:[i32] })
/*   683*/     /*Scope*/ 41, /*->725*/
/*   684*/      OPC_CheckPredicate, 11, // Predicate_sextload
/*   686*/      OPC_CheckPredicate5,  // Predicate_sextloadi8
/*   687*/      OPC_CheckPredicate0,  // Predicate_ld_shared_s8
/*   688*/      OPC_EmitMergeInputChains1_0,
/*   689*/      OPC_EmitNode1None, TARGET_VAL(CCV::ADD),
                    MVT::i32, 3/*#Ops*/, 1, 2, 1,  // Results = #3
/*   697*/      OPC_EmitInteger32, 0, 
/*   699*/      OPC_EmitNode1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 3, 4,  // Results = #5
/*   707*/      OPC_EmitInteger32, 48, 
/*   709*/      OPC_EmitNode1None, TARGET_VAL(CCV::SHLI),
                    MVT::i32, 2/*#Ops*/, 5, 6,  // Results = #7
/*   716*/      OPC_EmitInteger32, 48, 
/*   718*/      OPC_MorphNodeTo1Chain, TARGET_VAL(CCV::SRAI),
                    MVT::i32, 2/*#Ops*/, 7, 8, 
                // Src: (ld:{ *:[i32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi8>><<P:Predicate_ld_shared_s8>> - Complexity = 7
                // Dst: (SRAI:{ *:[i32] } (SHLI:{ *:[i32] } (LD_SHARED_W8:{ *:[i32] } (ADD:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, GPR:{ *:[i32] }:$rbase), 0:{ *:[i32] }), 24:{ *:[i32] }), 24:{ *:[i32] })
/*   725*/     0, /*End of Scope*/
/*   726*/    0, /*End of Scope*/
/*   727*/   0, /*End of Scope*/
/*   728*/  /*Scope*/ 11|128,1/*139*/, /*->869*/
/*   730*/   OPC_RecordChild1, // #1 = $rbase
/*   731*/   OPC_Scope, 103, /*->836*/ // 2 children in Scope
/*   733*/    OPC_CheckChild1TypeI32,
/*   734*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   735*/    OPC_SwitchType /*2 cases */, 82, MVT::i32,// ->820
/*   738*/     OPC_Scope, 13, /*->753*/ // 4 children in Scope
/*   740*/      OPC_CheckPredicate3,  // Predicate_load
/*   741*/      OPC_CheckPredicate0,  // Predicate_ld_shared
/*   742*/      OPC_EmitMergeInputChains1_0,
/*   743*/      OPC_EmitInteger32, 0, 
/*   745*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 1, 2, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 4
                // Dst: (LD_SHARED:{ *:[i32] } GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*   753*/     /*Scope*/ 15, /*->769*/
/*   754*/      OPC_CheckPredicate, 9, // Predicate_extload
/*   756*/      OPC_CheckPredicate5,  // Predicate_extloadi8
/*   757*/      OPC_CheckPredicate0,  // Predicate_ld_shared_u8
/*   758*/      OPC_EmitMergeInputChains1_0,
/*   759*/      OPC_EmitInteger32, 0, 
/*   761*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 1, 2, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_extload>><<P:Predicate_extloadi8>><<P:Predicate_ld_shared_u8>> - Complexity = 4
                // Dst: (LD_SHARED_W8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*   769*/     /*Scope*/ 15, /*->785*/
/*   770*/      OPC_CheckPredicate, 10, // Predicate_zextload
/*   772*/      OPC_CheckPredicate5,  // Predicate_zextloadi8
/*   773*/      OPC_CheckPredicate0,  // Predicate_ld_shared_z8
/*   774*/      OPC_EmitMergeInputChains1_0,
/*   775*/      OPC_EmitInteger32, 0, 
/*   777*/      OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 1, 2, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_zextload>><<P:Predicate_zextloadi8>><<P:Predicate_ld_shared_z8>> - Complexity = 4
                // Dst: (LD_SHARED_W8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*   785*/     /*Scope*/ 33, /*->819*/
/*   786*/      OPC_CheckPredicate, 11, // Predicate_sextload
/*   788*/      OPC_CheckPredicate5,  // Predicate_sextloadi8
/*   789*/      OPC_CheckPredicate0,  // Predicate_ld_shared_s8
/*   790*/      OPC_EmitMergeInputChains1_0,
/*   791*/      OPC_EmitInteger32, 0, 
/*   793*/      OPC_EmitNode1, TARGET_VAL(CCV::LD_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    MVT::i32, 2/*#Ops*/, 1, 2,  // Results = #3
/*   801*/      OPC_EmitInteger32, 48, 
/*   803*/      OPC_EmitNode1None, TARGET_VAL(CCV::SHLI),
                    MVT::i32, 2/*#Ops*/, 3, 4,  // Results = #5
/*   810*/      OPC_EmitInteger32, 48, 
/*   812*/      OPC_MorphNodeTo1Chain, TARGET_VAL(CCV::SRAI),
                    MVT::i32, 2/*#Ops*/, 5, 6, 
                // Src: (ld:{ *:[i32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_sextload>><<P:Predicate_sextloadi8>><<P:Predicate_ld_shared_s8>> - Complexity = 4
                // Dst: (SRAI:{ *:[i32] } (SHLI:{ *:[i32] } (LD_SHARED_W8:{ *:[i32] } GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] }), 24:{ *:[i32] }), 24:{ *:[i32] })
/*   819*/     0, /*End of Scope*/
/*   820*/    /*SwitchType*/ 13, MVT::i16,// ->835
/*   822*/     OPC_CheckPredicate3,  // Predicate_load
/*   823*/     OPC_CheckPredicate0,  // Predicate_ld_shared
/*   824*/     OPC_EmitMergeInputChains1_0,
/*   825*/     OPC_EmitInteger32, 0, 
/*   827*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_W16), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::i16, 2/*#Ops*/, 1, 2, 
               // Src: (ld:{ *:[i16] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 4
               // Dst: (LD_SHARED_W16:{ *:[i16] } GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*   835*/    0, // EndSwitchType
/*   836*/   /*Scope*/ 31, /*->868*/
/*   837*/    OPC_MoveChild1,
/*   838*/    OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*   841*/    OPC_CheckPredicate, 14, // Predicate_shared_const_addr
/*   843*/    OPC_CheckTypeI32,
/*   844*/    OPC_MoveParent,
/*   845*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   846*/    OPC_CheckPredicate3,  // Predicate_load
/*   847*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   848*/    OPC_CheckType, MVT::f32,
/*   850*/    OPC_EmitMergeInputChains1_0,
/*   851*/    OPC_EmitInteger32, 0, 
/*   853*/    OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                  MVT::i32, 1/*#Ops*/, 2,  // Results = #3
/*   859*/    OPC_EmitConvertToTarget1,
/*   860*/    OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::f32, 2/*#Ops*/, 3, 4, 
              // Src: (ld:{ *:[f32] } (imm:{ *:[i32] })<<P:Predicate_shared_const_addr>>:$a)<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 28
              // Dst: (LD_SHARED:{ *:[f32] } (MOVI:{ *:[i32] } 0:{ *:[i32] }), (imm:{ *:[i32] }):$a)
/*   868*/   0, /*End of Scope*/
/*   869*/  /*Scope*/ 123, /*->993*/
/*   870*/   OPC_MoveChild1,
/*   871*/   OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*   874*/   OPC_Scope, 32, /*->908*/ // 3 children in Scope
/*   876*/    OPC_RecordChild0, // #1 = $rbase
/*   877*/    OPC_MoveChild1,
/*   878*/    OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*   881*/    OPC_RecordChild0, // #2 = $ri
/*   882*/    OPC_CheckChild1Integer, 4, 
/*   884*/    OPC_CheckChild1TypeI32,
/*   885*/    OPC_MoveParent,
/*   886*/    OPC_CheckTypeI32,
/*   887*/    OPC_MoveParent,
/*   888*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   889*/    OPC_CheckPredicate3,  // Predicate_load
/*   890*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   891*/    OPC_CheckType, MVT::f32,
/*   893*/    OPC_EmitMergeInputChains1_0,
/*   894*/    OPC_EmitInteger32, 2, 
/*   896*/    OPC_EmitInteger32, 0, 
/*   898*/    OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::f32, 4/*#Ops*/, 1, 2, 3, 4, 
              // Src: (ld:{ *:[f32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] })))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 15
              // Dst: (LD_SHARED_IDX:{ *:[f32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*   908*/   /*Scope*/ 32, /*->941*/
/*   909*/    OPC_MoveChild0,
/*   910*/    OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*   913*/    OPC_RecordChild0, // #1 = $ri
/*   914*/    OPC_CheckChild1Integer, 4, 
/*   916*/    OPC_CheckChild1TypeI32,
/*   917*/    OPC_MoveParent,
/*   918*/    OPC_RecordChild1, // #2 = $rbase
/*   919*/    OPC_CheckTypeI32,
/*   920*/    OPC_MoveParent,
/*   921*/    OPC_CheckPredicate6,  // Predicate_unindexedload
/*   922*/    OPC_CheckPredicate3,  // Predicate_load
/*   923*/    OPC_CheckPredicate0,  // Predicate_ld_shared
/*   924*/    OPC_CheckType, MVT::f32,
/*   926*/    OPC_EmitMergeInputChains1_0,
/*   927*/    OPC_EmitInteger32, 2, 
/*   929*/    OPC_EmitInteger32, 0, 
/*   931*/    OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                  MVT::f32, 4/*#Ops*/, 2, 1, 3, 4, 
              // Src: (ld:{ *:[f32] } (add:{ *:[i32] } (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] }), GPR:{ *:[i32] }:$rbase))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 15
              // Dst: (LD_SHARED_IDX:{ *:[f32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*   941*/   /*Scope*/ 50, /*->992*/
/*   942*/    OPC_RecordChild0, // #1 = $rbase
/*   943*/    OPC_RecordChild1, // #2 = $off
/*   944*/    OPC_Scope, 22, /*->968*/ // 2 children in Scope
/*   946*/     OPC_MoveChild1,
/*   947*/     OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*   950*/     OPC_MoveParent,
/*   951*/     OPC_CheckTypeI32,
/*   952*/     OPC_MoveParent,
/*   953*/     OPC_CheckPredicate6,  // Predicate_unindexedload
/*   954*/     OPC_CheckPredicate3,  // Predicate_load
/*   955*/     OPC_CheckPredicate0,  // Predicate_ld_shared
/*   956*/     OPC_CheckType, MVT::f32,
/*   958*/     OPC_EmitMergeInputChains1_0,
/*   959*/     OPC_EmitConvertToTarget2,
/*   960*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::f32, 2/*#Ops*/, 1, 3, 
               // Src: (ld:{ *:[f32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 10
               // Dst: (LD_SHARED:{ *:[f32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*   968*/    /*Scope*/ 22, /*->991*/
/*   969*/     OPC_CheckTypeI32,
/*   970*/     OPC_MoveParent,
/*   971*/     OPC_CheckPredicate6,  // Predicate_unindexedload
/*   972*/     OPC_CheckPredicate3,  // Predicate_load
/*   973*/     OPC_CheckPredicate0,  // Predicate_ld_shared
/*   974*/     OPC_CheckType, MVT::f32,
/*   976*/     OPC_EmitMergeInputChains1_0,
/*   977*/     OPC_EmitInteger32, 0, 
/*   979*/     OPC_EmitInteger32, 0, 
/*   981*/     OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                   MVT::f32, 4/*#Ops*/, 1, 2, 3, 4, 
               // Src: (ld:{ *:[f32] } (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 7
               // Dst: (LD_SHARED_IDX:{ *:[f32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*   991*/    0, /*End of Scope*/
/*   992*/   0, /*End of Scope*/
/*   993*/  /*Scope*/ 18, /*->1012*/
/*   994*/   OPC_RecordChild1, // #1 = $rbase
/*   995*/   OPC_CheckChild1TypeI32,
/*   996*/   OPC_CheckPredicate6,  // Predicate_unindexedload
/*   997*/   OPC_CheckPredicate3,  // Predicate_load
/*   998*/   OPC_CheckPredicate0,  // Predicate_ld_shared
/*   999*/   OPC_CheckType, MVT::f32,
/*  1001*/   OPC_EmitMergeInputChains1_0,
/*  1002*/   OPC_EmitInteger32, 0, 
/*  1004*/   OPC_MorphNodeTo1, TARGET_VAL(CCV::LD_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                 MVT::f32, 2/*#Ops*/, 1, 2, 
             // Src: (ld:{ *:[f32] } GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedload>><<P:Predicate_load>><<P:Predicate_ld_shared>> - Complexity = 4
             // Dst: (LD_SHARED:{ *:[f32] } GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*  1012*/  0, /*End of Scope*/
/*  1013*/ /*SwitchOpcode*/ 72|128,6/*840*/, TARGET_VAL(ISD::STORE),// ->1857
/*  1017*/  OPC_RecordMemRef,
/*  1018*/  OPC_RecordNode, // #0 = 'st' chained node
/*  1019*/  OPC_RecordChild1, // #1 = $v
/*  1020*/  OPC_Scope, 117|128,2/*373*/, /*->1396*/ // 3 children in Scope
/*  1023*/   OPC_CheckChild1TypeI32,
/*  1024*/   OPC_Scope, 50, /*->1076*/ // 4 children in Scope
/*  1026*/    OPC_MoveChild2,
/*  1027*/    OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*  1030*/    OPC_RecordChild0, // #2 = $rbase
/*  1031*/    OPC_RecordChild1, // #3 = $ri
/*  1032*/    OPC_CheckTypeI32,
/*  1033*/    OPC_MoveParent,
/*  1034*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1035*/    OPC_CheckPredicate7,  // Predicate_truncstore
/*  1036*/    OPC_Scope, 18, /*->1056*/ // 2 children in Scope
/*  1038*/     OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1040*/     OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1041*/     OPC_EmitMergeInputChains1_0,
/*  1042*/     OPC_EmitInteger32, 0, 
/*  1044*/     OPC_EmitInteger32, 0, 
/*  1046*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_8), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 1, 2, 3, 4, 5, 
               // Src: (st GPR:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 107
               // Dst: (SZ_SHARED_ST_8 GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1056*/    /*Scope*/ 18, /*->1075*/
/*  1057*/     OPC_CheckPredicate, 17, // Predicate_truncstorei16
/*  1059*/     OPC_CheckPredicate1,  // Predicate_anonymous_7412
/*  1060*/     OPC_EmitMergeInputChains1_0,
/*  1061*/     OPC_EmitInteger32, 0, 
/*  1063*/     OPC_EmitInteger32, 0, 
/*  1065*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_16), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 1, 2, 3, 4, 5, 
               // Src: (st GPR:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei16>><<P:Predicate_anonymous_7412>> - Complexity = 107
               // Dst: (SZ_SHARED_ST_16 GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1075*/    0, /*End of Scope*/
/*  1076*/   /*Scope*/ 93, /*->1170*/
/*  1077*/    OPC_RecordChild2, // #2 = $rbase
/*  1078*/    OPC_Scope, 59, /*->1139*/ // 2 children in Scope
/*  1080*/     OPC_CheckChild2TypeI32,
/*  1081*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1082*/     OPC_CheckPredicate7,  // Predicate_truncstore
/*  1083*/     OPC_Scope, 26, /*->1111*/ // 2 children in Scope
/*  1085*/      OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1087*/      OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1088*/      OPC_EmitMergeInputChains1_0,
/*  1089*/      OPC_EmitInteger32, 0, 
/*  1091*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 3,  // Results = #4
/*  1097*/      OPC_EmitInteger32, 0, 
/*  1099*/      OPC_EmitInteger32, 0, 
/*  1101*/      OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_8), 0|OPFL_Chain|OPFL_MemRefs,
                    5/*#Ops*/, 1, 2, 4, 5, 6, 
                // Src: (st GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 104
                // Dst: (SZ_SHARED_ST_8 GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1111*/     /*Scope*/ 26, /*->1138*/
/*  1112*/      OPC_CheckPredicate, 17, // Predicate_truncstorei16
/*  1114*/      OPC_CheckPredicate1,  // Predicate_anonymous_7412
/*  1115*/      OPC_EmitMergeInputChains1_0,
/*  1116*/      OPC_EmitInteger32, 0, 
/*  1118*/      OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                    MVT::i32, 1/*#Ops*/, 3,  // Results = #4
/*  1124*/      OPC_EmitInteger32, 0, 
/*  1126*/      OPC_EmitInteger32, 0, 
/*  1128*/      OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_16), 0|OPFL_Chain|OPFL_MemRefs,
                    5/*#Ops*/, 1, 2, 4, 5, 6, 
                // Src: (st GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei16>><<P:Predicate_anonymous_7412>> - Complexity = 104
                // Dst: (SZ_SHARED_ST_16 GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1138*/     0, /*End of Scope*/
/*  1139*/    /*Scope*/ 29, /*->1169*/
/*  1140*/     OPC_MoveChild2,
/*  1141*/     OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  1144*/     OPC_CheckPredicate, 14, // Predicate_shared_const_addr
/*  1146*/     OPC_CheckTypeI32,
/*  1147*/     OPC_MoveParent,
/*  1148*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1149*/     OPC_CheckPredicate4,  // Predicate_store
/*  1150*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1151*/     OPC_EmitMergeInputChains1_0,
/*  1152*/     OPC_EmitInteger32, 0, 
/*  1154*/     OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                   MVT::i32, 1/*#Ops*/, 3,  // Results = #4
/*  1160*/     OPC_EmitConvertToTarget2,
/*  1161*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                   3/*#Ops*/, 1, 4, 5, 
               // Src: (st i32:{ *:[i32] }:$v, (imm:{ *:[i32] })<<P:Predicate_shared_const_addr>>:$a)<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 28
               // Dst: (ST_SHARED GPR:{ *:[i32] }:$v, (MOVI:{ *:[i32] } 0:{ *:[i32] }), (imm:{ *:[i32] }):$a)
/*  1169*/    0, /*End of Scope*/
/*  1170*/   /*Scope*/ 50|128,1/*178*/, /*->1350*/
/*  1172*/    OPC_MoveChild2,
/*  1173*/    OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*  1176*/    OPC_Scope, 30, /*->1208*/ // 3 children in Scope
/*  1178*/     OPC_RecordChild0, // #2 = $rbase
/*  1179*/     OPC_MoveChild1,
/*  1180*/     OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*  1183*/     OPC_RecordChild0, // #3 = $ri
/*  1184*/     OPC_CheckChild1Integer, 4, 
/*  1186*/     OPC_CheckChild1TypeI32,
/*  1187*/     OPC_MoveParent,
/*  1188*/     OPC_CheckTypeI32,
/*  1189*/     OPC_MoveParent,
/*  1190*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1191*/     OPC_CheckPredicate4,  // Predicate_store
/*  1192*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1193*/     OPC_EmitMergeInputChains1_0,
/*  1194*/     OPC_EmitInteger32, 2, 
/*  1196*/     OPC_EmitInteger32, 0, 
/*  1198*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 1, 2, 3, 4, 5, 
               // Src: (st i32:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] })))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 15
               // Dst: (ST_SHARED_IDX GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*  1208*/    /*Scope*/ 30, /*->1239*/
/*  1209*/     OPC_MoveChild0,
/*  1210*/     OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*  1213*/     OPC_RecordChild0, // #2 = $ri
/*  1214*/     OPC_CheckChild1Integer, 4, 
/*  1216*/     OPC_CheckChild1TypeI32,
/*  1217*/     OPC_MoveParent,
/*  1218*/     OPC_RecordChild1, // #3 = $rbase
/*  1219*/     OPC_CheckTypeI32,
/*  1220*/     OPC_MoveParent,
/*  1221*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1222*/     OPC_CheckPredicate4,  // Predicate_store
/*  1223*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1224*/     OPC_EmitMergeInputChains1_0,
/*  1225*/     OPC_EmitInteger32, 2, 
/*  1227*/     OPC_EmitInteger32, 0, 
/*  1229*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 1, 3, 2, 4, 5, 
               // Src: (st i32:{ *:[i32] }:$v, (add:{ *:[i32] } (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] }), GPR:{ *:[i32] }:$rbase))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 15
               // Dst: (ST_SHARED_IDX GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*  1239*/    /*Scope*/ 109, /*->1349*/
/*  1240*/     OPC_RecordChild0, // #2 = $rbase
/*  1241*/     OPC_RecordChild1, // #3 = $off
/*  1242*/     OPC_Scope, 47, /*->1291*/ // 2 children in Scope
/*  1244*/      OPC_MoveChild1,
/*  1245*/      OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  1248*/      OPC_MoveParent,
/*  1249*/      OPC_CheckTypeI32,
/*  1250*/      OPC_MoveParent,
/*  1251*/      OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1252*/      OPC_Scope, 12, /*->1266*/ // 2 children in Scope
/*  1254*/       OPC_CheckPredicate4,  // Predicate_store
/*  1255*/       OPC_CheckPredicate1,  // Predicate_st_shared
/*  1256*/       OPC_EmitMergeInputChains1_0,
/*  1257*/       OPC_EmitConvertToTarget3,
/*  1258*/       OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                     3/*#Ops*/, 1, 2, 4, 
                 // Src: (st i32:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 10
                 // Dst: (ST_SHARED GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*  1266*/      /*Scope*/ 23, /*->1290*/
/*  1267*/       OPC_CheckPredicate7,  // Predicate_truncstore
/*  1268*/       OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1270*/       OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1271*/       OPC_EmitMergeInputChains1_0,
/*  1272*/       OPC_EmitStringInteger32, CCV::GPR8RegClassID,
/*  1274*/       OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                     MVT::i32, 2/*#Ops*/, 1, 4,  // Results = #5
/*  1281*/       OPC_EmitConvertToTarget3,
/*  1282*/       OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                     3/*#Ops*/, 5, 2, 6, 
                 // Src: (st GPR:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 10
                 // Dst: (ST_SHARED_W8 (COPY_TO_REGCLASS:{ *:[i32] } GPR:{ *:[i32] }:$v, GPR8:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*  1290*/      0, /*End of Scope*/
/*  1291*/     /*Scope*/ 56, /*->1348*/
/*  1292*/      OPC_CheckTypeI32,
/*  1293*/      OPC_MoveParent,
/*  1294*/      OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1295*/      OPC_Scope, 17, /*->1314*/ // 2 children in Scope
/*  1297*/       OPC_CheckPredicate4,  // Predicate_store
/*  1298*/       OPC_CheckPredicate1,  // Predicate_st_shared
/*  1299*/       OPC_EmitMergeInputChains1_0,
/*  1300*/       OPC_EmitInteger32, 0, 
/*  1302*/       OPC_EmitInteger32, 0, 
/*  1304*/       OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                     5/*#Ops*/, 1, 2, 3, 4, 5, 
                 // Src: (st i32:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 7
                 // Dst: (ST_SHARED_IDX GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1314*/      /*Scope*/ 32, /*->1347*/
/*  1315*/       OPC_CheckPredicate7,  // Predicate_truncstore
/*  1316*/       OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1318*/       OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1319*/       OPC_EmitMergeInputChains1_0,
/*  1320*/       OPC_EmitStringInteger32, CCV::GPR8RegClassID,
/*  1322*/       OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                     MVT::i32, 2/*#Ops*/, 1, 4,  // Results = #5
/*  1329*/       OPC_EmitNode1None, TARGET_VAL(CCV::ADD),
                     MVT::i32, 3/*#Ops*/, 2, 3, 2,  // Results = #6
/*  1337*/       OPC_EmitInteger32, 0, 
/*  1339*/       OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                     3/*#Ops*/, 5, 6, 7, 
                 // Src: (st GPR:{ *:[i32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 7
                 // Dst: (ST_SHARED_W8 (COPY_TO_REGCLASS:{ *:[i32] } GPR:{ *:[i32] }:$v, GPR8:{ *:[i32] }), (ADD:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, GPR:{ *:[i32] }:$rbase), 0:{ *:[i32] })
/*  1347*/      0, /*End of Scope*/
/*  1348*/     0, /*End of Scope*/
/*  1349*/    0, /*End of Scope*/
/*  1350*/   /*Scope*/ 44, /*->1395*/
/*  1351*/    OPC_RecordChild2, // #2 = $rbase
/*  1352*/    OPC_CheckChild2TypeI32,
/*  1353*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1354*/    OPC_Scope, 13, /*->1369*/ // 2 children in Scope
/*  1356*/     OPC_CheckPredicate4,  // Predicate_store
/*  1357*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1358*/     OPC_EmitMergeInputChains1_0,
/*  1359*/     OPC_EmitInteger32, 0, 
/*  1361*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                   3/*#Ops*/, 1, 2, 3, 
               // Src: (st i32:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 4
               // Dst: (ST_SHARED GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*  1369*/    /*Scope*/ 24, /*->1394*/
/*  1370*/     OPC_CheckPredicate7,  // Predicate_truncstore
/*  1371*/     OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1373*/     OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1374*/     OPC_EmitMergeInputChains1_0,
/*  1375*/     OPC_EmitStringInteger32, CCV::GPR8RegClassID,
/*  1377*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 3,  // Results = #4
/*  1384*/     OPC_EmitInteger32, 0, 
/*  1386*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                   3/*#Ops*/, 4, 2, 5, 
               // Src: (st GPR:{ *:[i32] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 4
               // Dst: (ST_SHARED_W8 (COPY_TO_REGCLASS:{ *:[i32] } GPR:{ *:[i32] }:$v, GPR8:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*  1394*/    0, /*End of Scope*/
/*  1395*/   0, /*End of Scope*/
/*  1396*/  /*Scope*/ 32|128,2/*288*/, /*->1686*/
/*  1398*/   OPC_CheckChild1Type, MVT::i16,
/*  1400*/   OPC_Scope, 67, /*->1469*/ // 4 children in Scope
/*  1402*/    OPC_MoveChild2,
/*  1403*/    OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*  1406*/    OPC_RecordChild0, // #2 = $rbase
/*  1407*/    OPC_RecordChild1, // #3 = $ri
/*  1408*/    OPC_CheckTypeI32,
/*  1409*/    OPC_MoveParent,
/*  1410*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1411*/    OPC_Scope, 28, /*->1441*/ // 2 children in Scope
/*  1413*/     OPC_CheckPredicate7,  // Predicate_truncstore
/*  1414*/     OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1416*/     OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1417*/     OPC_EmitMergeInputChains1_0,
/*  1418*/     OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  1420*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 4,  // Results = #5
/*  1427*/     OPC_EmitInteger32, 0, 
/*  1429*/     OPC_EmitInteger32, 0, 
/*  1431*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_8), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 5, 2, 3, 6, 7, 
               // Src: (st GPR16:{ *:[i16] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 107
               // Dst: (SZ_SHARED_ST_8 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1441*/    /*Scope*/ 26, /*->1468*/
/*  1442*/     OPC_CheckPredicate4,  // Predicate_store
/*  1443*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1444*/     OPC_EmitMergeInputChains1_0,
/*  1445*/     OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  1447*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 4,  // Results = #5
/*  1454*/     OPC_EmitInteger32, 0, 
/*  1456*/     OPC_EmitInteger32, 0, 
/*  1458*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_16), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 5, 2, 3, 6, 7, 
               // Src: (st GPR16:{ *:[i16] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 107
               // Dst: (SZ_SHARED_ST_16 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1468*/    0, /*End of Scope*/
/*  1469*/   /*Scope*/ 77, /*->1547*/
/*  1470*/    OPC_RecordChild2, // #2 = $rbase
/*  1471*/    OPC_CheckChild2TypeI32,
/*  1472*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1473*/    OPC_Scope, 36, /*->1511*/ // 2 children in Scope
/*  1475*/     OPC_CheckPredicate7,  // Predicate_truncstore
/*  1476*/     OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1478*/     OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1479*/     OPC_EmitMergeInputChains1_0,
/*  1480*/     OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  1482*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 3,  // Results = #4
/*  1489*/     OPC_EmitInteger32, 0, 
/*  1491*/     OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                   MVT::i32, 1/*#Ops*/, 5,  // Results = #6
/*  1497*/     OPC_EmitInteger32, 0, 
/*  1499*/     OPC_EmitInteger32, 0, 
/*  1501*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_8), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 4, 2, 6, 7, 8, 
               // Src: (st GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 104
               // Dst: (SZ_SHARED_ST_8 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1511*/    /*Scope*/ 34, /*->1546*/
/*  1512*/     OPC_CheckPredicate4,  // Predicate_store
/*  1513*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1514*/     OPC_EmitMergeInputChains1_0,
/*  1515*/     OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  1517*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 3,  // Results = #4
/*  1524*/     OPC_EmitInteger32, 0, 
/*  1526*/     OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                   MVT::i32, 1/*#Ops*/, 5,  // Results = #6
/*  1532*/     OPC_EmitInteger32, 0, 
/*  1534*/     OPC_EmitInteger32, 0, 
/*  1536*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::SZ_SHARED_ST_16), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 4, 2, 6, 7, 8, 
               // Src: (st GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 104
               // Dst: (SZ_SHARED_ST_16 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, (MOVI:{ *:[i32] } 0:{ *:[i32] }), 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1546*/    0, /*End of Scope*/
/*  1547*/   /*Scope*/ 92, /*->1640*/
/*  1548*/    OPC_MoveChild2,
/*  1549*/    OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*  1552*/    OPC_RecordChild0, // #2 = $rbase
/*  1553*/    OPC_RecordChild1, // #3 = $off
/*  1554*/    OPC_Scope, 47, /*->1603*/ // 2 children in Scope
/*  1556*/     OPC_MoveChild1,
/*  1557*/     OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  1560*/     OPC_MoveParent,
/*  1561*/     OPC_CheckTypeI32,
/*  1562*/     OPC_MoveParent,
/*  1563*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1564*/     OPC_Scope, 12, /*->1578*/ // 2 children in Scope
/*  1566*/      OPC_CheckPredicate4,  // Predicate_store
/*  1567*/      OPC_CheckPredicate1,  // Predicate_st_shared
/*  1568*/      OPC_EmitMergeInputChains1_0,
/*  1569*/      OPC_EmitConvertToTarget3,
/*  1570*/      OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W16), 0|OPFL_Chain|OPFL_MemRefs,
                    3/*#Ops*/, 1, 2, 4, 
                // Src: (st GPR16:{ *:[i16] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 10
                // Dst: (ST_SHARED_W16 GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*  1578*/     /*Scope*/ 23, /*->1602*/
/*  1579*/      OPC_CheckPredicate7,  // Predicate_truncstore
/*  1580*/      OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1582*/      OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1583*/      OPC_EmitMergeInputChains1_0,
/*  1584*/      OPC_EmitStringInteger32, CCV::GPR8RegClassID,
/*  1586*/      OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                    MVT::i32, 2/*#Ops*/, 1, 4,  // Results = #5
/*  1593*/      OPC_EmitConvertToTarget3,
/*  1594*/      OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                    3/*#Ops*/, 5, 2, 6, 
                // Src: (st GPR16:{ *:[i16] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 10
                // Dst: (ST_SHARED_W8 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR8:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*  1602*/     0, /*End of Scope*/
/*  1603*/    /*Scope*/ 35, /*->1639*/
/*  1604*/     OPC_CheckTypeI32,
/*  1605*/     OPC_MoveParent,
/*  1606*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1607*/     OPC_CheckPredicate7,  // Predicate_truncstore
/*  1608*/     OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1610*/     OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1611*/     OPC_EmitMergeInputChains1_0,
/*  1612*/     OPC_EmitStringInteger32, CCV::GPR8RegClassID,
/*  1614*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 4,  // Results = #5
/*  1621*/     OPC_EmitNode1None, TARGET_VAL(CCV::ADD),
                   MVT::i32, 3/*#Ops*/, 2, 3, 2,  // Results = #6
/*  1629*/     OPC_EmitInteger32, 0, 
/*  1631*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                   3/*#Ops*/, 5, 6, 7, 
               // Src: (st GPR16:{ *:[i16] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 7
               // Dst: (ST_SHARED_W8 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR8:{ *:[i32] }), (ADD:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, GPR:{ *:[i32] }:$rbase), 0:{ *:[i32] })
/*  1639*/    0, /*End of Scope*/
/*  1640*/   /*Scope*/ 44, /*->1685*/
/*  1641*/    OPC_RecordChild2, // #2 = $rbase
/*  1642*/    OPC_CheckChild2TypeI32,
/*  1643*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1644*/    OPC_Scope, 13, /*->1659*/ // 2 children in Scope
/*  1646*/     OPC_CheckPredicate4,  // Predicate_store
/*  1647*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1648*/     OPC_EmitMergeInputChains1_0,
/*  1649*/     OPC_EmitInteger32, 0, 
/*  1651*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W16), 0|OPFL_Chain|OPFL_MemRefs,
                   3/*#Ops*/, 1, 2, 3, 
               // Src: (st GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 4
               // Dst: (ST_SHARED_W16 GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*  1659*/    /*Scope*/ 24, /*->1684*/
/*  1660*/     OPC_CheckPredicate7,  // Predicate_truncstore
/*  1661*/     OPC_CheckPredicate, 8, // Predicate_truncstorei8
/*  1663*/     OPC_CheckPredicate1,  // Predicate_st_shared_8
/*  1664*/     OPC_EmitMergeInputChains1_0,
/*  1665*/     OPC_EmitStringInteger32, CCV::GPR8RegClassID,
/*  1667*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 1, 3,  // Results = #4
/*  1674*/     OPC_EmitInteger32, 0, 
/*  1676*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_W8), 0|OPFL_Chain|OPFL_MemRefs,
                   3/*#Ops*/, 4, 2, 5, 
               // Src: (st GPR16:{ *:[i16] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_truncstore>><<P:Predicate_truncstorei8>><<P:Predicate_st_shared_8>> - Complexity = 4
               // Dst: (ST_SHARED_W8 (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$v, GPR8:{ *:[i32] }), GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*  1684*/    0, /*End of Scope*/
/*  1685*/   0, /*End of Scope*/
/*  1686*/  /*Scope*/ 40|128,1/*168*/, /*->1856*/
/*  1688*/   OPC_CheckChild1Type, MVT::f32,
/*  1690*/   OPC_Scope, 30, /*->1722*/ // 3 children in Scope
/*  1692*/    OPC_RecordChild2, // #2 = $a
/*  1693*/    OPC_MoveChild2,
/*  1694*/    OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  1697*/    OPC_CheckPredicate, 14, // Predicate_shared_const_addr
/*  1699*/    OPC_CheckTypeI32,
/*  1700*/    OPC_MoveParent,
/*  1701*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1702*/    OPC_CheckPredicate4,  // Predicate_store
/*  1703*/    OPC_CheckPredicate1,  // Predicate_st_shared
/*  1704*/    OPC_EmitMergeInputChains1_0,
/*  1705*/    OPC_EmitInteger32, 0, 
/*  1707*/    OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                  MVT::i32, 1/*#Ops*/, 3,  // Results = #4
/*  1713*/    OPC_EmitConvertToTarget2,
/*  1714*/    OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                  3/*#Ops*/, 1, 4, 5, 
              // Src: (st f32:{ *:[f32] }:$v, (imm:{ *:[i32] })<<P:Predicate_shared_const_addr>>:$a)<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 28
              // Dst: (ST_SHARED GPR:{ *:[f32] }:$v, (MOVI:{ *:[i32] } 0:{ *:[i32] }), (imm:{ *:[i32] }):$a)
/*  1722*/   /*Scope*/ 115, /*->1838*/
/*  1723*/    OPC_MoveChild2,
/*  1724*/    OPC_CheckOpcode, TARGET_VAL(ISD::ADD),
/*  1727*/    OPC_Scope, 30, /*->1759*/ // 3 children in Scope
/*  1729*/     OPC_RecordChild0, // #2 = $rbase
/*  1730*/     OPC_MoveChild1,
/*  1731*/     OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*  1734*/     OPC_RecordChild0, // #3 = $ri
/*  1735*/     OPC_CheckChild1Integer, 4, 
/*  1737*/     OPC_CheckChild1TypeI32,
/*  1738*/     OPC_MoveParent,
/*  1739*/     OPC_CheckTypeI32,
/*  1740*/     OPC_MoveParent,
/*  1741*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1742*/     OPC_CheckPredicate4,  // Predicate_store
/*  1743*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1744*/     OPC_EmitMergeInputChains1_0,
/*  1745*/     OPC_EmitInteger32, 2, 
/*  1747*/     OPC_EmitInteger32, 0, 
/*  1749*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 1, 2, 3, 4, 5, 
               // Src: (st f32:{ *:[f32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] })))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 15
               // Dst: (ST_SHARED_IDX GPR:{ *:[f32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*  1759*/    /*Scope*/ 30, /*->1790*/
/*  1760*/     OPC_MoveChild0,
/*  1761*/     OPC_CheckOpcode, TARGET_VAL(ISD::SHL),
/*  1764*/     OPC_RecordChild0, // #2 = $ri
/*  1765*/     OPC_CheckChild1Integer, 4, 
/*  1767*/     OPC_CheckChild1TypeI32,
/*  1768*/     OPC_MoveParent,
/*  1769*/     OPC_RecordChild1, // #3 = $rbase
/*  1770*/     OPC_CheckTypeI32,
/*  1771*/     OPC_MoveParent,
/*  1772*/     OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1773*/     OPC_CheckPredicate4,  // Predicate_store
/*  1774*/     OPC_CheckPredicate1,  // Predicate_st_shared
/*  1775*/     OPC_EmitMergeInputChains1_0,
/*  1776*/     OPC_EmitInteger32, 2, 
/*  1778*/     OPC_EmitInteger32, 0, 
/*  1780*/     OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                   5/*#Ops*/, 1, 3, 2, 4, 5, 
               // Src: (st f32:{ *:[f32] }:$v, (add:{ *:[i32] } (shl:{ *:[i32] } GPR:{ *:[i32] }:$ri, 2:{ *:[i32] }), GPR:{ *:[i32] }:$rbase))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 15
               // Dst: (ST_SHARED_IDX GPR:{ *:[f32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 1:{ *:[i32] }, 0:{ *:[i32] })
/*  1790*/    /*Scope*/ 46, /*->1837*/
/*  1791*/     OPC_RecordChild0, // #2 = $rbase
/*  1792*/     OPC_RecordChild1, // #3 = $off
/*  1793*/     OPC_Scope, 20, /*->1815*/ // 2 children in Scope
/*  1795*/      OPC_MoveChild1,
/*  1796*/      OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  1799*/      OPC_MoveParent,
/*  1800*/      OPC_CheckTypeI32,
/*  1801*/      OPC_MoveParent,
/*  1802*/      OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1803*/      OPC_CheckPredicate4,  // Predicate_store
/*  1804*/      OPC_CheckPredicate1,  // Predicate_st_shared
/*  1805*/      OPC_EmitMergeInputChains1_0,
/*  1806*/      OPC_EmitConvertToTarget3,
/*  1807*/      OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                    3/*#Ops*/, 1, 2, 4, 
                // Src: (st f32:{ *:[f32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 10
                // Dst: (ST_SHARED GPR:{ *:[f32] }:$v, GPR:{ *:[i32] }:$rbase, (imm:{ *:[i32] }):$off)
/*  1815*/     /*Scope*/ 20, /*->1836*/
/*  1816*/      OPC_CheckTypeI32,
/*  1817*/      OPC_MoveParent,
/*  1818*/      OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1819*/      OPC_CheckPredicate4,  // Predicate_store
/*  1820*/      OPC_CheckPredicate1,  // Predicate_st_shared
/*  1821*/      OPC_EmitMergeInputChains1_0,
/*  1822*/      OPC_EmitInteger32, 0, 
/*  1824*/      OPC_EmitInteger32, 0, 
/*  1826*/      OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED_IDX), 0|OPFL_Chain|OPFL_MemRefs,
                    5/*#Ops*/, 1, 2, 3, 4, 5, 
                // Src: (st f32:{ *:[f32] }:$v, (add:{ *:[i32] } GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri))<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 7
                // Dst: (ST_SHARED_IDX GPR:{ *:[f32] }:$v, GPR:{ *:[i32] }:$rbase, GPR:{ *:[i32] }:$ri, 0:{ *:[i32] }, 0:{ *:[i32] })
/*  1836*/     0, /*End of Scope*/
/*  1837*/    0, /*End of Scope*/
/*  1838*/   /*Scope*/ 16, /*->1855*/
/*  1839*/    OPC_RecordChild2, // #2 = $rbase
/*  1840*/    OPC_CheckChild2TypeI32,
/*  1841*/    OPC_CheckPredicate2,  // Predicate_unindexedstore
/*  1842*/    OPC_CheckPredicate4,  // Predicate_store
/*  1843*/    OPC_CheckPredicate1,  // Predicate_st_shared
/*  1844*/    OPC_EmitMergeInputChains1_0,
/*  1845*/    OPC_EmitInteger32, 0, 
/*  1847*/    OPC_MorphNodeTo0, TARGET_VAL(CCV::ST_SHARED), 0|OPFL_Chain|OPFL_MemRefs,
                  3/*#Ops*/, 1, 2, 3, 
              // Src: (st f32:{ *:[f32] }:$v, GPR:{ *:[i32] }:$rbase)<<P:Predicate_unindexedstore>><<P:Predicate_store>><<P:Predicate_st_shared>> - Complexity = 4
              // Dst: (ST_SHARED GPR:{ *:[f32] }:$v, GPR:{ *:[i32] }:$rbase, 0:{ *:[i32] })
/*  1855*/   0, /*End of Scope*/
/*  1856*/  0, /*End of Scope*/
/*  1857*/ /*SwitchOpcode*/ 116, TARGET_VAL(ISD::ADD),// ->1976
/*  1860*/  OPC_Scope, 50, /*->1912*/ // 3 children in Scope
/*  1862*/   OPC_RecordChild0, // #0 = $a
/*  1863*/   OPC_RecordChild1, // #1 = $i
/*  1864*/   OPC_MoveChild1,
/*  1865*/   OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  1868*/   OPC_Scope, 12, /*->1882*/ // 3 children in Scope
/*  1870*/    OPC_CheckPredicate, 12, // Predicate_simm13_imm
/*  1872*/    OPC_MoveParent,
/*  1873*/    OPC_CheckTypeI32,
/*  1874*/    OPC_EmitConvertToTarget1,
/*  1875*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::ADDI),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (add:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_imm>>:$i) - Complexity = 17
              // Dst: (ADDI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  1882*/   /*Scope*/ 12, /*->1895*/
/*  1883*/    OPC_CheckPredicate, 18, // Predicate_uimm29_imm
/*  1885*/    OPC_MoveParent,
/*  1886*/    OPC_CheckTypeI32,
/*  1887*/    OPC_EmitConvertToTarget1,
/*  1888*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::ADDI48),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (add:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm29_imm>>:$i) - Complexity = 12
              // Dst: (ADDI48:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  1895*/   /*Scope*/ 15, /*->1911*/
/*  1896*/    OPC_CheckPredicate, 12, // Predicate_simm13_imm16
/*  1898*/    OPC_MoveParent,
/*  1899*/    OPC_CheckType, MVT::i16,
/*  1901*/    OPC_EmitNodeXForm, 0, 1, // as_i32imm
/*  1904*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::ADDI_W16),
                  MVT::i16, 2/*#Ops*/, 0, 2, 
              // Src: (add:{ *:[i16] } GPR16:{ *:[i16] }:$a, (imm:{ *:[i16] })<<P:Predicate_simm13_imm16>>:$i) - Complexity = 7
              // Dst: (ADDI_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, (as_i32imm:{ *:[i32] } ?:{ *:[i16] }:$i))
/*  1911*/   0, /*End of Scope*/
/*  1912*/  /*Scope*/ 17, /*->1930*/
/*  1913*/   OPC_MoveChild0,
/*  1914*/   OPC_CheckOpcode, TARGET_VAL(ISD::MUL),
/*  1917*/   OPC_RecordChild0, // #0 = $a
/*  1918*/   OPC_RecordChild1, // #1 = $b
/*  1919*/   OPC_MoveParent,
/*  1920*/   OPC_RecordChild1, // #2 = $c
/*  1921*/   OPC_CheckTypeI32,
/*  1922*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MADLO),
                 MVT::i32, 3/*#Ops*/, 0, 1, 2, 
             // Src: (add:{ *:[i32] } (mul:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b), GPR:{ *:[i32] }:$c) - Complexity = 6
             // Dst: (MADLO:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$c)
/*  1930*/  /*Scope*/ 44, /*->1975*/
/*  1931*/   OPC_RecordChild0, // #0 = $c
/*  1932*/   OPC_Scope, 16, /*->1950*/ // 2 children in Scope
/*  1934*/    OPC_MoveChild1,
/*  1935*/    OPC_CheckOpcode, TARGET_VAL(ISD::MUL),
/*  1938*/    OPC_RecordChild0, // #1 = $a
/*  1939*/    OPC_RecordChild1, // #2 = $b
/*  1940*/    OPC_MoveParent,
/*  1941*/    OPC_CheckTypeI32,
/*  1942*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::MADLO),
                  MVT::i32, 3/*#Ops*/, 1, 2, 0, 
              // Src: (add:{ *:[i32] } GPR:{ *:[i32] }:$c, (mul:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b)) - Complexity = 6
              // Dst: (MADLO:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$c)
/*  1950*/   /*Scope*/ 23, /*->1974*/
/*  1951*/    OPC_RecordChild1, // #1 = $b
/*  1952*/    OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->1963
/*  1955*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::ADD),
                   MVT::i32, 3/*#Ops*/, 0, 1, 0, 
               // Src: (add:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
               // Dst: (ADD:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  1963*/    /*SwitchType*/ 8, MVT::i16,// ->1973
/*  1965*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::ADD_W16),
                   MVT::i16, 3/*#Ops*/, 0, 1, 0, 
               // Src: (add:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
               // Dst: (ADD_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  1973*/    0, // EndSwitchType
/*  1974*/   0, /*End of Scope*/
/*  1975*/  0, /*End of Scope*/
/*  1976*/ /*SwitchOpcode*/ 79, TARGET_VAL(ISD::Constant),// ->2058
/*  1979*/  OPC_Scope, 11, /*->1992*/ // 4 children in Scope
/*  1981*/   OPC_RecordNode, // #0 = $i
/*  1982*/   OPC_CheckPredicate, 19, // Predicate_uimm17_imm
/*  1984*/   OPC_CheckTypeI32,
/*  1985*/   OPC_EmitConvertToTarget0,
/*  1986*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MOVI),
                 MVT::i32, 1/*#Ops*/, 1, 
             // Src: (imm:{ *:[i32] })<<P:Predicate_uimm17_imm>>:$i - Complexity = 14
             // Dst: (MOVI:{ *:[i32] } (imm:{ *:[i32] }):$i)
/*  1992*/  /*Scope*/ 16, /*->2009*/
/*  1993*/   OPC_CheckInteger, 3, 
/*  1995*/   OPC_CheckType, MVT::i1,
/*  1997*/   OPC_EmitInteger32, 126|128,127|128,127|128,127|128,31/*8589934590*/, 
/*  2003*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::PMOV_IMM),
                 MVT::i1, 1/*#Ops*/, 0, 
             // Src: -1:{ *:[i1] } - Complexity = 5
             // Dst: (PMOV_IMM:{ *:[i1] } 4294967295:{ *:[i32] })
/*  2009*/  /*Scope*/ 12, /*->2022*/
/*  2010*/   OPC_CheckInteger, 0, 
/*  2012*/   OPC_CheckType, MVT::i1,
/*  2014*/   OPC_EmitInteger32, 0, 
/*  2016*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::PMOV_IMM),
                 MVT::i1, 1/*#Ops*/, 0, 
             // Src: 0:{ *:[i1] } - Complexity = 5
             // Dst: (PMOV_IMM:{ *:[i1] } 0:{ *:[i32] })
/*  2022*/  /*Scope*/ 34, /*->2057*/
/*  2023*/   OPC_RecordNode, // #0 = $i
/*  2024*/   OPC_SwitchType /*2 cases */, 9, MVT::i32,// ->2036
/*  2027*/    OPC_EmitNodeXForm, 1, 0, // imm_bits32
/*  2030*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::MOVI48),
                  MVT::i32, 1/*#Ops*/, 1, 
              // Src: (imm:{ *:[i32] }):$i - Complexity = 3
              // Dst: (MOVI48:{ *:[i32] } (imm_bits32:{ *:[i32] } ?:{ *:[i32] }:$i))
/*  2036*/   /*SwitchType*/ 18, MVT::i16,// ->2056
/*  2038*/    OPC_EmitNodeXForm, 2, 0, // imm16_bits
/*  2041*/    OPC_EmitNode1None, TARGET_VAL(CCV::MOVI),
                  MVT::i32, 1/*#Ops*/, 1,  // Results = #2
/*  2047*/    OPC_EmitInteger32, 0, 
/*  2049*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                  MVT::i16, 2/*#Ops*/, 2, 3, 
              // Src: (imm:{ *:[i16] }):$i - Complexity = 3
              // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (MOVI:{ *:[i32] } (imm16_bits:{ *:[i32] } ?:{ *:[i16] }:$i)), 0:{ *:[i32] })
/*  2056*/   0, // EndSwitchType
/*  2057*/  0, /*End of Scope*/
/*  2058*/ /*SwitchOpcode*/ 111, TARGET_VAL(ISD::AND),// ->2172
/*  2061*/  OPC_Scope, 18, /*->2081*/ // 3 children in Scope
/*  2063*/   OPC_RecordChild0, // #0 = $a
/*  2064*/   OPC_MoveChild1,
/*  2065*/   OPC_CheckOpcode, TARGET_VAL(ISD::XOR),
/*  2068*/   OPC_RecordChild0, // #1 = $b
/*  2069*/   OPC_CheckChild1Integer, 3, 
/*  2071*/   OPC_MoveParent,
/*  2072*/   OPC_CheckTypeI32,
/*  2073*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::ANDN),
                 MVT::i32, 3/*#Ops*/, 0, 1, 0, 
             // Src: (and:{ *:[i32] } GPR:{ *:[i32] }:$a, (xor:{ *:[i32] } GPR:{ *:[i32] }:$b, -1:{ *:[i32] })) - Complexity = 11
             // Dst: (ANDN:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2081*/  /*Scope*/ 18, /*->2100*/
/*  2082*/   OPC_MoveChild0,
/*  2083*/   OPC_CheckOpcode, TARGET_VAL(ISD::XOR),
/*  2086*/   OPC_RecordChild0, // #0 = $b
/*  2087*/   OPC_CheckChild1Integer, 3, 
/*  2089*/   OPC_MoveParent,
/*  2090*/   OPC_RecordChild1, // #1 = $a
/*  2091*/   OPC_CheckTypeI32,
/*  2092*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::ANDN),
                 MVT::i32, 3/*#Ops*/, 1, 0, 1, 
             // Src: (and:{ *:[i32] } (xor:{ *:[i32] } GPR:{ *:[i32] }:$b, -1:{ *:[i32] }), GPR:{ *:[i32] }:$a) - Complexity = 11
             // Dst: (ANDN:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2100*/  /*Scope*/ 70, /*->2171*/
/*  2101*/   OPC_RecordChild0, // #0 = $a
/*  2102*/   OPC_RecordChild1, // #1 = $i
/*  2103*/   OPC_Scope, 34, /*->2139*/ // 4 children in Scope
/*  2105*/    OPC_MoveChild1,
/*  2106*/    OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2109*/    OPC_Scope, 14, /*->2125*/ // 2 children in Scope
/*  2111*/     OPC_CheckPredicate, 20, // Predicate_simm13_not_imm
/*  2113*/     OPC_MoveParent,
/*  2114*/     OPC_CheckTypeI32,
/*  2115*/     OPC_EmitNodeXForm, 3, 1, // imm_not
/*  2118*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::ANDNI),
                   MVT::i32, 2/*#Ops*/, 0, 2, 
               // Src: (and:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_not_imm>>:$i) - Complexity = 7
               // Dst: (ANDNI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm_not:{ *:[i32] } ?:{ *:[i32] }:$i))
/*  2125*/    /*Scope*/ 12, /*->2138*/
/*  2126*/     OPC_CheckPredicate, 12, // Predicate_simm13_imm
/*  2128*/     OPC_MoveParent,
/*  2129*/     OPC_CheckTypeI32,
/*  2130*/     OPC_EmitConvertToTarget1,
/*  2131*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::ANDI),
                   MVT::i32, 2/*#Ops*/, 0, 2, 
               // Src: (and:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_imm>>:$i) - Complexity = 7
               // Dst: (ANDI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2138*/    0, /*End of Scope*/
/*  2139*/   /*Scope*/ 9, /*->2149*/
/*  2140*/    OPC_CheckTypeI32,
/*  2141*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::AND),
                  MVT::i32, 3/*#Ops*/, 0, 1, 0, 
              // Src: (and:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (AND:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2149*/   /*Scope*/ 9, /*->2159*/
/*  2150*/    OPC_CheckType, MVT::i1,
/*  2152*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_PAND),
                  MVT::i1, 2/*#Ops*/, 0, 1, 
              // Src: (and:{ *:[i1] } PR:{ *:[i1] }:$a, PR:{ *:[i1] }:$b) - Complexity = 3
              // Dst: (PSEUDO_PAND:{ *:[i1] } PR:{ *:[i1] }:$a, PR:{ *:[i1] }:$b)
/*  2159*/   /*Scope*/ 10, /*->2170*/
/*  2160*/    OPC_CheckType, MVT::i16,
/*  2162*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::AND_W16),
                  MVT::i16, 3/*#Ops*/, 0, 1, 0, 
              // Src: (and:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
              // Dst: (AND_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  2170*/   0, /*End of Scope*/
/*  2171*/  0, /*End of Scope*/
/*  2172*/ /*SwitchOpcode*/ 20, TARGET_VAL(ISD::CALLSEQ_START),// ->2195
/*  2175*/  OPC_RecordNode, // #0 = 'callseq_start' chained node
/*  2176*/  OPC_RecordChild1, // #1 = $a
/*  2177*/  OPC_MoveChild1,
/*  2178*/  OPC_CheckOpcode, TARGET_VAL(ISD::TargetConstant),
/*  2181*/  OPC_MoveSibling2,
/*  2182*/  OPC_CheckOpcode, TARGET_VAL(ISD::TargetConstant),
/*  2185*/  OPC_RecordNode, // #2 = $b
/*  2186*/  OPC_MoveParent,
/*  2187*/  OPC_EmitMergeInputChains1_0,
/*  2188*/  OPC_MorphNodeTo0, TARGET_VAL(CCV::ADJCALLSTACKDOWN), 0|OPFL_Chain|OPFL_GlueOutput,
                2/*#Ops*/, 1, 2, 
            // Src: (callseq_start (timm:{ *:[i32] }):$a, (timm:{ *:[i32] }):$b) - Complexity = 9
            // Dst: (ADJCALLSTACKDOWN (timm:{ *:[i32] }):$a, (timm:{ *:[i32] }):$b)
/*  2195*/ /*SwitchOpcode*/ 21, TARGET_VAL(ISD::CALLSEQ_END),// ->2219
/*  2198*/  OPC_RecordNode, // #0 = 'callseq_end' chained node
/*  2199*/  OPC_CaptureGlueInput,
/*  2200*/  OPC_RecordChild1, // #1 = $a
/*  2201*/  OPC_MoveChild1,
/*  2202*/  OPC_CheckOpcode, TARGET_VAL(ISD::TargetConstant),
/*  2205*/  OPC_MoveSibling2,
/*  2206*/  OPC_CheckOpcode, TARGET_VAL(ISD::TargetConstant),
/*  2209*/  OPC_RecordNode, // #2 = $b
/*  2210*/  OPC_MoveParent,
/*  2211*/  OPC_EmitMergeInputChains1_0,
/*  2212*/  OPC_MorphNodeTo0, TARGET_VAL(CCV::ADJCALLSTACKUP), 0|OPFL_Chain|OPFL_GlueInput|OPFL_GlueOutput,
                2/*#Ops*/, 1, 2, 
            // Src: (callseq_end (timm:{ *:[i32] }):$a, (timm:{ *:[i32] }):$b) - Complexity = 9
            // Dst: (ADJCALLSTACKUP (timm:{ *:[i32] }):$a, (timm:{ *:[i32] }):$b)
/*  2219*/ /*SwitchOpcode*/ 58, TARGET_VAL(ISD::SUB),// ->2280
/*  2222*/  OPC_Scope, 12, /*->2236*/ // 2 children in Scope
/*  2224*/   OPC_CheckChild0Integer, 0, 
/*  2226*/   OPC_RecordChild1, // #0 = $a
/*  2227*/   OPC_CheckTypeI32,
/*  2228*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::NEG),
                 MVT::i32, 3/*#Ops*/, 0, 0, 0, 
             // Src: (sub:{ *:[i32] } 0:{ *:[i32] }, GPR:{ *:[i32] }:$a) - Complexity = 8
             // Dst: (NEG:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  2236*/  /*Scope*/ 42, /*->2279*/
/*  2237*/   OPC_RecordChild0, // #0 = $a
/*  2238*/   OPC_RecordChild1, // #1 = $i
/*  2239*/   OPC_Scope, 16, /*->2257*/ // 3 children in Scope
/*  2241*/    OPC_MoveChild1,
/*  2242*/    OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2245*/    OPC_CheckPredicate, 12, // Predicate_simm13_imm
/*  2247*/    OPC_MoveParent,
/*  2248*/    OPC_CheckTypeI32,
/*  2249*/    OPC_EmitConvertToTarget1,
/*  2250*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::SUBI),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (sub:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_imm>>:$i) - Complexity = 7
              // Dst: (SUBI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2257*/   /*Scope*/ 9, /*->2267*/
/*  2258*/    OPC_CheckTypeI32,
/*  2259*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::SUB),
                  MVT::i32, 3/*#Ops*/, 0, 1, 0, 
              // Src: (sub:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (SUB:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2267*/   /*Scope*/ 10, /*->2278*/
/*  2268*/    OPC_CheckType, MVT::i16,
/*  2270*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::SUB_W16),
                  MVT::i16, 3/*#Ops*/, 0, 1, 0, 
              // Src: (sub:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
              // Dst: (SUB_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  2278*/   0, /*End of Scope*/
/*  2279*/  0, /*End of Scope*/
/*  2280*/ /*SwitchOpcode*/ 65, TARGET_VAL(ISD::XOR),// ->2348
/*  2283*/  OPC_RecordChild0, // #0 = $a
/*  2284*/  OPC_Scope, 9, /*->2295*/ // 2 children in Scope
/*  2286*/   OPC_CheckChild1Integer, 3, 
/*  2288*/   OPC_CheckTypeI32,
/*  2289*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_NOT),
                 MVT::i32, 1/*#Ops*/, 0, 
             // Src: (xor:{ *:[i32] } GPR:{ *:[i32] }:$a, -1:{ *:[i32] }) - Complexity = 8
             // Dst: (C_NOT:{ *:[i32] } GPR:{ *:[i32] }:$a)
/*  2295*/  /*Scope*/ 51, /*->2347*/
/*  2296*/   OPC_RecordChild1, // #1 = $i
/*  2297*/   OPC_Scope, 16, /*->2315*/ // 4 children in Scope
/*  2299*/    OPC_MoveChild1,
/*  2300*/    OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2303*/    OPC_CheckPredicate, 12, // Predicate_simm13_imm
/*  2305*/    OPC_MoveParent,
/*  2306*/    OPC_CheckTypeI32,
/*  2307*/    OPC_EmitConvertToTarget1,
/*  2308*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::XORI),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (xor:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_imm>>:$i) - Complexity = 7
              // Dst: (XORI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2315*/   /*Scope*/ 9, /*->2325*/
/*  2316*/    OPC_CheckTypeI32,
/*  2317*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::XOR),
                  MVT::i32, 3/*#Ops*/, 0, 1, 0, 
              // Src: (xor:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (XOR:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2325*/   /*Scope*/ 9, /*->2335*/
/*  2326*/    OPC_CheckType, MVT::i1,
/*  2328*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_PXOR),
                  MVT::i1, 2/*#Ops*/, 0, 1, 
              // Src: (xor:{ *:[i1] } PR:{ *:[i1] }:$a, PR:{ *:[i1] }:$b) - Complexity = 3
              // Dst: (PSEUDO_PXOR:{ *:[i1] } PR:{ *:[i1] }:$a, PR:{ *:[i1] }:$b)
/*  2335*/   /*Scope*/ 10, /*->2346*/
/*  2336*/    OPC_CheckType, MVT::i16,
/*  2338*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::XOR_W16),
                  MVT::i16, 3/*#Ops*/, 0, 1, 0, 
              // Src: (xor:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
              // Dst: (XOR_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  2346*/   0, /*End of Scope*/
/*  2347*/  0, /*End of Scope*/
/*  2348*/ /*SwitchOpcode*/ 120, TARGET_VAL(ISD::SHL),// ->2471
/*  2351*/  OPC_RecordChild0, // #0 = $a
/*  2352*/  OPC_RecordChild1, // #1 = $i
/*  2353*/  OPC_Scope, 64, /*->2419*/ // 2 children in Scope
/*  2355*/   OPC_MoveChild1,
/*  2356*/   OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2359*/   OPC_CheckTypeI32,
/*  2360*/   OPC_Scope, 12, /*->2374*/ // 2 children in Scope
/*  2362*/    OPC_CheckPredicate, 15, // Predicate_uimm4_imm
/*  2364*/    OPC_MoveParent,
/*  2365*/    OPC_CheckTypeI32,
/*  2366*/    OPC_EmitConvertToTarget1,
/*  2367*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_SHLI),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (shl:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm4_imm>>:$i) - Complexity = 7
              // Dst: (C_SHLI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2374*/   /*Scope*/ 43, /*->2418*/
/*  2375*/    OPC_CheckPredicate, 16, // Predicate_uimm5_imm
/*  2377*/    OPC_MoveParent,
/*  2378*/    OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2389
/*  2381*/     OPC_EmitConvertToTarget1,
/*  2382*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::SHLI),
                   MVT::i32, 2/*#Ops*/, 0, 2, 
               // Src: (shl:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm5_imm>>:$i) - Complexity = 7
               // Dst: (SHLI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2389*/    /*SwitchType*/ 26, MVT::i16,// ->2417
/*  2391*/     OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  2393*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 0, 2,  // Results = #3
/*  2400*/     OPC_EmitConvertToTarget1,
/*  2401*/     OPC_EmitNode1None, TARGET_VAL(CCV::SHLI),
                   MVT::i32, 2/*#Ops*/, 3, 4,  // Results = #5
/*  2408*/     OPC_EmitInteger32, 2, 
/*  2410*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                   MVT::i16, 2/*#Ops*/, 5, 6, 
               // Src: (shl:{ *:[i16] } GPR16:{ *:[i16] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm5_imm>>:$i) - Complexity = 7
               // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (SHLI:{ *:[i32] } (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }), (imm:{ *:[i32] }):$i), 1:{ *:[i32] })
/*  2417*/    0, // EndSwitchType
/*  2418*/   0, /*End of Scope*/
/*  2419*/  /*Scope*/ 50, /*->2470*/
/*  2420*/   OPC_CheckChild1TypeI32,
/*  2421*/   OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2432
/*  2424*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::SHL),
                  MVT::i32, 3/*#Ops*/, 0, 1, 0, 
              // Src: (shl:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (SHL:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2432*/   /*SwitchType*/ 35, MVT::i16,// ->2469
/*  2434*/    OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  2436*/    OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                  MVT::i32, 2/*#Ops*/, 0, 2,  // Results = #3
/*  2443*/    OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  2445*/    OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                  MVT::i32, 2/*#Ops*/, 0, 4,  // Results = #5
/*  2452*/    OPC_EmitNode1None, TARGET_VAL(CCV::SHL),
                  MVT::i32, 3/*#Ops*/, 3, 1, 5,  // Results = #6
/*  2460*/    OPC_EmitInteger32, 2, 
/*  2462*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                  MVT::i16, 2/*#Ops*/, 6, 7, 
              // Src: (shl:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (SHL:{ *:[i32] } (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }), GPR:{ *:[i32] }:$b, (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] })), 1:{ *:[i32] })
/*  2469*/   0, // EndSwitchType
/*  2470*/  0, /*End of Scope*/
/*  2471*/ /*SwitchOpcode*/ 120, TARGET_VAL(ISD::SRL),// ->2594
/*  2474*/  OPC_RecordChild0, // #0 = $a
/*  2475*/  OPC_RecordChild1, // #1 = $i
/*  2476*/  OPC_Scope, 64, /*->2542*/ // 2 children in Scope
/*  2478*/   OPC_MoveChild1,
/*  2479*/   OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2482*/   OPC_CheckTypeI32,
/*  2483*/   OPC_Scope, 12, /*->2497*/ // 2 children in Scope
/*  2485*/    OPC_CheckPredicate, 15, // Predicate_uimm4_imm
/*  2487*/    OPC_MoveParent,
/*  2488*/    OPC_CheckTypeI32,
/*  2489*/    OPC_EmitConvertToTarget1,
/*  2490*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_SHRI),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (srl:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm4_imm>>:$i) - Complexity = 7
              // Dst: (C_SHRI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2497*/   /*Scope*/ 43, /*->2541*/
/*  2498*/    OPC_CheckPredicate, 16, // Predicate_uimm5_imm
/*  2500*/    OPC_MoveParent,
/*  2501*/    OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2512
/*  2504*/     OPC_EmitConvertToTarget1,
/*  2505*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::SHRI),
                   MVT::i32, 2/*#Ops*/, 0, 2, 
               // Src: (srl:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm5_imm>>:$i) - Complexity = 7
               // Dst: (SHRI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2512*/    /*SwitchType*/ 26, MVT::i16,// ->2540
/*  2514*/     OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  2516*/     OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i32, 2/*#Ops*/, 0, 2,  // Results = #3
/*  2523*/     OPC_EmitConvertToTarget1,
/*  2524*/     OPC_EmitNode1None, TARGET_VAL(CCV::SHRI),
                   MVT::i32, 2/*#Ops*/, 3, 4,  // Results = #5
/*  2531*/     OPC_EmitInteger32, 0, 
/*  2533*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                   MVT::i16, 2/*#Ops*/, 5, 6, 
               // Src: (srl:{ *:[i16] } GPR16:{ *:[i16] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm5_imm>>:$i) - Complexity = 7
               // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (SHRI:{ *:[i32] } (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }), (imm:{ *:[i32] }):$i), 0:{ *:[i32] })
/*  2540*/    0, // EndSwitchType
/*  2541*/   0, /*End of Scope*/
/*  2542*/  /*Scope*/ 50, /*->2593*/
/*  2543*/   OPC_CheckChild1TypeI32,
/*  2544*/   OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2555
/*  2547*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::SHR),
                  MVT::i32, 3/*#Ops*/, 0, 1, 0, 
              // Src: (srl:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (SHR:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2555*/   /*SwitchType*/ 35, MVT::i16,// ->2592
/*  2557*/    OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  2559*/    OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                  MVT::i32, 2/*#Ops*/, 0, 2,  // Results = #3
/*  2566*/    OPC_EmitStringInteger32, CCV::GPRRegClassID,
/*  2568*/    OPC_EmitNode1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                  MVT::i32, 2/*#Ops*/, 0, 4,  // Results = #5
/*  2575*/    OPC_EmitNode1None, TARGET_VAL(CCV::SHR),
                  MVT::i32, 3/*#Ops*/, 3, 1, 5,  // Results = #6
/*  2583*/    OPC_EmitInteger32, 0, 
/*  2585*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                  MVT::i16, 2/*#Ops*/, 6, 7, 
              // Src: (srl:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (PSEUDO_TRUNC16:{ *:[i16] } (SHR:{ *:[i32] } (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }), GPR:{ *:[i32] }:$b, (COPY_TO_REGCLASS:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] })), 0:{ *:[i32] })
/*  2592*/   0, // EndSwitchType
/*  2593*/  0, /*End of Scope*/
/*  2594*/ /*SwitchOpcode*/ 117, TARGET_VAL(ISD::SRA),// ->2714
/*  2597*/  OPC_RecordChild0, // #0 = $a
/*  2598*/  OPC_RecordChild1, // #1 = $i
/*  2599*/  OPC_Scope, 63, /*->2664*/ // 2 children in Scope
/*  2601*/   OPC_MoveChild1,
/*  2602*/   OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2605*/   OPC_CheckTypeI32,
/*  2606*/   OPC_Scope, 12, /*->2620*/ // 2 children in Scope
/*  2608*/    OPC_CheckPredicate, 15, // Predicate_uimm4_imm
/*  2610*/    OPC_MoveParent,
/*  2611*/    OPC_CheckTypeI32,
/*  2612*/    OPC_EmitConvertToTarget1,
/*  2613*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_SRAI),
                  MVT::i32, 2/*#Ops*/, 0, 2, 
              // Src: (sra:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm4_imm>>:$i) - Complexity = 7
              // Dst: (C_SRAI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2620*/   /*Scope*/ 42, /*->2663*/
/*  2621*/    OPC_CheckPredicate, 16, // Predicate_uimm5_imm
/*  2623*/    OPC_MoveParent,
/*  2624*/    OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2635
/*  2627*/     OPC_EmitConvertToTarget1,
/*  2628*/     OPC_MorphNodeTo1None, TARGET_VAL(CCV::SRAI),
                   MVT::i32, 2/*#Ops*/, 0, 2, 
               // Src: (sra:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm5_imm>>:$i) - Complexity = 7
               // Dst: (SRAI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2635*/    /*SwitchType*/ 25, MVT::i16,// ->2662
/*  2637*/     OPC_EmitNode1None, TARGET_VAL(CCV::CVT_SEXT),
                   MVT::i32, 3/*#Ops*/, 0, 0, 0,  // Results = #2
/*  2645*/     OPC_EmitConvertToTarget1,
/*  2646*/     OPC_EmitNode1None, TARGET_VAL(CCV::SRAI),
                   MVT::i32, 2/*#Ops*/, 2, 3,  // Results = #4
/*  2653*/     OPC_EmitStringInteger32, CCV::GPR16RegClassID,
/*  2655*/     OPC_MorphNodeTo1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                   MVT::i16, 2/*#Ops*/, 4, 5, 
               // Src: (sra:{ *:[i16] } GPR16:{ *:[i16] }:$a, (imm:{ *:[i32] })<<P:Predicate_uimm5_imm>>:$i) - Complexity = 7
               // Dst: (COPY_TO_REGCLASS:{ *:[i16] } (SRAI:{ *:[i32] } (CVT_SEXT:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a), (imm:{ *:[i32] }):$i), GPR16:{ *:[i32] })
/*  2662*/    0, // EndSwitchType
/*  2663*/   0, /*End of Scope*/
/*  2664*/  /*Scope*/ 48, /*->2713*/
/*  2665*/   OPC_CheckChild1TypeI32,
/*  2666*/   OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2677
/*  2669*/    OPC_MorphNodeTo1None, TARGET_VAL(CCV::SRA),
                  MVT::i32, 3/*#Ops*/, 0, 1, 0, 
              // Src: (sra:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (SRA:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2677*/   /*SwitchType*/ 33, MVT::i16,// ->2712
/*  2679*/    OPC_EmitNode1None, TARGET_VAL(CCV::CVT_SEXT),
                  MVT::i32, 3/*#Ops*/, 0, 0, 0,  // Results = #2
/*  2687*/    OPC_EmitNode1None, TARGET_VAL(CCV::CVT_SEXT),
                  MVT::i32, 3/*#Ops*/, 0, 0, 0,  // Results = #3
/*  2695*/    OPC_EmitNode1None, TARGET_VAL(CCV::SRA),
                  MVT::i32, 3/*#Ops*/, 2, 1, 3,  // Results = #4
/*  2703*/    OPC_EmitStringInteger32, CCV::GPR16RegClassID,
/*  2705*/    OPC_MorphNodeTo1None, TARGET_VAL(TargetOpcode::COPY_TO_REGCLASS),
                  MVT::i16, 2/*#Ops*/, 4, 5, 
              // Src: (sra:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
              // Dst: (COPY_TO_REGCLASS:{ *:[i16] } (SRA:{ *:[i32] } (CVT_SEXT:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a), GPR:{ *:[i32] }:$b, (CVT_SEXT:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a)), GPR16:{ *:[i32] })
/*  2712*/   0, // EndSwitchType
/*  2713*/  0, /*End of Scope*/
/*  2714*/ /*SwitchOpcode*/ 31, TARGET_VAL(ISD::MUL),// ->2748
/*  2717*/  OPC_RecordChild0, // #0 = $a
/*  2718*/  OPC_RecordChild1, // #1 = $i
/*  2719*/  OPC_Scope, 16, /*->2737*/ // 2 children in Scope
/*  2721*/   OPC_MoveChild1,
/*  2722*/   OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2725*/   OPC_CheckPredicate, 12, // Predicate_simm13_imm
/*  2727*/   OPC_MoveParent,
/*  2728*/   OPC_CheckTypeI32,
/*  2729*/   OPC_EmitConvertToTarget1,
/*  2730*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MULI),
                 MVT::i32, 2/*#Ops*/, 0, 2, 
             // Src: (mul:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_imm>>:$i) - Complexity = 7
             // Dst: (MULI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2737*/  /*Scope*/ 9, /*->2747*/
/*  2738*/   OPC_CheckTypeI32,
/*  2739*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MUL_LO),
                 MVT::i32, 3/*#Ops*/, 0, 1, 1, 
             // Src: (mul:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
             // Dst: (MUL_LO:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$b)
/*  2747*/  0, /*End of Scope*/
/*  2748*/ /*SwitchOpcode*/ 52, TARGET_VAL(ISD::OR),// ->2803
/*  2751*/  OPC_RecordChild0, // #0 = $a
/*  2752*/  OPC_RecordChild1, // #1 = $i
/*  2753*/  OPC_Scope, 16, /*->2771*/ // 4 children in Scope
/*  2755*/   OPC_MoveChild1,
/*  2756*/   OPC_CheckOpcode, TARGET_VAL(ISD::Constant),
/*  2759*/   OPC_CheckPredicate, 12, // Predicate_simm13_imm
/*  2761*/   OPC_MoveParent,
/*  2762*/   OPC_CheckTypeI32,
/*  2763*/   OPC_EmitConvertToTarget1,
/*  2764*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::ORI),
                 MVT::i32, 2/*#Ops*/, 0, 2, 
             // Src: (or:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] })<<P:Predicate_simm13_imm>>:$i) - Complexity = 7
             // Dst: (ORI:{ *:[i32] } GPR:{ *:[i32] }:$a, (imm:{ *:[i32] }):$i)
/*  2771*/  /*Scope*/ 9, /*->2781*/
/*  2772*/   OPC_CheckTypeI32,
/*  2773*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::OR),
                 MVT::i32, 3/*#Ops*/, 0, 1, 0, 
             // Src: (or:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
             // Dst: (OR:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2781*/  /*Scope*/ 9, /*->2791*/
/*  2782*/   OPC_CheckType, MVT::i1,
/*  2784*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_POR),
                 MVT::i1, 2/*#Ops*/, 0, 1, 
             // Src: (or:{ *:[i1] } PR:{ *:[i1] }:$a, PR:{ *:[i1] }:$b) - Complexity = 3
             // Dst: (PSEUDO_POR:{ *:[i1] } PR:{ *:[i1] }:$a, PR:{ *:[i1] }:$b)
/*  2791*/  /*Scope*/ 10, /*->2802*/
/*  2792*/   OPC_CheckType, MVT::i16,
/*  2794*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::OR_W16),
                 MVT::i16, 3/*#Ops*/, 0, 1, 0, 
             // Src: (or:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
             // Dst: (OR_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  2802*/  0, /*End of Scope*/
/*  2803*/ /*SwitchOpcode*/ 15, TARGET_VAL(CCVISD::CALL),// ->2821
/*  2806*/  OPC_RecordNode, // #0 = 'ccv_call' chained node
/*  2807*/  OPC_CaptureGlueInput,
/*  2808*/  OPC_RecordChild1, // #1 = $f
/*  2809*/  OPC_MoveChild1,
/*  2810*/  OPC_CheckOpcode, TARGET_VAL(ISD::TargetGlobalAddress),
/*  2813*/  OPC_MoveParent,
/*  2814*/  OPC_EmitMergeInputChains1_0,
/*  2815*/  OPC_MorphNodeTo0, TARGET_VAL(CCV::PSEUDO_CALL), 0|OPFL_Chain|OPFL_GlueInput|OPFL_GlueOutput|OPFL_Variadic1,
                1/*#Ops*/, 1, 
            // Src: (ccv_call (tglobaladdr:{ *:[i32] }):$f) - Complexity = 6
            // Dst: (PSEUDO_CALL (tglobaladdr:{ *:[i32] }):$f)
/*  2821*/ /*SwitchOpcode*/ 16, TARGET_VAL(ISD::BITCAST),// ->2840
/*  2824*/  OPC_RecordChild0, // #0 = $a
/*  2825*/  OPC_SwitchType /*2 cases */, 5, MVT::i32,// ->2833
/*  2828*/   OPC_CheckChild0Type, MVT::f32,
/*  2830*/   OPC_CompleteMatch, 1, 0, 
              // Src: (bitconvert:{ *:[i32] } GPR:{ *:[f32] }:$a) - Complexity = 3
              // Dst: GPR:{ *:[i32] }:$a
/*  2833*/  /*SwitchType*/ 4, MVT::f32,// ->2839
/*  2835*/   OPC_CheckChild0TypeI32,
/*  2836*/   OPC_CompleteMatch, 1, 0, 
              // Src: (bitconvert:{ *:[f32] } GPR:{ *:[i32] }:$a) - Complexity = 3
              // Dst: GPR:{ *:[f32] }:$a
/*  2839*/  0, // EndSwitchType
/*  2840*/ /*SwitchOpcode*/ 13, TARGET_VAL(ISD::BR),// ->2856
/*  2843*/  OPC_RecordNode, // #0 = 'br' chained node
/*  2844*/  OPC_RecordChild1, // #1 = $t
/*  2845*/  OPC_MoveChild1,
/*  2846*/  OPC_CheckOpcode, TARGET_VAL(ISD::BasicBlock),
/*  2849*/  OPC_MoveParent,
/*  2850*/  OPC_EmitMergeInputChains1_0,
/*  2851*/  OPC_MorphNodeTo0Chain, TARGET_VAL(CCV::C_BRA),
                1/*#Ops*/, 1, 
            // Src: (br (bb:{ *:[Other] }):$t) - Complexity = 3
            // Dst: (C_BRA (bb:{ *:[Other] }):$t)
/*  2856*/ /*SwitchOpcode*/ 24, TARGET_VAL(ISD::SMIN),// ->2883
/*  2859*/  OPC_RecordChild0, // #0 = $a
/*  2860*/  OPC_RecordChild1, // #1 = $b
/*  2861*/  OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2872
/*  2864*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MIN_S),
                 MVT::i32, 3/*#Ops*/, 0, 1, 0, 
             // Src: (smin:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
             // Dst: (MIN_S:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2872*/  /*SwitchType*/ 8, MVT::i16,// ->2882
/*  2874*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MIN_S_W16),
                 MVT::i16, 3/*#Ops*/, 0, 1, 0, 
             // Src: (smin:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
             // Dst: (MIN_S_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  2882*/  0, // EndSwitchType
/*  2883*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::UMIN),// ->2897
/*  2886*/  OPC_RecordChild0, // #0 = $a
/*  2887*/  OPC_RecordChild1, // #1 = $b
/*  2888*/  OPC_CheckTypeI32,
/*  2889*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::MIN_U),
                MVT::i32, 3/*#Ops*/, 0, 1, 0, 
            // Src: (umin:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
            // Dst: (MIN_U:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2897*/ /*SwitchOpcode*/ 24, TARGET_VAL(ISD::SMAX),// ->2924
/*  2900*/  OPC_RecordChild0, // #0 = $a
/*  2901*/  OPC_RecordChild1, // #1 = $b
/*  2902*/  OPC_SwitchType /*2 cases */, 8, MVT::i32,// ->2913
/*  2905*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MAX_S),
                 MVT::i32, 3/*#Ops*/, 0, 1, 0, 
             // Src: (smax:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
             // Dst: (MAX_S:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2913*/  /*SwitchType*/ 8, MVT::i16,// ->2923
/*  2915*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MAX_S_W16),
                 MVT::i16, 3/*#Ops*/, 0, 1, 0, 
             // Src: (smax:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b) - Complexity = 3
             // Dst: (MAX_S_W16:{ *:[i16] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$b, GPR16:{ *:[i16] }:$a)
/*  2923*/  0, // EndSwitchType
/*  2924*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::UMAX),// ->2938
/*  2927*/  OPC_RecordChild0, // #0 = $a
/*  2928*/  OPC_RecordChild1, // #1 = $b
/*  2929*/  OPC_CheckTypeI32,
/*  2930*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::MAX_U),
                MVT::i32, 3/*#Ops*/, 0, 1, 0, 
            // Src: (umax:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
            // Dst: (MAX_U:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2938*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::MULHS),// ->2952
/*  2941*/  OPC_RecordChild0, // #0 = $a
/*  2942*/  OPC_RecordChild1, // #1 = $b
/*  2943*/  OPC_CheckTypeI32,
/*  2944*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::MUL_HI_S),
                MVT::i32, 3/*#Ops*/, 0, 1, 0, 
            // Src: (mulhs:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
            // Dst: (MUL_HI_S:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2952*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::MULHU),// ->2966
/*  2955*/  OPC_RecordChild0, // #0 = $a
/*  2956*/  OPC_RecordChild1, // #1 = $b
/*  2957*/  OPC_CheckTypeI32,
/*  2958*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::MUL_HI_U),
                MVT::i32, 3/*#Ops*/, 0, 1, 0, 
            // Src: (mulhu:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b) - Complexity = 3
            // Dst: (MUL_HI_U:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$b, GPR:{ *:[i32] }:$a)
/*  2966*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::CTPOP),// ->2980
/*  2969*/  OPC_RecordChild0, // #0 = $a
/*  2970*/  OPC_CheckChild0TypeI32,
/*  2971*/  OPC_CheckTypeI32,
/*  2972*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::POPC),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (ctpop:{ *:[i32] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (POPC:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  2980*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::CTLZ),// ->2994
/*  2983*/  OPC_RecordChild0, // #0 = $a
/*  2984*/  OPC_CheckChild0TypeI32,
/*  2985*/  OPC_CheckTypeI32,
/*  2986*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::CLZ),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (ctlz:{ *:[i32] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (CLZ:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  2994*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::BITREVERSE),// ->3007
/*  2997*/  OPC_RecordChild0, // #0 = $a
/*  2998*/  OPC_CheckTypeI32,
/*  2999*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::BREV),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (bitreverse:{ *:[i32] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (BREV:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  3007*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::ABS),// ->3020
/*  3010*/  OPC_RecordChild0, // #0 = $a
/*  3011*/  OPC_CheckTypeI32,
/*  3012*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::ABS),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (abs:{ *:[i32] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (ABS:{ *:[i32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  3020*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::FP_TO_SINT),// ->3033
/*  3023*/  OPC_RecordChild0, // #0 = $a
/*  3024*/  OPC_CheckTypeI32,
/*  3025*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::CVT_S32_F32),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (fp_to_sint:{ *:[i32] } GPR:{ *:[f32] }:$a) - Complexity = 3
            // Dst: (CVT_S32_F32:{ *:[i32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3033*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::FP_TO_UINT),// ->3046
/*  3036*/  OPC_RecordChild0, // #0 = $a
/*  3037*/  OPC_CheckTypeI32,
/*  3038*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::CVT_U32_F32),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (fp_to_uint:{ *:[i32] } GPR:{ *:[f32] }:$a) - Complexity = 3
            // Dst: (CVT_U32_F32:{ *:[i32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3046*/ /*SwitchOpcode*/ 12, TARGET_VAL(ISD::TRUNCATE),// ->3061
/*  3049*/  OPC_RecordChild0, // #0 = $a
/*  3050*/  OPC_CheckType, MVT::i16,
/*  3052*/  OPC_EmitInteger32, 2, 
/*  3054*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::PSEUDO_TRUNC16),
                MVT::i16, 2/*#Ops*/, 0, 1, 
            // Src: (trunc:{ *:[i16] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (PSEUDO_TRUNC16:{ *:[i16] } GPR:{ *:[i32] }:$a, 1:{ *:[i32] })
/*  3061*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::ZERO_EXTEND),// ->3074
/*  3064*/  OPC_RecordChild0, // #0 = $a
/*  3065*/  OPC_CheckChild0Type, MVT::i16,
/*  3067*/  OPC_CheckTypeI32,
/*  3068*/  OPC_MorphNodeTo1None, TARGET_VAL(TargetOpcode::COPY),
                MVT::i32, 1/*#Ops*/, 0, 
            // Src: (zext:{ *:[i32] } GPR16:{ *:[i16] }:$a) - Complexity = 3
            // Dst: (COPY:{ *:[i32] } GPR16:{ *:[i16] }:$a)
/*  3074*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::ANY_EXTEND),// ->3087
/*  3077*/  OPC_RecordChild0, // #0 = $a
/*  3078*/  OPC_CheckChild0Type, MVT::i16,
/*  3080*/  OPC_CheckTypeI32,
/*  3081*/  OPC_MorphNodeTo1None, TARGET_VAL(TargetOpcode::COPY),
                MVT::i32, 1/*#Ops*/, 0, 
            // Src: (anyext:{ *:[i32] } GPR16:{ *:[i16] }:$a) - Complexity = 3
            // Dst: (COPY:{ *:[i32] } GPR16:{ *:[i16] }:$a)
/*  3087*/ /*SwitchOpcode*/ 12, TARGET_VAL(ISD::SIGN_EXTEND),// ->3102
/*  3090*/  OPC_RecordChild0, // #0 = $a
/*  3091*/  OPC_CheckChild0Type, MVT::i16,
/*  3093*/  OPC_CheckTypeI32,
/*  3094*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::CVT_SEXT),
                MVT::i32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (sext:{ *:[i32] } GPR16:{ *:[i16] }:$a) - Complexity = 3
            // Dst: (CVT_SEXT:{ *:[i32] } GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a, GPR16:{ *:[i16] }:$a)
/*  3102*/ /*SwitchOpcode*/ 23, TARGET_VAL(ISD::SIGN_EXTEND_INREG),// ->3128
/*  3105*/  OPC_RecordChild0, // #0 = $a
/*  3106*/  OPC_MoveChild1,
/*  3107*/  OPC_CheckValueType, MVT::i16,
/*  3109*/  OPC_MoveParent,
/*  3110*/  OPC_EmitInteger32, 32, 
/*  3112*/  OPC_EmitNode1None, TARGET_VAL(CCV::SHLI),
                MVT::i32, 2/*#Ops*/, 0, 1,  // Results = #2
/*  3119*/  OPC_EmitInteger32, 32, 
/*  3121*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::SRAI),
                MVT::i32, 2/*#Ops*/, 2, 3, 
            // Src: (sext_inreg:{ *:[i32] } GPR:{ *:[i32] }:$a, i16:{ *:[Other] }) - Complexity = 3
            // Dst: (SRAI:{ *:[i32] } (SHLI:{ *:[i32] } GPR:{ *:[i32] }:$a, 16:{ *:[i32] }), 16:{ *:[i32] })
/*  3128*/ /*SwitchOpcode*/ 25, TARGET_VAL(ISD::ConstantFP),// ->3156
/*  3131*/  OPC_RecordNode, // #0 = $i
/*  3132*/  OPC_Scope, 11, /*->3145*/ // 2 children in Scope
/*  3134*/   OPC_CheckPredicate, 21, // Predicate_fpimm_small
/*  3136*/   OPC_EmitNodeXForm, 4, 0, // fpimm_bits
/*  3139*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MOVI),
                 MVT::f32, 1/*#Ops*/, 1, 
             // Src: (fpimm:{ *:[f32] })<<P:Predicate_fpimm_small>>:$i - Complexity = 14
             // Dst: (MOVI:{ *:[f32] } (fpimm_bits:{ *:[i32] } ?:{ *:[f32] }:$i))
/*  3145*/  /*Scope*/ 9, /*->3155*/
/*  3146*/   OPC_EmitNodeXForm, 4, 0, // fpimm_bits
/*  3149*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::MOVI48),
                 MVT::f32, 1/*#Ops*/, 1, 
             // Src: (fpimm:{ *:[f32] }):$i - Complexity = 3
             // Dst: (MOVI48:{ *:[f32] } (fpimm_bits:{ *:[i32] } ?:{ *:[f32] }:$i))
/*  3155*/  0, /*End of Scope*/
/*  3156*/ /*SwitchOpcode*/ 67, TARGET_VAL(ISD::INTRINSIC_WO_CHAIN),// ->3226
/*  3159*/  OPC_Scope, 12, /*->3173*/ // 5 children in Scope
/*  3161*/   OPC_CheckChild0Integer, 42|128,125/*16042*/, 
/*  3164*/   OPC_RecordChild1, // #0 = $a
/*  3165*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::RCP_F32),
                 MVT::f32, 3/*#Ops*/, 0, 0, 0, 
             // Src: (intrinsic_wo_chain:{ *:[f32] } 8021:{ *:[iPTR] }, GPR:{ *:[f32] }:$a) - Complexity = 8
             // Dst: (RCP_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3173*/  /*Scope*/ 12, /*->3186*/
/*  3174*/   OPC_CheckChild0Integer, 106|128,127/*16362*/, 
/*  3177*/   OPC_RecordChild1, // #0 = $a
/*  3178*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::SQRT_F32),
                 MVT::f32, 3/*#Ops*/, 0, 0, 0, 
             // Src: (intrinsic_wo_chain:{ *:[f32] } 8181:{ *:[iPTR] }, GPR:{ *:[f32] }:$a) - Complexity = 8
             // Dst: (SQRT_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3186*/  /*Scope*/ 12, /*->3199*/
/*  3187*/   OPC_CheckChild0Integer, 12|128,127/*16268*/, 
/*  3190*/   OPC_RecordChild1, // #0 = $a
/*  3191*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::RSQRT_F32),
                 MVT::f32, 3/*#Ops*/, 0, 0, 0, 
             // Src: (intrinsic_wo_chain:{ *:[f32] } 8134:{ *:[iPTR] }, GPR:{ *:[f32] }:$a) - Complexity = 8
             // Dst: (RSQRT_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3199*/  /*Scope*/ 12, /*->3212*/
/*  3200*/   OPC_CheckChild0Integer, 102|128,127/*16358*/, 
/*  3203*/   OPC_RecordChild1, // #0 = $a
/*  3204*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::SIN_F32),
                 MVT::f32, 3/*#Ops*/, 0, 0, 0, 
             // Src: (intrinsic_wo_chain:{ *:[f32] } 8179:{ *:[iPTR] }, GPR:{ *:[f32] }:$a) - Complexity = 8
             // Dst: (SIN_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3212*/  /*Scope*/ 12, /*->3225*/
/*  3213*/   OPC_CheckChild0Integer, 96|128,118/*15200*/, 
/*  3216*/   OPC_RecordChild1, // #0 = $a
/*  3217*/   OPC_MorphNodeTo1None, TARGET_VAL(CCV::COS_F32),
                 MVT::f32, 3/*#Ops*/, 0, 0, 0, 
             // Src: (intrinsic_wo_chain:{ *:[f32] } 7600:{ *:[iPTR] }, GPR:{ *:[f32] }:$a) - Complexity = 8
             // Dst: (COS_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3225*/  0, /*End of Scope*/
/*  3226*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FADD),// ->3238
/*  3229*/  OPC_RecordChild0, // #0 = $a
/*  3230*/  OPC_RecordChild1, // #1 = $b
/*  3231*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_FADD),
                MVT::f32, 2/*#Ops*/, 0, 1, 
            // Src: (fadd:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b) - Complexity = 3
            // Dst: (C_FADD:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b)
/*  3238*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FMUL),// ->3250
/*  3241*/  OPC_RecordChild0, // #0 = $a
/*  3242*/  OPC_RecordChild1, // #1 = $b
/*  3243*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_FMUL),
                MVT::f32, 2/*#Ops*/, 0, 1, 
            // Src: (fmul:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b) - Complexity = 3
            // Dst: (C_FMUL:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b)
/*  3250*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::FSUB),// ->3263
/*  3253*/  OPC_RecordChild0, // #0 = $a
/*  3254*/  OPC_RecordChild1, // #1 = $b
/*  3255*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::FSUB),
                MVT::f32, 3/*#Ops*/, 0, 1, 0, 
            // Src: (fsub:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b) - Complexity = 3
            // Dst: (FSUB:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b, GPR:{ *:[f32] }:$a)
/*  3263*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FMINNUM),// ->3275
/*  3266*/  OPC_RecordChild0, // #0 = $a
/*  3267*/  OPC_RecordChild1, // #1 = $b
/*  3268*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_FMIN),
                MVT::f32, 2/*#Ops*/, 0, 1, 
            // Src: (fminnum:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b) - Complexity = 3
            // Dst: (C_FMIN:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b)
/*  3275*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FMAXNUM),// ->3287
/*  3278*/  OPC_RecordChild0, // #0 = $a
/*  3279*/  OPC_RecordChild1, // #1 = $b
/*  3280*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::C_FMAX),
                MVT::f32, 2/*#Ops*/, 0, 1, 
            // Src: (fmaxnum:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b) - Complexity = 3
            // Dst: (C_FMAX:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b)
/*  3287*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FNEG),// ->3299
/*  3290*/  OPC_RecordChild0, // #0 = $a
/*  3291*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::FNEG_F0),
                MVT::f32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (fneg:{ *:[f32] } GPR:{ *:[f32] }:$a) - Complexity = 3
            // Dst: (FNEG_F0:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3299*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FABS),// ->3311
/*  3302*/  OPC_RecordChild0, // #0 = $a
/*  3303*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::FABS_F0),
                MVT::f32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (fabs:{ *:[f32] } GPR:{ *:[f32] }:$a) - Complexity = 3
            // Dst: (FABS_F0:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3311*/ /*SwitchOpcode*/ 11, TARGET_VAL(ISD::FMA),// ->3325
/*  3314*/  OPC_RecordChild0, // #0 = $a
/*  3315*/  OPC_RecordChild1, // #1 = $b
/*  3316*/  OPC_RecordChild2, // #2 = $c
/*  3317*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::FFMA_F0),
                MVT::f32, 3/*#Ops*/, 0, 1, 2, 
            // Src: (fma:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b, GPR:{ *:[f32] }:$c) - Complexity = 3
            // Dst: (FFMA_F0:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$b, GPR:{ *:[f32] }:$c)
/*  3325*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::SINT_TO_FP),// ->3338
/*  3328*/  OPC_RecordChild0, // #0 = $a
/*  3329*/  OPC_CheckChild0TypeI32,
/*  3330*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::CVT_F32_S32),
                MVT::f32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (sint_to_fp:{ *:[f32] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (CVT_F32_S32:{ *:[f32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  3338*/ /*SwitchOpcode*/ 10, TARGET_VAL(ISD::UINT_TO_FP),// ->3351
/*  3341*/  OPC_RecordChild0, // #0 = $a
/*  3342*/  OPC_CheckChild0TypeI32,
/*  3343*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::CVT_F32_U32),
                MVT::f32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (uint_to_fp:{ *:[f32] } GPR:{ *:[i32] }:$a) - Complexity = 3
            // Dst: (CVT_F32_U32:{ *:[f32] } GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a, GPR:{ *:[i32] }:$a)
/*  3351*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FEXP2),// ->3363
/*  3354*/  OPC_RecordChild0, // #0 = $a
/*  3355*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::EX2_F32),
                MVT::f32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (fexp2:{ *:[f32] } GPR:{ *:[f32] }:$a) - Complexity = 3
            // Dst: (EX2_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3363*/ /*SwitchOpcode*/ 9, TARGET_VAL(ISD::FLOG2),// ->3375
/*  3366*/  OPC_RecordChild0, // #0 = $a
/*  3367*/  OPC_MorphNodeTo1None, TARGET_VAL(CCV::LG2_F32),
                MVT::f32, 3/*#Ops*/, 0, 0, 0, 
            // Src: (flog2:{ *:[f32] } GPR:{ *:[f32] }:$a) - Complexity = 3
            // Dst: (LG2_F32:{ *:[f32] } GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a, GPR:{ *:[f32] }:$a)
/*  3375*/ 0, // EndSwitchOpcode
    0
  }; // Total Array size is 3377 bytes

  // Opcode Histogram:
  // #OPC_Scope                                = 52
  // #OPC_RecordNode                           = 11
  // #OPC_RecordChild                          = 124
  // #OPC_RecordMemRef                         = 2
  // #OPC_CaptureGlueInput                     = 2
  // #OPC_MoveChild                            = 43
  // #OPC_MoveSibling                          = 2
  // #OPC_MoveParent                           = 62
  // #OPC_CheckSame                            = 0
  // #OPC_CheckChildSame                       = 0
  // #OPC_CheckPatternPredicate                = 0
  // #OPC_CheckPredicate                       = 215
  // #OPC_CheckOpcode                          = 44
  // #OPC_SwitchOpcode                         = 1
  // #OPC_CheckType                            = 85
  // #OPC_SwitchType                           = 15
  // #OPC_CheckChildType                       = 31
  // #OPC_CheckInteger                         = 2
  // #OPC_CheckChildInteger                    = 17
  // #OPC_CheckCondCode                        = 0
  // #OPC_CheckChild2CondCode                  = 0
  // #OPC_CheckValueType                       = 1
  // #OPC_CheckComplexPat                      = 0
  // #OPC_CheckAndImm                          = 0
  // #OPC_CheckOrImm                           = 0
  // #OPC_CheckImmAllOnesV                     = 0
  // #OPC_CheckImmAllZerosV                    = 0
  // #OPC_CheckFoldableChainNode               = 0
  // #OPC_EmitInteger                          = 117
  // #OPC_EmitStringInteger                    = 18
  // #OPC_EmitRegister                         = 0
  // #OPC_EmitConvertToTarget                  = 32
  // #OPC_EmitMergeInputChains                 = 69
  // #OPC_EmitCopyToReg                        = 0
  // #OPC_EmitNode                             = 55
  // #OPC_EmitNodeXForm                        = 6
  // #OPC_CompleteMatch                        = 2
  // #OPC_MorphNodeTo                          = 156

  #undef TARGET_VAL
  SelectCodeCommon(N, MatcherTable,sizeof(MatcherTable));
}
#endif // GET_DAGISEL_BODY

#ifdef GET_DAGISEL_DECL
bool CheckNodePredicate(SDNode *Node, unsigned PredNo) const override;
#endif
#if defined(GET_DAGISEL_BODY) || DAGISEL_INLINE
bool DAGISEL_CLASS_COLONCOLON CheckNodePredicate(SDNode *Node, unsigned PredNo) const
#if DAGISEL_INLINE
  override
#endif
{
  switch (PredNo) {
  default: llvm_unreachable("Invalid predicate in table?");
  case 0: {
    // Predicate_anonymous_7402
    // Predicate_anonymous_7403
    // Predicate_anonymous_7409
    // Predicate_ld_shared
    // Predicate_ld_shared_s8
    // Predicate_ld_shared_u8
    // Predicate_ld_shared_z8
    SDNode *N = Node;
    (void)N;

  return cast<LoadSDNode>(N)->getAddressSpace() == 3;

  }
  case 1: {
    // Predicate_anonymous_7412
    // Predicate_st_shared
    // Predicate_st_shared_8
    SDNode *N = Node;
    (void)N;

  return cast<StoreSDNode>(N)->getAddressSpace() == 3;

  }
  case 2: {
    // Predicate_unindexedstore
    SDNode *N = Node;
    (void)N;
if (cast<StoreSDNode>(N)->getAddressingMode() != ISD::UNINDEXED) return false;
return true;

  }
  case 3: {
    // Predicate_load
    SDNode *N = Node;
    (void)N;
if (cast<LoadSDNode>(N)->getExtensionType() != ISD::NON_EXTLOAD) return false;
return true;

  }
  case 4: {
    // Predicate_store
    SDNode *N = Node;
    (void)N;
 if (cast<StoreSDNode>(N)->isTruncatingStore()) return false;
return true;

  }
  case 5: {
    // Predicate_extloadi8
    // Predicate_sextloadi8
    // Predicate_zextloadi8
    SDNode *N = Node;
    (void)N;
if (cast<MemSDNode>(N)->getMemoryVT() != MVT::i8) return false;
return true;

  }
  case 6: {
    // Predicate_unindexedload
    SDNode *N = Node;
    (void)N;
if (cast<LoadSDNode>(N)->getAddressingMode() != ISD::UNINDEXED) return false;
return true;

  }
  case 7: {
    // Predicate_truncstore
    SDNode *N = Node;
    (void)N;
 if (!cast<StoreSDNode>(N)->isTruncatingStore()) return false;
return true;

  }
  case 8: {
    // Predicate_truncstorei8
    SDNode *N = Node;
    (void)N;
if (cast<MemSDNode>(N)->getMemoryVT() != MVT::i8) return false;
 if (!cast<StoreSDNode>(N)->isTruncatingStore()) return false;
return true;

  }
  case 9: {
    // Predicate_extload
    SDNode *N = Node;
    (void)N;
if (cast<LoadSDNode>(N)->getExtensionType() != ISD::EXTLOAD) return false;
return true;

  }
  case 10: {
    // Predicate_zextload
    SDNode *N = Node;
    (void)N;
if (cast<LoadSDNode>(N)->getExtensionType() != ISD::ZEXTLOAD) return false;
return true;

  }
  case 11: {
    // Predicate_sextload
    SDNode *N = Node;
    (void)N;
if (cast<LoadSDNode>(N)->getExtensionType() != ISD::SEXTLOAD) return false;
return true;

  }
  case 12: {
    // Predicate_simm13_imm
    // Predicate_simm13_imm16
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();
 return isInt<13>(Imm); 
  }
  case 13: {
    // Predicate_extloadi16
    // Predicate_sextloadi16
    // Predicate_zextloadi16
    SDNode *N = Node;
    (void)N;
if (cast<MemSDNode>(N)->getMemoryVT() != MVT::i16) return false;
return true;

  }
  case 14: {
    // Predicate_shared_const_addr
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();

  return ccvOptOn(CCVSharedZeroBase) && isInt<13>(Imm);

  }
  case 15: {
    // Predicate_uimm4_imm
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();
 return Imm >= 0 && Imm < 16; 
  }
  case 16: {
    // Predicate_uimm5_imm
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();
 return Imm >= 0 && Imm < 32; 
  }
  case 17: {
    // Predicate_truncstorei16
    SDNode *N = Node;
    (void)N;
if (cast<MemSDNode>(N)->getMemoryVT() != MVT::i16) return false;
 if (!cast<StoreSDNode>(N)->isTruncatingStore()) return false;
return true;

  }
  case 18: {
    // Predicate_uimm29_imm
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();
 return Imm >= 0 && isUInt<29>(Imm); 
  }
  case 19: {
    // Predicate_uimm17_imm
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();
 return Imm >= 0 && Imm < (1 << 17); 
  }
  case 20: {
    // Predicate_simm13_not_imm
    int64_t Imm = cast<ConstantSDNode>(Node)->getSExtValue();

  return !isInt<13>(Imm) && isInt<13>(~Imm);

  }
  case 21: {
    // Predicate_fpimm_small
    auto *N = cast<ConstantFPSDNode>(Node);
    (void)N;

  return N->getValueAPF().bitcastToAPInt().getZExtValue() < (1u << 17);

  }
  }
}
#endif // GET_DAGISEL_BODY

#ifdef GET_DAGISEL_DECL
SDValue RunSDNodeXForm(SDValue V, unsigned XFormNo) override;
#endif
#if defined(GET_DAGISEL_BODY) || DAGISEL_INLINE
SDValue DAGISEL_CLASS_COLONCOLON RunSDNodeXForm(SDValue V, unsigned XFormNo)
#if DAGISEL_INLINE
  override
#endif
{
  switch (XFormNo) {
  default: llvm_unreachable("Invalid xform # in table?");
  case 0: {  // as_i32imm
    ConstantSDNode *N = cast<ConstantSDNode>(V.getNode());

  return CurDAG->getTargetConstant(N->getSExtValue(), SDLoc(N), MVT::i32);

  }
  case 1: {  // imm_bits32
    ConstantSDNode *N = cast<ConstantSDNode>(V.getNode());

  // i64, not i32: a 32-bit target constant is carried to the MachineOperand
  // sign-extended, which is the whole problem. The field is 33 bits and the
  // value is a 32-bit pattern, so it must arrive zero-extended.
  return CurDAG->getTargetConstant(N->getZExtValue() & 0xFFFFFFFFull, SDLoc(N),
                                   MVT::i64);

  }
  case 2: {  // imm16_bits
    ConstantSDNode *N = cast<ConstantSDNode>(V.getNode());

  return CurDAG->getTargetConstant(N->getZExtValue() & 0xFFFF, SDLoc(N), MVT::i32);

  }
  case 3: {  // imm_not
    ConstantSDNode *N = cast<ConstantSDNode>(V.getNode());

  return CurDAG->getTargetConstant(~N->getSExtValue(), SDLoc(N), MVT::i32);

  }
  case 4: {  // fpimm_bits
    ConstantFPSDNode *N = cast<ConstantFPSDNode>(V.getNode());

  // i64 for the same reason imm_bits32 gives, and it was missing here: a 32-bit
  // target constant reaches the MachineOperand SIGN-extended, so any float whose
  // sign bit is set arrived as a negative 64-bit value and failed MOVI48's
  // unsigned 33-bit field check -- which is a hard compiler error, not a
  // miscompile. **Every negative float constant was unencodable**, and nothing
  // noticed because not one kernel in the tree had ever written one. F-144.
  return CurDAG->getTargetConstant(
      N->getValueAPF().bitcastToAPInt().getZExtValue(), SDLoc(N), MVT::i64);

  }
  }
}
#endif // GET_DAGISEL_BODY


#ifdef DAGISEL_INLINE
#undef DAGISEL_INLINE
#endif
#ifdef DAGISEL_CLASS_COLONCOLON
#undef DAGISEL_CLASS_COLONCOLON
#endif
#ifdef GET_DAGISEL_DECL
#undef GET_DAGISEL_DECL
#endif
#ifdef GET_DAGISEL_BODY
#undef GET_DAGISEL_BODY
#endif
