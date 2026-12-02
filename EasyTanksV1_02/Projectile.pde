class Projectile {

  float x;
  float y;
  float s;
  float r;
  float d;

  float boomD;

  float top;
  float bottom;
  float left;
  float right;

  float xSpeed;
  float ySpeed;

  boolean shouldRemove;

  color c;

  Projectile (float startX, float startY, float startR) {

    x = startX;
    y = startY;
    r = startR;

    d = 10;
    s = 18;
    c = color(255, 0, 0);

    shouldRemove = false;

    boomD = 0;
  }


  void render() {

    fill(c);

    circle(x, y, d);

    left = x - d/2;
    right = x + d/2;
    top = y - d/2;
    bottom = y + d/2;
  }

  void move() {

    xSpeed = (cos(r) * s);
    ySpeed = (sin(r) * s);

    x += xSpeed;

    y += ySpeed;
  }

  void outOfBounds() {

    if (x < 0 - 50 || x > width + 50 || y < 0 - 50 || y > height + 50) {
      shouldRemove = true;
    }
  }

  void hitBarrier() {

    for (Barrier aBarrier : barrierList) {

      // left impact
      if (aBarrier.left < left &&
        aBarrier.right > left - s &&
        aBarrier.bottom > top &&
        aBarrier.top < bottom &&
        ySpeed > 0) {

        shouldRemove = true;
      }

      // right impact
      if (aBarrier.right > right &&
        aBarrier.left < right + s &&
        aBarrier.bottom > top &&
        aBarrier.top < bottom &&
        ySpeed < 0) {

        shouldRemove = true;
      }

      if (aBarrier.top < top &&
        aBarrier.bottom > top - s &&
        aBarrier.left < right &&
        aBarrier.right > left &&
        xSpeed > 0) {

        shouldRemove = true;
      }

      if (aBarrier.bottom > bottom &&
        aBarrier.top < bottom + s &&
        aBarrier.left < right &&
        aBarrier.right > left &&
        xSpeed < 0) {

        shouldRemove = true;
      }
    }
  }

  void hitTank1() {

    if (tankOne.left < right &&
      tankOne.right > left &&
      tankOne.bottom > top &&
      tankOne.top < bottom) {

      shouldRemove = true;

      println("Tank one hit!");

      tankOne.canMove = false;
    }
  }

  void hitTank2() {

    if (tankTwo.left < right &&
      tankTwo.right > left &&
      tankTwo.bottom > top &&
      tankTwo.top < bottom) {

      shouldRemove = true;

      println("Tank two hit!");

      tankTwo.canMove = false;
    }
  }

  void renderHitbox() {

    stroke(200);

    line(left, y - 10, left, y + 10);

    line(right, y - 10, right, y + 10);

    line(x - 10, top, x + 10, top);

    line(x - 10, bottom, x + 10, bottom);

    noStroke();
  }
}
