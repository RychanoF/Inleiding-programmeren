float[] ballX = {200};
float[] ballY = {0};
float[] speed = {4};

float carpetX = 150;
int points = 0;
int highScore = 0;
boolean gameOver = false;

void setup() {
  size(400, 400);
}

void draw() {
  background(180, 220, 255);

  if (gameOver == false) {

    for (int i = 0; i < ballX.length; i++) {
      fill(255, 0, 0);
      ellipse(ballX[i], ballY[i], 25, 25);

      ballY[i] = ballY[i] + speed[i];

      if (ballY[i] >= 338 && ballY[i] <= 365 &&
          ballX[i] + 12.5 >= carpetX &&
          ballX[i] - 12.5 <= carpetX + 80) {

        points = points + 1;

        if (points > highScore) {
          highScore = points;
        }

        ballY[i] = 0;
        ballX[i] = random(15, 385);
      }

      if (ballY[i] > 365) {
        gameOver = true;
      }
    }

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
  }

  // Show score and high score
  fill(0);
  textSize(20);
  text("Points: " + points, 10, 25);
  text("High score: " + highScore, 10, 50);

  // Game over screen
  if (gameOver == true) {
    fill(255, 0, 0);
    textSize(40);
    text("GAME OVER", 75, 200);

    fill(0);
    textSize(16);
    text("You missed the ball!", 115, 230);
  }
}
