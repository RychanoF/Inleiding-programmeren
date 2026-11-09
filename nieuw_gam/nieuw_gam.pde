
class Balloon
{
  float xPos;
  float yPos;
  float fallSpeed;
  float size;
  boolean bom;

  Balloon(float xPos, float yPos, float fallSpeed, float size, boolean bom)
  {
    this.xPos = xPos;
    this.yPos = yPos;
    this.fallSpeed = fallSpeed;
    this.size = size;
    this.bom = bom;
  }

  void draw()
  {
    if (bom == true)
    {
      fill(0);
    }
    else
    {
      fill(255, 0, 100);
    }

    circle(xPos, yPos, size);
  }

  void move()
  {
    yPos = yPos + fallSpeed;
  }
}
