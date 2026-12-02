//bom vangen = score -1;
//score 0 = game over
//maak een functie die het game over scherm tekent en die kirijgt als paramater mee, wat de final score is
Balloon ballonnetje1 = new Balloon(150, 100, 2, 25, false);
Balloon ballonnetje2 = new Balloon(200, 110, 4, 30, false);
Balloon ballonnetje3 = new Balloon(300, 140, 2.5, 60, true);
Balloon ballonnetje4 = new Balloon(250, 90, 2.5, 60, false);

Balloon[] ballonen = {
  ballonnetje1, ballonnetje2, ballonnetje3, ballonnetje4
};

float carpetX = 200;



void setup()
{
  size(500, 500);
}
int score = 0;
boolean gameOver = false;
void draw()

{
  background(180, 225, 255);

  if (!gameOver) {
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

    drawCarpet(carpetX);

    for (int i = 0; i < ballonen.length; i++)
    {
      ballonen[i].draw();
      ballonen[i].move();

      if (ballonen[i].yPos + ballonen[i].size/2 >= 350 &&
          ballonen[i].yPos - ballonen[i].size/2 <= 365 &&
          ballonen[i].xPos + ballonen[i].size/2 >= carpetX - 40 &&
          ballonen[i].xPos - ballonen[i].size/2 <= carpetX + 40)
      {
        if (ballonen[i].bom == true)
        {
          gameOver = true;
        }
        else
        {
          score = score + 1;
        }

        ballonen[i].yPos = -ballonen[i].size;
      }

      // Reset if balloon misses carpet
      if (ballonen[i].yPos - ballonen[i].size/2 > 500)
      {
        ballonen[i].yPos = -ballonen[i].size;
      }
    }

    fill(0);
    textSize(20);
    text("Score: " + score, 20, 30);
    text("Highscore: " + score, 20, 60);
  }
  else
  {
    background(180, 225, 255);

    fill(255, 0, 0);
    textSize(40);
    text("GAME OVER!", 130, 240);

    fill(0);
    textSize(20);
    text("Final score: " + score, 175, 280);
   
   
  }
}


void drawCarpet(float x)
{
  
  fill(0, 255, 155);
  rect(x - 40, 350, 80, 15);
}
