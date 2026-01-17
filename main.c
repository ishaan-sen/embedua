#include "hal.h"
#include "feather_m0.h"

extern void uiua_main(void) __attribute__((used));

void main() {
  // while (1) {
  //   uiua_main();
  // }

  servo_init();

  digital_write(D10, 1);
  while (1) {
    digital_write(D11, 1);
    delay(10);
    digital_write(D11, 0);
    delay(1);
  }
}
