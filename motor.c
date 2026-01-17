#include <stdint.h>
#include "hal.h"

typedef struct {
  uint8_t pwm_pin;
  uint8_t dir_pin;
  void (*set_pwm)(uint16_t duty);
} Motor;

void motor_set_direction(Motor* motor, uint8_t forward) {
  digital_write(motor->dir_pin, forward ? 1 : 0);
}

void motor_set_speed(Motor* motor, int16_t speed) {
  if (speed > 0) {
    motor_set_direction(motor, 1);
    motor->set_pwm(speed > 255 ? 255 : speed);
  } else if (speed < 0) {
    motor_set_direction(motor, 0);
    motor->set_pwm(speed < -255 ? 255 : -speed);
  } else {
    motor->set_pwm(0);
  }
}
