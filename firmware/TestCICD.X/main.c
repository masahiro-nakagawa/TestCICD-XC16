/**
 * @file main.c
 * @brief Minimal test project for CI/CD verification
 * 
 * This is a simple test project to verify the CI/CD pipeline works correctly
 * for new MPLAB X projects using XC16 compiler and dsPIC33CK devices.
 */

#include <xc.h>

// Configuration bits for dsPIC33CK256MP508
#pragma config FNOSC = FRC      // Oscillator Source Selection (Internal Fast RC (FRC))
#pragma config IESO = OFF       // Two-speed Oscillator Start-up Enable bit (Disabled)

/**
 * @brief Main function - minimal infinite loop
 */
int main(void) {
    // Simple initialization
    TRISA = 0xFFFF;  // All pins as inputs
    
    // Main loop
    while(1) {
        // Do nothing - just verify build works
        Nop();
    }
    
    return 0;
}
