int[] getallen = {2, 5, 2, 8, 4, 2, 7, 5, 9, 2};

void setup() {
  int zoekGetal = 2;
  int aantal = 0;

  for (int i = 0; i < getallen.length; i++) {
    if (getallen[i] == zoekGetal) {
      aantal++;
    }
  }

  println("Het getal " + zoekGetal + " komt " + aantal + " keer voor.");
}
