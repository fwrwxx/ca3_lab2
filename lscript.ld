ENTRY(__hard_reset__)

MEMORY
{
    ROM (rx) : ORIGIN = 0x00000000, LENGTH = 256K
    RAM (rwx) : ORIGIN = 0x20000000, LENGTH = 64K
}

SECTIONS
{
    .text : {
        *(.text)
        *(.text.*)
    } > ROM

    .data : {
        *(.data)
        *(.data.*)
    } > RAM AT> ROM

    .bss : {
        *(.bss)
        *(.bss.*)
    } > RAM

    . = ALIGN(8);
    __stack_start = ORIGIN(RAM) + LENGTH(RAM);
}
