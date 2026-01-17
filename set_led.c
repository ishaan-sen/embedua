#include <stddef.h>
#include <stdint.h>

// #ifdef __APPLE__
// #include <inttypes.h>
// #include <stdio.h>
// #endif

// #ifndef __APPLE__
#define PORT_BASE 0x41004400UL
#define PORT_DIRSET (*(volatile uint32_t *)(PORT_BASE + 0x08))
#define PORT_OUTSET (*(volatile uint32_t *)(PORT_BASE + 0x18))
#define PORT_OUTCLR (*(volatile uint32_t *)(PORT_BASE + 0x14))
#define LED_PIN 17
// #endif

typedef struct {
  int rank;
  void *descriptor;
} FfiUnrankedMemRef;

typedef struct {
  int8_t *allocated;
  int8_t *aligned;
  size_t offset;
} Rank0MemRef;

// #ifndef __APPLE__
void delay(volatile uint32_t count) {
  while (count--) {
    __asm__("nop");
  }
}
// #endif

int8_t get_int_from_unranked_memref(FfiUnrankedMemRef input) {
  Rank0MemRef *memref = (Rank0MemRef *)(input.descriptor);
  return *(memref->aligned + memref->offset);
}

void set_led(FfiUnrankedMemRef input) {
  int8_t state = get_int_from_unranked_memref(input);
  // #ifdef __APPLE__
  //   printf("PRId8: %" PRId8 "\n", state);
  //   printf("d: %d\n", state);
  // #endif
  // #ifndef __APPLE__
  //   PORT_DIRSET = (1 << LED_PIN);

  //   if (state) {
  //     PORT_OUTSET = (1 << LED_PIN); // LED ON
  //   } else {
  //     PORT_OUTCLR = (1 << LED_PIN); // LED OFF
  //   }
  //   delay(10000);
  // #endif
  PORT_DIRSET = (1 << LED_PIN);
  for (int i = 0; i < state; i++) {
    PORT_OUTSET = (1 << LED_PIN); // LED ON
    delay(10000);
    PORT_OUTCLR = (1 << LED_PIN); // LED OFF
    delay(10000);
  }
  delay(50000);
}
