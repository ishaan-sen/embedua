#include <stdint.h>

extern void _set_led(int8_t state) __attribute__((used));
extern int main(void) __attribute__((used));
extern void _idle_cycle(int64_t t) __attribute__((used));
extern void delay_seconds(double s) __attribute__((used));
extern unsigned long _estack;

void Reset_Handler(void);

__attribute__((section(".vectors"))) void (*const vectors[])(void) = {
    (void (*)(void))(&_estack), // Initial stack pointer
    Reset_Handler               // Reset handler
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

  // while (1) {
    main();
    // _set_led(2);
    // delay_seconds(1.0f);
    // _set_led(3);
    // delay_seconds(1.0f);
  // }
}
