class Dashboard {

  Dashboard() {
  }

  void render() {

    rectMode(CENTER);

    fill(55);
    rect(width - 100, height/2, 200, height);

    fill(125);
    rect(width - 100, height/4, 150, 75);
    rect(width - 100, height - height/4, 150, 75);

    textAlign(CENTER, CENTER);

    if (tank1Shoot == false && tank1CannotShoot == false) {
      textSize(30);
      fill(tankOne.c1);
      text("Ready!", width - 100, height/4, 150, 75);
    }

    if (tank2Shoot == false && tank2CannotShoot == false) {
      textSize(30);
      fill(tankTwo.c1);
      text("Ready!", width - 100, height - height/4, 150, 75);
    }

    if (tank1Shoot == true || tank1CannotShoot == true) {
      textSize(30);
      fill(tankOne.c1);
      text("Loading...", width - 100, height/4, 150, 75);
    }
    
    if (tank2Shoot == true || tank2CannotShoot == true) {
      textSize(30);
      fill(tankTwo.c1);
      text("Loading...", width - 100, height - height/4, 150, 75);
    }
  }
}
