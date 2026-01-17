///*
#include <stdint.h>

extern uint8_t increment(uint8_t n);

#define PORT_BASE 0x41004400UL
#define PORT_DIRSET (*(volatile uint32_t *)(PORT_BASE + 0x08))
#define PORT_OUTSET (*(volatile uint32_t *)(PORT_BASE + 0x18))
#define PORT_OUTCLR (*(volatile uint32_t *)(PORT_BASE + 0x14))

#define LED_PIN 17

void delay(volatile uint32_t count) {
  while (count--) {
    __asm__("nop");
  }
}

int main(void) {
  // Set PA17 as output
  PORT_DIRSET = (1 << LED_PIN);
  uint8_t i = 0;

  while (1) {
    i = increment(i);

    PORT_OUTSET = (1 << LED_PIN); // LED ON
    delay(50000 * i);

    PORT_OUTCLR = (1 << LED_PIN); // LED OFF
    delay(100000);
  }
}
//*/
