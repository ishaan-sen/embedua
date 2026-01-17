#include "hal.h"
#include "feather_m0.h"
#include "clock.h"

extern void uiua_main(void) __attribute__((used));

void main() {
  clock_init_48mhz();
  // while (1) {
  //   uiua_main();
  // }

  servo_init();

  while (1) {
    digital_write(D13, 1);
    delay(48);
    digital_write(D13, 0);
    delay(48);
  }
}
