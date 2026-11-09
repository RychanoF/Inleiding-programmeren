//bonm ballon, als je die vangt ius je score 0. bomballon is zwart
Balloon ballonnetje1 = new Balloon(150, 100, 2, 25,false);
Balloon ballonnetje2 = new Balloon(200, 110, 4, 30,false);
Balloon ballonnetje3 = new Balloon(300, 140, 2.5, 60,true);
Balloon ballonnetje4 = new Balloon(250, 90, 2.5, 60,false);


Balloon[] ballonen = {
  ballonnetje1, ballonnetje2, ballonnetje3, ballonnetje4
};

int score = 0;

void setup()
{
  size(500, 500);
}

void draw()
{
  background(180, 225, 255);

  if (keyPressed)
  {
    if (keyCode == LEFT)
    {
      carpetX = carpetX - 5;
    }

    if (keyCode == RIGHT)
    {
      carpetX = carpetX + 5;
    }
  }


  if (carpetX < 40)
  {
    carpetX = 40;
  }

  if (carpetX > 460)
  {
    carpetX = 460;
  }



  drawCarpet(); 
 

  for (int i = 0; i < ballonen.length; i++)
  {
    ballonen[i].draw();
    ballonen[i].move();

    if (ballonen[i].yPos > 350)
    {
      ballonen[i].yPos = 0;
      score = score + 1;
    }
  }

  fill(0);
  textSize(20);
  text("Score: " + score, 20, 30);
  text("highscore:" + score, 20, 60);
}
