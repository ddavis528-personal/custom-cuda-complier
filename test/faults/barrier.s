# F-BARRIER (O-59): an ID at or above the CTA's allocated count names nothing.
# Run with -barriers 15, so ID 15 (a legal ID, 0-15) is past the allocation;
# IDs 16-63 are F-ILLEGAL at decode instead (FA-28 (2)). A dispatch fault:
# whole instruction, issue mask.
        C_BAR_ARRIVE 15
        C_EXIT       0
