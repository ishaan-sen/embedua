#include "feather_m0.h"
#include <samd21g18a.h>
#include <stddef.h>
#include <stdint.h>

#include "hal.h"

#define LED_PIN D13

void _idle_cycle(volatile int64_t n_cycles) {
  while (n_cycles--) {
    __asm__("nop");
  }
}

void delay(double s) { _idle_cycle((int64_t)(s * 50000.0)); }

void set_led(int8_t state) {
  PORT->Group[0].DIRSET.reg = (1 << LED_PIN);

  if (state % 2) {
    PORT->Group[0].OUTSET.reg = (1 << LED_PIN);
  } else {
    PORT->Group[0].OUTCLR.reg = (1 << LED_PIN);
  }
}

#define SERVO_PIN D10

void servo_init(void) {
  PM->APBCMASK.reg |= PM_APBCMASK_TCC0;

  GCLK->CLKCTRL.reg = GCLK_CLKCTRL_ID(GCLK_CLKCTRL_ID_TCC0_TCC1) |
                      GCLK_CLKCTRL_GEN(0) | GCLK_CLKCTRL_CLKEN;
  while (GCLK->STATUS.bit.SYNCBUSY)
    ;

  PORT->Group[0].PINCFG[SERVO_PIN].bit.PMUXEN = 1;
  PORT->Group[0].PMUX[9].reg = (PORT->Group[0].PMUX[9].reg & ~0x0F) | 0x05;

  TCC0->CTRLA.reg = TCC_CTRLA_PRESCALER_DIV1 | TCC_CTRLA_PRESCSYNC_PRESC;

  TCC0->WAVE.reg = TCC_WAVE_WAVEGEN_NPWM;

  TCC0->PER.reg = 19999; // weird off-by-one nonsense

  TCC0->CC[2].reg = 1500; // clock is at 1mhz

  TCC0->CTRLA.reg |= TCC_CTRLA_ENABLE;
  while (TCC0->SYNCBUSY.bit.ENABLE)
    ;
}

void servo_set(uint16_t pulse_len_us) {
  if (pulse_len_us < 500)
    pulse_len_us = 500;
  if (pulse_len_us > 2500)
    pulse_len_us = 2500;

  TCC0->CC[2].reg = pulse_len_us;
}

void digital_write(uint8_t pin, uint8_t value) {
  PORT->Group[0].PINCFG[pin].bit.DRVSTR = 1;
  // Set pin as output
  PORT->Group[0].DIRSET.reg = (1 << pin);
  
  // Set pin high or low
  if (value) {
    PORT->Group[0].OUTSET.reg = (1 << pin);
  } else {
    PORT->Group[0].OUTCLR.reg = (1 << pin);
  }
}

