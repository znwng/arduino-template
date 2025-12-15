#include <avr/io.h> // AVR device-specific I/O definitions (registers, pins, etc.)
#include <util/delay.h> // Provides _delay_ms() function for blocking delays

#define LED_PIN                                                                \
    PB5 // Define LED_PIN as PB5 (Arduino digital pin 13 on ATmega328P)

int main(void) {
    // Set the data direction of the LED pin to output
    // DDRB is the Data Direction Register for port B
    // '1 << LED_PIN' creates a bitmask for PB5
    DDRB |= (1 << LED_PIN);

    // Main loop
    while (1) {
        // Toggle the LED pin
        // PORTB holds the output values for port B
        // XOR (^=) flips the current state of the pin
        PORTB ^= (1 << LED_PIN);

        // Wait 500 milliseconds
        // _delay_ms() is a busy-wait function (CPU does nothing else during
        // this time)
        _delay_ms(500);
    }

    // Note: main() never returns in bare-metal embedded programs
}

