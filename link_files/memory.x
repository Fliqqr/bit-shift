/* Fully featured memory.x file */
MEMORY
{
  RAM : ORIGIN = 0x10000000, LENGTH = 128K
}

REGION_ALIAS("REGION_TEXT", RAM);
REGION_ALIAS("REGION_RODATA", RAM);
REGION_ALIAS("REGION_DATA", RAM);
REGION_ALIAS("REGION_BSS", RAM);
REGION_ALIAS("REGION_HEAP", RAM);
REGION_ALIAS("REGION_STACK", RAM);

_stext = ORIGIN(REGION_TEXT) + 0x000000;        /* Skip first 4M of text region */
_heap_size = 1K;                                /* Set heap size to 1KB */
_max_hart_id = 1;                               /* Two harts present */
_hart_stack_size = 1K;                          /* Set stack size per hart to 1KB */