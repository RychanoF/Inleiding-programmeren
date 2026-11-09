class Balloon
{
 float xPos = 20;
 float yPos = 20;
 float fallSpeed;
 float size;
 
 Balloon(float xPos, float yPos, float fallSpeed, float size)
 {
 this.xPos = xPos;
 this.yPos = yPos;
 this.fallSpeed = fallSpeed;
 this.size = size;
 }
   
 
   void draw()
   {
     yPos += fallSpeed;
     circle(xPos, yPos, size);
   }
 }
