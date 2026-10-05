int GetalVariabele = 2;

void setup() {
  float resultaat = RekenMethode(7, 8);
  println("gemiddelde: " + resultaat);
}

void draw() {
}

float RekenMethode(int getal, int getaltwee) {
float gemiddelde = (getal + getaltwee) / 2.0;
return gemiddelde;
}
