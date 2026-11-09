void tekenVierkant(int x, int y, int breedte, int hoogte) {
line(x, y, x + breedte, y);
line(x + breedte, y, x + breedte, y + hoogte);
line(x + breedte, y + hoogte, x, y + hoogte);
line(x, y + hoogte, x, y);
}
void setup() {
size(500, 500);
  
tekenVierkant(100, 100, 200, 200);
}
//nee heeft geen return nodig
