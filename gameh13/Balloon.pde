  Balloon ballonnetje1 = new Balloon(150,100,2,25);
  Balloon ballonntetje2 = new Balloon(200, 110, 4, 30);
  Balloon ballonnetetje3 = new Balloon(300,140,2.5,60);
  Balloon ballonnetetje4 = new Balloon(250,90,2.5,60);
Balloon[] ballonen = {
  ballonnetje1, ballonntetje2, ballonnetetje3, ballonnetetje4
};
void setup()
{
size(500,500);

}
void draw()
{
  background(180,225,255);

for (int i = 0; i < ballonen.length; i++)
  {
    ballonen[i].draw();
  }
}
