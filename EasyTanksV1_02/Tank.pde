class Tank {

  float x;
  float y;
  float s;
  float r;
  float rS;
  float sI;

  float top;
  float bottom;
  float left;
  float right;

  float xSpeed;
  float ySpeed;

  float randomShakeX;
  float randomShakeY;
  float shakeTotal;

  boolean canMove;

  int player;

  float rInDeg;

  color c1;
  color c2;

  float fire;

  Tank(float startX, float startY, float startS, float startR,
    float startRS, color startC1, color startC2, float startSi, int startPlayer, boolean tempMove) {

    x = startX;
    y = startY;
    s = startS;
    r = startR;
    rS = startRS;
    c1 = startC1;
    c2 = startC2;
    sI = startSi;

    left = x - sI/2;
    right = x + sI/2;
    top = y - sI/2;
    bottom = y + sI/2;

    player = startPlayer;

    randomShakeX = 0;
    randomShakeY = 0;
    shakeTotal = 0.7;

    fire = 0;
    
    canMove = tempMove;
  }


  void render() {

    randomShakeX = random(-shakeTotal, shakeTotal);
    randomShakeY = random(-shakeTotal, shakeTotal);

    pushMatrix();

    translate(x, y);

    rotate(r);

    fill(c1);

    rect(randomShakeX, randomShakeY, sI, sI);
    
    fill(c2);
    rect(sI/2 + randomShakeX - fire, randomShakeY, sI, 4);
    circle(randomShakeX, randomShakeY, sI - sI/4);

    popMatrix();


    left = x - sI/2;
    right = x + sI/2;
    top = y - sI/2;
    bottom = y + sI/2;

    rInDeg = (180/PI) * r;

    shakeTotal = 0.7;

    // println(player, rInDeg  );
  }

  void rRight() {
    if (canMove == true) {
      r += rS;
    }
  }

  void rLeft() {
    if (canMove == true) {
      r -= rS;
    }
  }

  void move() {

    if (canMove == true) {

      shakeTotal = 1.5;

      xSpeed = (cos(r) * s);
      ySpeed = (sin(r) * s);

      x += xSpeed;

      y += ySpeed;
    }
  }

  void outOfBounds() {

    if (left < 0) {
      x += s;
    }

    if (right > trueWidth) {
      x -= s;
    }

    if (top < 0) {
      y += s;
    }

    if (bottom > height) {
      y -= s;
    }
  }

  void renderHitbox() {

    stroke(200);

    line(left, y - 50, left, y + 50);

    line(right, y - 50, right, y + 50);

    line(x - 50, top, x + 50, top);

    line(x - 50, bottom, x + 50, bottom);

    noStroke();
  }
}
