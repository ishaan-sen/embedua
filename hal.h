#include "feather_m0.h"
#include <samd21g18a.h>
#include <stddef.h>
#include <stdint.h>

#define LED_PIN D13
#define SERVO_PIN D10

void _idle_cycle(volatile int64_t n_cycles);

void delay(double s);

void set_led(int8_t state);

void servo_init(void);

void servo_set(uint16_t pulse_len_us);

void generate_pwm(double theta);

void digital_write(uint8_t pin, uint8_t value);
