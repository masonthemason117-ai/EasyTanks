class Barrier {

  int x;
  int y;
  int w;
  int h;

  color c;

  int top;
  int bottom;
  int left;
  int right;

  boolean leftImpact;
  boolean rightImpact;
  boolean topImpact;
  boolean bottomImpact;

  float deg;


  Barrier (int startX, int startY, int startW, int startH, color startC) {

    x = startX;
    y = startY;
    w = startW;
    h = startH;

    c = startC;


    left = x - w/2;
    right = x + w/2;
    top = y - h/2;
    bottom = y + h/2;

    leftImpact = false;
    rightImpact = false;
    topImpact = false;
    bottomImpact = false;
  }

  void render() {

    rectMode(CENTER);

    fill(c);

    rect(x, y, w, h);
  }

  void playerCollide(Tank aTank) {

    // left impact
    if (aTank.left < left &&
      aTank.right > left - aTank.s &&
      aTank.bottom > top &&
      aTank.top < bottom) {

      aTank.x -= aTank.s;
    }

    // right impact
    if (aTank.right > right &&
      aTank.left < right + aTank.s &&
      aTank.bottom > top &&
      aTank.top < bottom) {

      aTank.x += aTank.s;
    }

    if (aTank.top < top &&
      aTank.bottom > top - aTank.s &&
      aTank.left < right &&
      aTank.right > left) {

      aTank.y -= aTank.s;
    }

    if (aTank.bottom > bottom &&
      aTank.top < bottom + aTank.s &&
      aTank.left < right &&
      aTank.right > left) {

      aTank.y += aTank.s;
    }
  }
}
