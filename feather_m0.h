#ifndef FEATHER_M0_H
#define FEATHER_M0_H

#include "samd21.h"

// Digital Pins (Port A)
#define D0 11
#define D1 10
#define D3 9
#define D4 8
#define D5 15
#define D6 20
#define D8 6
#define D9 7
#define D10 18 // Servo
#define D11 16
#define D12 19
#define D13 17 // LED

// Analog Pins (Port A where applicable)
#define A0_PIN 2
#define A3_PIN 4
#define A4_PIN 5

// Port B Analog Pins (Requires different Group)
#define A1_PIN 8 // PB08
#define A2_PIN 9 // PB09
#define A5_PIN 2 // PB02

// Comms
#define SDA_PIN 22  // PA22
#define SCL_PIN 23  // PA23
#define SCK_PIN 11  // PB11 (Group 1)
#define MOSI_PIN 10 // PB10 (Group 1)
#define MISO_PIN 12 // PA12

#define USB_DM_PIN 24 // PA24
#define USB_DP_PIN 25 // PA25

#endif
