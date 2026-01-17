extern int main(void) __attribute__((used));
extern unsigned long _estack;

void Reset_Handler(void);

__attribute__((section(".vectors")))
void (* const vectors[])(void) = {
    (void (*)(void))(&_estack),  // Initial stack pointer
    Reset_Handler                // Reset handler
};

extern unsigned long _sdata, _edata, _sidata;
extern unsigned long _sbss, _ebss;

void Reset_Handler(void) {
    // Copy .data from flash to RAM
    unsigned long *src = &_sidata;
    unsigned long *dst = &_sdata;
    while (dst < &_edata)
        *dst++ = *src++;

    // Zero .bss
    for (dst = &_sbss; dst < &_ebss; dst++)
        *dst = 0;

    main();

    while (1);
}

