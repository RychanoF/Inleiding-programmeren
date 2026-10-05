String[] namen = {"Piet", "Kees", "Jan", "Tom", "Lisa"};

void setup() {
  zoekJan();
}

void zoekJan() {
  for (int i = 0; i < namen.length; i++) {
    if (namen[i].equals("Jan")) {
      println("Jan bestaat in de array!");
    }
  }
}
