/* Fully featured memory.x file */
MEMORY
{
  RAM : ORIGIN = 0x10000000, LENGTH = 1M
}

REGION_ALIAS("REGION_TEXT", RAM);
REGION_ALIAS("REGION_RODATA", RAM);
REGION_ALIAS("REGION_DATA", RAM);
REGION_ALIAS("REGION_BSS", RAM);
REGION_ALIAS("REGION_HEAP", RAM);
REGION_ALIAS("REGION_STACK", RAM);

_stext = ORIGIN(REGION_TEXT) + 0x000000;        
_heap_size = 8K;                                /* Set heap size to 8KB */
_max_hart_id = 1;                               
_hart_stack_size = 8K;                          /* Set stack size per hart to 8KB */
