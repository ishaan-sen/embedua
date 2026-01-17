#include "samd21g18a.h"

void clock_init_48mhz(void) {
    // Set 1 wait state for flash at 48MHz
    NVMCTRL->CTRLB.bit.RWS = 1;
    
    // Enable OSC8M and set to 8MHz
    SYSCTRL->OSC8M.bit.PRESC = 0;
    SYSCTRL->OSC8M.bit.ENABLE = 1;
    while (!SYSCTRL->PCLKSR.bit.OSC8MRDY);
    
    // Put Generic Clock Generator 0 on OSC8M before touching DFLL
    GCLK->GENDIV.reg = GCLK_GENDIV_ID(0);
    while (GCLK->STATUS.bit.SYNCBUSY);
    
    GCLK->GENCTRL.reg = GCLK_GENCTRL_ID(0) | 
                        GCLK_GENCTRL_SRC_OSC8M | 
                        GCLK_GENCTRL_GENEN;
    while (GCLK->STATUS.bit.SYNCBUSY);
    
    // Disable DFLL
    SYSCTRL->DFLLCTRL.reg = 0;
    while (!SYSCTRL->PCLKSR.bit.DFLLRDY);
    
    // Set up DFLL in open-loop mode first with coarse/fine calibration
    uint32_t coarse = (*((uint32_t *)0x00806020UL) >> 26) & 0x3F;
    uint32_t fine = 512;
    
    SYSCTRL->DFLLVAL.reg = SYSCTRL_DFLLVAL_COARSE(coarse) | 
                           SYSCTRL_DFLLVAL_FINE(fine);
    while (!SYSCTRL->PCLKSR.bit.DFLLRDY);
    
    // Enable DFLL in open-loop mode
    SYSCTRL->DFLLCTRL.reg = SYSCTRL_DFLLCTRL_ENABLE;
    while (!SYSCTRL->PCLKSR.bit.DFLLRDY);
    
    // Switch GCLK0 to DFLL48M
    GCLK->GENDIV.reg = GCLK_GENDIV_ID(0);
    while (GCLK->STATUS.bit.SYNCBUSY);
    
    GCLK->GENCTRL.reg = GCLK_GENCTRL_ID(0) | 
                        GCLK_GENCTRL_SRC_DFLL48M | 
                        GCLK_GENCTRL_IDC |
                        GCLK_GENCTRL_GENEN;
    while (GCLK->STATUS.bit.SYNCBUSY);
}

