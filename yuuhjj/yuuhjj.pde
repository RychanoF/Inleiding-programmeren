class Balloon
{
  float xPos;
  float yPos;
  float fallSpeed;
  float size;
  boolean bom = true;
  
  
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
    
    fill(255, 0, 100);
    circle(xPos, yPos, size);
  }
  
  void move(){
    yPos = yPos + fallSpeed;
  }
}

float carpetX = 200;

void drawCarpet()
{
  fill(0, 255, 155);
  rect(carpetX, 350, 80, 15);
}
