LitterDay[] observations;

color pink; // pink represents plastic with each petal showing a piece per day
color purple; // purple represents paper/cardboard 
color blue; //blue represents cans
color white; // white represents any other litter that didnt fit into these categories

void setup() {
  size(800, 550); 
  smooth();

  pink = color(230, 150, 150); //RGB 
  purple = color(200, 115, 200);
  blue = color(150, 150, 250);
  white = color(250, 250, 250);

  observations = new LitterDay[] {
    // Week 1
    new LitterDay(1, "Monday",    5, 3, 2, 1), // goes in order
    new LitterDay(1, "Tuesday",   7, 4, 2, 2), // plastic, paper, cans other
    new LitterDay(1, "Wednesday", 4, 2, 1, 1),
    new LitterDay(1, "Thursday",  8, 5, 3, 2),
    new LitterDay(1, "Friday",    6, 3, 4, 1),
    new LitterDay(1, "Saturday", 10, 6, 5, 3),
    new LitterDay(1, "Sunday",    7, 4, 3, 2),

    // Week 2
    new LitterDay(2, "Monday",    4, 3, 3, 2),
    new LitterDay(2, "Tuesday",   5, 4, 3, 1),
    new LitterDay(2, "Wednesday", 7, 3, 2, 2),
    new LitterDay(2, "Thursday",  9, 4, 3, 2),
    new LitterDay(2, "Friday",    8, 4, 2, 2),
    new LitterDay(2, "Saturday", 11, 7, 4, 3),
    new LitterDay(2, "Sunday",    8, 5, 3, 1),

    // Week 3
    new LitterDay(3, "Monday",    4, 3, 2, 1),
    new LitterDay(3, "Tuesday",   6, 5, 1, 2),
    new LitterDay(3, "Wednesday", 5, 2, 2, 1),
    new LitterDay(3, "Thursday",  7, 4, 4, 2),
    new LitterDay(3, "Friday",    9, 3, 3, 2),
    new LitterDay(3, "Saturday", 12, 8, 6, 3),
    new LitterDay(3, "Sunday",    9, 5, 4, 2),

    // Week 4
    new LitterDay(4, "Monday",    7, 4, 1, 2),
    new LitterDay(4, "Tuesday",   8, 3, 3, 1),
    new LitterDay(4, "Wednesday", 6, 4, 2, 1),
    new LitterDay(4, "Thursday", 10, 6, 3, 2),
    new LitterDay(4, "Friday",    7, 5, 4, 1),
    new LitterDay(4, "Saturday", 13, 9, 5, 4),
    new LitterDay(4, "Sunday",   10, 6, 3, 2),

    // Week 5
    new LitterDay(5, "Monday",    5, 2, 3, 1),
    new LitterDay(5, "Tuesday",   7, 4, 2, 2),
    new LitterDay(5, "Wednesday", 6, 3, 1, 1),
    new LitterDay(5, "Thursday",  9, 5, 4, 2),
    new LitterDay(5, "Friday",    8, 4, 3, 2),
    new LitterDay(5, "Saturday", 11, 7, 6, 1),
    new LitterDay(5, "Sunday",   11, 5, 4, 3)
  };
} // in total there are 592 recorded data item (592 petals)
  // 140 category counts 
  // days observed 

void draw() {
  drawBackground();

  //five garden rows one for each week
  for (int week = 0; week < 5; week++) { //makes sure loop runs 5 times (5 weeks)
    float groundY = 124 + week * 92; //position of ground for each bed
    drawGardenBed(groundY);
  }

  //each day has four flowers with varying petal amounts
  for (int i = 0; i < observations.length; i++) {
    int weekIndex = i / 7;
    int dayIndex = i % 7;

    float groundY = 124 + weekIndex * 92;
    float dayCenterX = 56 + dayIndex * 112; //horizontol positioning

    observations[i].display(dayCenterX, groundY, weekIndex, dayIndex);
  }
}
//sky
void drawBackground() {
  background(215, 232, 246);

  // sun
  noStroke(); //no sun outline
  fill(255, 225, 150);
  ellipse(730, 65, 100, 100);

  // Grass at the bottom
  fill(177, 211, 161);
  rect(0, 500, width, 85);
}

void drawGardenBed(float groundY) {
  noStroke();
  fill(183, 207, 146);
  rect(0, groundY, width, 8);

  fill(140, 180, 120);
  rect(0, groundY + 8, width, 4);

  // small blades of grass
  stroke(115, 160, 105);
  strokeWeight(1.5);

  for (int x = 10; x < width; x += 38) { //loop keeps going until its more than 800
    line(x, groundY + 1, x - 3, groundY - 5);
    line(x + 5, groundY + 1, x + 8, groundY - 4);
  }

  noStroke();
}

// each petal represents one litter item
// the flowers move a little
void drawFlower(float x, float groundY, int petalCount,
                color petalColor, float stemHeight, float phase) {
  float sway = sin(frameCount * 0.035 + phase) * 0.035;

  pushMatrix();
  translate(x, groundY);
  rotate(sway);

  // Stem
  stroke(75, 125, 80);
  strokeWeight(2);
  line(0, 0, 0, -stemHeight);

  // Leaves
  noStroke();
  fill(90, 155, 95);
  ellipse(-4, -stemHeight * 0.40, 8, 4);
  ellipse(4, -stemHeight * 0.65, 8, 4);

  // Flower petals
  pushMatrix();
  translate(0, -stemHeight);
  noStroke();
  fill(petalColor);

  for (int i = 0; i < petalCount; i++) {
    float angle = TWO_PI * i / petalCount;

    pushMatrix();
    rotate(angle);
    ellipse(0, -8, 5, 9);
    popMatrix();
  }

  // Flower centre
  stroke(115, 115, 105);
  strokeWeight(0.7);
  fill(255, 220, 120);
  ellipse(0, 0, 6, 6);

  popMatrix();
  popMatrix();
}

// one object stores one day's litter counts
class LitterDay {
  int week;
  String day;
  int plastic;
  int paper;
  int cans;
  int other;

  LitterDay(int week, String day, int plastic, int paper,
            int cans, int other) {
    this.week = week;
    this.day = day;
    this.plastic = plastic;
    this.paper = paper;
    this.cans = cans;
    this.other = other;
  }

  void display(float centerX, float groundY, int weekIndex, int dayIndex) {
    // order and heights pink tallest then purple then blue then white
    // each flower gets a slightly different sway timing
    float phase = weekIndex * 1.1 + dayIndex * 0.7;

    drawFlower(centerX - 33, groundY, plastic, pink, 52, phase);
    drawFlower(centerX - 11, groundY, paper, purple, 43, phase + 1.0);
    drawFlower(centerX + 11, groundY, cans, blue, 34, phase + 2.0);
    drawFlower(centerX + 33, groundY, other, white, 25, phase + 3.0);
  }
}
