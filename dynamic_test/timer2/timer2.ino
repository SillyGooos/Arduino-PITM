const int ledPin = 13; // LED connected to digital pin 13

void setup() {
  pinMode(ledPin, OUTPUT); // Set pin 13 as output

  // Stop Timer2
  TCCR2A = 0;
  TCCR2B = 0;
  TCNT2  = 0;

  // Set Timer2 to CTC mode
  TCCR2A |= (1 << WGM21);

  // Set compare match register for 1Hz increments
  // Assuming 16 MHz clock and 1024 prescaler:
  // OCR2A = (16*10^6) / (1*1024) - 1 = 15624
  OCR2A = 15624;

  // Set prescaler to 1024
  TCCR2B |= (1 << CS22) | (1 << CS21) | (1 << CS20);

  // Enable Timer2 compare interrupt
  TIMSK2 |= (1 << OCIE2A);

  // Enable global interrupts
  sei();
}

ISR(TIMER2_COMPA_vect) {
  // Toggle the LED
  digitalWrite(ledPin, !digitalRead(ledPin));
}

void loop() {
  // Main loop does nothing, LED is toggled in ISR
}
