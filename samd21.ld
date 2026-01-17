ENTRY(Reset_Handler)
/* Adjust if your bootloader is 16 KB */
FLASH_START = 0x00002000;
FLASH_SIZE  = 256K - 8K;
MEMORY
{
  FLASH (rx) : ORIGIN = FLASH_START, LENGTH = FLASH_SIZE
  RAM   (rwx): ORIGIN = 0x20000000, LENGTH = 32K
}
/* Stack at top of RAM */
_estack = ORIGIN(RAM) + LENGTH(RAM);
SECTIONS
{
  .text :
  {
    KEEP(*(.vectors))
    *(.text*)
    *(.rodata*)
  } > FLASH
  .data : AT (ADDR(.text) + SIZEOF(.text))
  {
    _sdata = .;
    *(.data*)
    _edata = .;
  } > RAM
  _sidata = LOADADDR(.data);
  .bss :
  {
    _sbss = .;
    *(.bss*)
    *(COMMON)
    _ebss = .;
  } > RAM
    /* ARM exception index table symbols */
  .ARM.exidx : {
      __exidx_start = .;
      *(.ARM.exidx* .gnu.linkonce.armexidx.*)
      __exidx_end = .;
  } > FLASH
  /DISCARD/ :
  {
    *(.ARM.exidx*)
    *(.ARM.extab*)
    *(.eh_frame*)
  }
}
