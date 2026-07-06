const int ledPin = 13; // LED connected to pin 13

void setup() {
  pinMode(ledPin, OUTPUT); // Set pin 13 as output

  // Stop Timer0
  TCCR0A = 0;
  TCCR0B = 0;
  TCNT0  = 0;

  // Set Timer0 to CTC mode
  TCCR0A |= (1 << WGM01);

  // Set compare match register for ~1Hz blink (assuming 16 MHz clock and 1024 prescaler)
  OCR0A = 156;

  // Set prescaler to 1024 (CS02 + CS00)
  TCCR0B |= (1 << CS02) | (1 << CS00);

  // Enable Timer0 COMPA interrupt
  TIMSK0 |= (1 << OCIE0A);

  // Enable global interrupts
  sei();
}

ISR(TIMER0_COMPA_vect) {
  // Toggle the LED
  digitalWrite(ledPin, !digitalRead(ledPin));
}

void loop() {
  // Main loop does nothing, LED blinks inside ISR
}
