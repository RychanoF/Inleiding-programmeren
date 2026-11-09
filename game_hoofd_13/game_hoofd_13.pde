float ballX = 200;
float ballY = 0;
float speed = 4;
float carpetX = 150;
int points = 0;
boolean gameOver = false;

void setup() {
  size(400, 400);
}

void draw() {
background(180, 220, 255);

fill(255, 0, 0); //rode bal kleur
ellipse(ballX, ballY, 25, 25);
ballY = ballY + speed;
fill(0, 255, 155);
rect(carpetX, 350, 80, 15);

 if (keyPressed && keyCode == LEFT) {
    carpetX = carpetX - 5;
  }
 if (keyPressed && keyCode == RIGHT) {
    carpetX = carpetX + 5;
  }

  if (carpetX < 0) carpetX = 0;
  if (carpetX > 320) carpetX = 320;

  if (ballY >= 338 && ballY <= 365 &&
      ballX >= carpetX && ballX <= carpetX + 80) {
    points = points + 1;
    ballY = 0;
    ballX = random(15, 385);
  }

  if (ballY > 412) {
    ballY = 0;
    ballX = random(15, 385);
  }

  fill(0); //black text
  textSize(20);
  text("Points: " + points, 10, 25);
  text("highscore: " + points,5, 50);

  }
