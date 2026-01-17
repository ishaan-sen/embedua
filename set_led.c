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
  int64_t rank;
  void *descriptor;
} FfiUnrankedMemRef;

typedef struct {
  int8_t *allocated;
  int8_t *aligned;
  int64_t offset;
} Rank0MemRef;

// #ifndef __APPLE__
void _idle_cycle(volatile int64_t n_cycles) {
  while (n_cycles--) {
    __asm__("nop");
  }
}
void _delay(volatile int64_t count) {
  volatile int64_t n_cycles = ((int64_t)50000 * count);
  _idle_cycle(n_cycles);
}

void delay_seconds(double s) { _idle_cycle((int64_t)(s * 50000.0)); }
// #endif

int8_t get_int8_from_unranked_memref(FfiUnrankedMemRef input) {
  Rank0MemRef *memref = (Rank0MemRef *)(input.descriptor);
  return *(memref->aligned + memref->offset);
}

int64_t get_int64_from_unranked_memref(FfiUnrankedMemRef input) {
  Rank0MemRef *memref = (Rank0MemRef *)(input.descriptor);
  return *(int64_t *)(memref->aligned + memref->offset);
}

double get_double_from_unranked_memref(FfiUnrankedMemRef input) {
  Rank0MemRef *memref = (Rank0MemRef *)(input.descriptor);
  return *(double *)(memref->aligned + memref->offset);
}

void delay(FfiUnrankedMemRef t) {
  double time = get_double_from_unranked_memref(t);
  delay_seconds(time);
}

void _set_led(int8_t state) {
  PORT_DIRSET = (1 << LED_PIN);

  if (state % 2) {
    PORT_OUTSET = (1 << LED_PIN); // LED ON
  } else {
    PORT_OUTCLR = (1 << LED_PIN); // LED OFF
  }
}
void set_led(FfiUnrankedMemRef input) {
  int8_t state = get_int8_from_unranked_memref(input);
  _set_led(state);
}
