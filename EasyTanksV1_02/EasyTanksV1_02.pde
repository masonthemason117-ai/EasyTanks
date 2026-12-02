// Easy Tanks, I hope...

// NOTE // NOTE // NOTE // NOTE // NOTE //

// Due to how I have to rotate the tanks when rendering them
// it will be remarkably difficult to animate them properly.
// So for now I am going to try to "animate" the simple square
// tank designs that I am using now. If this is a problem,
// please let me know.

// There is an issue with the idling sound that I have
// been unable to fix no matter what I try. It keeps playing
// when the win screens show up despite my best attempts to 
// prevent that from happening. For now I think that it is not 
// such a signifigant issue that I should loose sleep or miss 
// the deadline over it.

// NOTE // NOTE // NOTE // NOTE // NOTE //

// VARS // VARS // VARS //

import processing.sound.*;

SoundFile bang;
SoundFile idle;
SoundFile rattle;
SoundFile explode;
//Sound v;

//float currentVol;

Tank tankOne;
Tank tankTwo;

Barrier b1;
Barrier b2;
Barrier b3;
Barrier b4;
Barrier b5;
Barrier b6;
Barrier b7;

Dashboard dashboard;

ArrayList<Tank> tankList;

ArrayList<Barrier> barrierList;

ArrayList<Projectile> projectileList;

boolean tank1L;
boolean tank1R;
boolean tank1M;
boolean tank1Shoot;
boolean tank1CannotShoot;

boolean tank2L;
boolean tank2R;
boolean tank2M;
boolean tank2Shoot;
boolean tank2CannotShoot;

boolean renderHitboxes;

float tankSize;
float tankSpeed;
float tankTurnSpeed;

int tank1Time;
int tank2Time;
int currentTime;
int interval;

int state = 0;

int map = 0;

// DEVMODE // DEVMODE // DEVMODE // DEVMODE //

boolean devMode = false;

// DEVMODE // DEVMODE // DEVMODE // DEVMODE //

boolean mapRender;
boolean failToRenderMap;

int trueWidth;

color backC;

int boxW;
int boxH;

int boomD;
boolean makeMoveNoise;

// VARS // VARS // VARS //

void setup() {
  size(950, 750);
  rectMode(CENTER);
  tank1Time = millis();
  tank2Time = millis();
  trueWidth = 750;
  backC = color(45);
  makeMoveNoise = false;

  noStroke();

  mapRender = true;
  failToRenderMap = true;

  renderHitboxes = false;

  tank1CannotShoot = false;
  tank2CannotShoot = false;

  boxW = 800;
  boxH = 150;

  // SETTINGS // SETTINGS // SETTINGS //

  tankSpeed = 3;
  tankTurnSpeed = 0.04;
  tankSize = 50;
  interval = 1500;

  // SETTINGS // SETTINGS // SETTINGS //

  tankOne = new Tank(trueWidth/2, 100, tankSpeed, PI/2,
    tankTurnSpeed, color(0, 255, 0), color(0, 175, 0), tankSize, 1, true);

  tankTwo = new Tank(trueWidth/2, height - 100, tankSpeed, (PI * 3)/2,
    tankTurnSpeed, color(0, 0, 255), color(0, 0, 175), tankSize, 2, true);

  tankList = new ArrayList<Tank>();
  tankList.add(tankOne);
  tankList.add(tankTwo);

  barrierList = new ArrayList<Barrier>();

  projectileList = new ArrayList<Projectile>();

  dashboard = new Dashboard();

  bang = new SoundFile(this, "tankshoot.wav");
  idle = new SoundFile(this, "engineidle.mp3");
  rattle = new SoundFile(this, "tankrattle.mp3");
  explode = new SoundFile(this, "tankshoot.wav");
  //v = new Sound(this);
}

void draw() {
  background(backC);

  currentTime = millis();

  //idle.amp(0.25);
  //rattle.amp(0.5);
  //rattle.rate(1.2);

  switch (state) {

  case 0:

    textAlign(CENTER, CENTER);

    textSize(125);
    fill(200);
    text("Easy Tanks", width/2, height/2 - 70, width, height);

    textSize(40);
    text("Click anywhere to start", width/2, height/2 + 50, width, height);

    break;

  case 1:

    textAlign(LEFT, CENTER);
    textSize(30);
    text("  Player 1 controls: W to move, A/D to rotate, S to fire", width/2, 30, width, height);
    text("  Player 2 controls: UP to move, LEFT/RIGHT to rotate, DOWN to fire", width/2, 75, width, height);

    rect(width/2, height/2, boxW, boxH);

    textSize(75);
    fill(0);

    if (map == 0) {
      text(" Select map: Basic", width/2, height/2, boxW, boxH);
    }
    if (map == 1) {
      text(" Select map: Quickdraw", width/2, height/2, boxW, boxH);
    }
    if (map == 2) {
      text(" Select map: Lanes", width/2, height/2, boxW, boxH);
    }
    if (map == 3) {
      text(" Select map: Squiggle", width/2, height/2, boxW, boxH);
    }
    if (map == 4) {
      text(" Select map: ERROR", width/2, height/2, boxW, boxH);
      map = 0;
    }

    fill(200);

    textAlign(CENTER, CENTER);
    textSize(40);
    text("Press SPACE to start", width/2, height/2 + 125, width, height);

    break;

  case 2:

    idle.amp(0.25);
    bang.amp(0.8);
    rattle.amp(0.5);
    rattle.rate(1.2);
    explode.rate(0.5);
    explode.amp(1.5);

    //v.volume(currentVol);

    if (makeMoveNoise == true) {
      if (rattle.isPlaying() == false) {
        rattle.play();
      }
    } else {
      rattle.pause();
    }

    if (idle.isPlaying() == false) {
      idle.play();
    }

    if (mapRender == true) {

      if (map == 0) {

        // Basic

        backC = color(100, 70, 00);

        b1 = new Barrier(trueWidth/2, height/2, 300, 50, color(125));
        barrierList.add(b1);

        failToRenderMap = false;
      }

      if (map == 1) {

        // Quickdraw

        backC = color(100, 70, 00);

        tankOne.r = (PI * 3) / 2;
        tankTwo.r = PI/2;

        failToRenderMap = false;
      }

      if (map == 2) {

        // Lanes

        backC = color(100, 70, 00);

        b2 = new Barrier(trueWidth/2, height/2, 50, 300, color(125));
        barrierList.add(b2);

        b3 = new Barrier(trueWidth/4, height/2, 50, 300, color(125));
        barrierList.add(b3);

        b4 = new Barrier(trueWidth - trueWidth/4, height/2, 50, 300, color(125));
        barrierList.add(b4);

        failToRenderMap = false;
      }

      if (map == 3) {

        // Squiggle

        backC = color(100, 70, 00);

        b5 = new Barrier(trueWidth/2, height/2, 300, 50, color(125));
        barrierList.add(b5);

        b6 = new Barrier(trueWidth/2 - 175, height/2 - 125, 50, 300, color(125));
        barrierList.add(b6);

        b7 = new Barrier(trueWidth/2 + 175, height/2 + 125, 50, 300, color(125));
        barrierList.add(b7);

        failToRenderMap = false;
      }

      if (failToRenderMap == true) {
        state = 0;
      }

      mapRender = false;
    }

    rect(850, height/2, 200, height);

    // FIRING // FIRING // FIRING //

    if (tank1Shoot == true && tank1CannotShoot == false) {
      projectileList.add(new Projectile(tankOne.x + (cos(tankOne.r) * tankOne.sI),
        tankOne.y + (sin(tankOne.r) * tankOne.sI),
        tankOne.r) );

      bang.play();

      tank1CannotShoot = true;
    }

    if (tank2Shoot == true && tank2CannotShoot == false) {
      projectileList.add(new Projectile(tankTwo.x + (cos(tankTwo.r) * tankTwo.sI),
        tankTwo.y + (sin(tankTwo.r) * tankTwo.sI),
        tankTwo.r) );

      bang.play();

      tank2CannotShoot = true;
    }

    for (Projectile aProjectile : projectileList) {

      aProjectile.outOfBounds();
      aProjectile.hitBarrier();
      aProjectile.hitTank1();
      aProjectile.hitTank2();
      aProjectile.render();
      aProjectile.move();

      if (renderHitboxes == true) {
        aProjectile.renderHitbox();
      }
    }

    for (int i = projectileList.size() - 1; i >= 0; i -= 1) {

      Projectile aProjectile = projectileList.get(i);

      if (aProjectile.shouldRemove == true) {
        projectileList.remove(aProjectile);
      }
    }

    // println(projectileList.size());

    if (tank1Shoot == true) {
      tankOne.fire = 10;
    }

    if (tank2Shoot == true) {
      tankTwo.fire = 10;
    }

    if (currentTime - tank1Time >= interval && tank1CannotShoot == true) {
      tank1CannotShoot = false;
      tankOne.fire = 0;
      tank1Time = millis();
    }

    if (currentTime - tank2Time >= interval && tank2CannotShoot == true) {
      tank2CannotShoot = false;
      tankTwo.fire = 0;
      tank2Time = millis();
    }


    // FIRING // FIRING // FIRING //

    tankOne.render();
    tankTwo.render();

    tankOne.outOfBounds();
    tankTwo.outOfBounds();

    for (Barrier aBarrier : barrierList) {
      aBarrier.render();
      aBarrier.playerCollide(tankOne);
      aBarrier.playerCollide(tankTwo);
    }

    if (renderHitboxes == true) {
      tankOne.renderHitbox();
      tankTwo.renderHitbox();
    }

    // EXTRAS // EXTRAS // EXTRAS //

    if (tankOne.canMove == false) {

      if (explode.isPlaying() == false) {
        explode.play();
      }

      fill(200, 0, 0);
      circle(tankOne.x, tankOne.y, boomD);
      boomD += 5;
    }

    if (tankOne.canMove == false && boomD > 125) {
      state = 4;
    }

    if (tankTwo.canMove == false) {

      if (explode.isPlaying() == false) {
        explode.play();
      }

      fill(200, 0, 0);
      circle(tankTwo.x, tankTwo.y, boomD);
      boomD += 5;
    }

    if (tankTwo.canMove == false && boomD > 125) {
      state = 3;
    }

    // EXTRAS // EXTRAS // EXTRAS //

    // MOVEMENT // MOVEMENT // MOVEMENT //

    if (tank1L == true) {
      tankOne.rLeft();
      makeMoveNoise = true;
    }
    if (tank1R == true) {
      tankOne.rRight();
      makeMoveNoise = true;
    }
    if (tank1M == true) {
      tankOne.move();
      makeMoveNoise = true;
    }


    if (tank2L == true) {
      tankTwo.rLeft();
      makeMoveNoise = true;
    }
    if (tank2R == true) {
      tankTwo.rRight();
      makeMoveNoise = true;
    }
    if (tank2M == true) {
      tankTwo.move();
      makeMoveNoise = true;
    }

    ///////////////////////////////////////////

    if (tank1L == false && tank1R == false &&
      tank1M == false && tank2L == false &&
      tank2R == false && tank2M == false) {
      makeMoveNoise = false;
    }

    // MOVEMENT // MOVEMENT // MOVEMENT //

    dashboard.render();

    break;

  case 3:

    textAlign(CENTER, CENTER);

    textSize(125);
    fill(tankOne.c1);
    text("Player One wins!", width/2, height/2 - 70, width, height);

    fill(200);
    textSize(40);
    text("Click anywhere to start again", width/2, height/2 + 50, width, height);
    
    idle.pause();
    
    tank1L = false;
    tank1R = false;
    tank1M = false;
    tank1Shoot = false;
    
    tank2L = false;
    tank2R = false;
    tank2M = false;
    tank2Shoot = false;
    
    setup();

    break;

  case 4:

    textAlign(CENTER, CENTER);

    textSize(125);
    fill(tankTwo.c1);
    text("Player Two wins!", width/2, height/2 - 70, width, height);

    fill(200);
    textSize(40);
    text("Click anywhere to start again", width/2, height/2 + 50, width, height);
    
    idle.pause();
    
    tank1L = false;
    tank1R = false;
    tank1M = false;
    tank1Shoot = false;
    
    tank2L = false;
    tank2R = false;
    tank2M = false;
    tank2Shoot = false;

    setup();

    break;
    
  }
}

// INPUTS // INPUTS // INPUTS //

void keyPressed() {


  if (key == 'a' && state == 2) {
    tank1L = true;
  }
  if (key == 'd' && state == 2) {
    tank1R = true;
  }
  if (key == 'w' && state == 2) {
    tank1M = true;
  }

  if (key == 's' && state == 2 && tankOne.canMove == true) {
    tank1Shoot = true;
  }

  if (key == ' ' && devMode == true && state == 2) {
    renderHitboxes = !renderHitboxes;
  }

  if (key == ' ' && state == 1) {
    state = 2;
  }

  if (key == 'l' && devMode == true) {

    state ++;

    if (state > 4) {
      state = 0;
    }
  }

  if (key == 'p' && devMode == true) {
    map ++;
  }


  if (key == CODED) {

    if (keyCode == LEFT && state == 2) {
      tank2L = true;
    }
    if (keyCode == RIGHT && state == 2) {
      tank2R = true;
    }
    if (keyCode == UP && state == 2) {
      tank2M = true;
    }
    if (keyCode == DOWN && state == 2 && tankTwo.canMove == true) {
      tank2Shoot = true;
    }
  }
}

void keyReleased() {
  if (key == 'a' && state == 2) {
    tank1L = false;
  }
  if (key == 'd' && state == 2) {
    tank1R = false;
  }
  if (key == 'w' && state == 2) {
    tank1M = false;
  }
  if (key == 's' && state == 2) {
    tank1Shoot = false;
  }

  if (key == CODED) {

    if (keyCode == LEFT && state == 2) {
      tank2L = false;
    }
    if (keyCode == RIGHT && state == 2) {
      tank2R = false;
    }
    if (keyCode == UP && state == 2) {
      tank2M = false;
    }
    if (keyCode == DOWN && state == 2) {
      tank2Shoot = false;
    }
  }
}

void mousePressed() {

  if (state == 1) {
    map ++;
  }

  if (state == 0 || state == 3 || state == 4) {
    state = 1;
  }
}

// INPUTS // INPUTS // INPUTS //
