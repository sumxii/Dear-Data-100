
Bag[] bags = new Bag[100];

void setup() {
  size(900, 650);

  String[] lines = loadStrings("data.csv");

  for (int i = 0; i < 100; i++) {
    String[] parts = split(lines[i + 1], ',');
    bags[i] = new Bag(parts[1], parts[3], parts[4], parts[6]);
  }

  noLoop();
}

void draw() {
  // Plain cream background
  background(245, 239, 225);
  randomSeed(7);

  float centreX = 450;

  // Handle shadow
  noFill();
  stroke(100, 70, 50, 50);
  strokeWeight(24);
  arc(centreX, 265, 240, 230, PI, TWO_PI);

  // Handle base
  stroke(135, 100, 70);
  strokeWeight(12);
  arc(centreX, 265, 240, 230, PI, TWO_PI);

  // Inner handle detail
  stroke(230, 210, 180);
  strokeWeight(2);
  arc(centreX, 265, 240, 230, PI, TWO_PI);

  // Arrange all 100 data observations
  for (int i = 0; i < 100; i++) {

    float x, y;

    if (i < 18) {

      // First 18 observations create the handle
      float angle = map(i, 0, 17, PI, TWO_PI);

      x = centreX + cos(angle) * 115;
      y = 265 + sin(angle) * 110;

      x += random(-7, 7);
      y += random(-7, 7);

    } else {

      // Remaining observations form the bag
      y = random(290, 480);

      float position = map(y, 290, 480, 0, 1);

      // Organic widening towards the bottom
      float halfWidth = lerp(125, 180, position);

      x = centreX + random(-halfWidth, halfWidth);
    }

    bags[i].display(x, y);
  }

  // Abstract handbag silhouette
  noFill();
  stroke(115, 80, 55, 180);
  strokeWeight(3);

  beginShape();
  vertex(320, 285);
  bezierVertex(295, 345, 275, 430, 310, 485);
  bezierVertex(350, 520, 550, 520, 590, 485);
  bezierVertex(625, 430, 605, 345, 580, 285);
  endShape();

  // Decorative stitching
  stroke(135, 100, 65, 150);
  strokeWeight(1.5);

  for (int i = 0; i < 18; i++) {
    float y = 320 + i * 8;
    line(330, y, 340, y + 3);
    line(560, y, 570, y + 3);
  }

  // Central abstract clasp
  pushMatrix();
  translate(450, 300);
  rotate(PI / 4);

  fill(145, 105, 65);
  noStroke();
  rectMode(CENTER);
  rect(0, 0, 24, 24, 4);

  fill(240, 220, 180);
  rect(0, 0, 10, 10, 2);

  popMatrix();
}


// BAG CLASS

class Bag {

  String type, bagSize, colour, location;

  Bag(String t, String s, String c, String l) {
    type = t;
    bagSize = s;
    colour = c;
    location = l;
  }

  // Size represents the original bag size
  float getSize() {
    if (bagSize.equals("S")) return 0.7;
    if (bagSize.equals("M")) return 1.0;
    return 1.35;
  }

  // Each observation has its own colour
  color getColour() {

    if (colour.equals("Black")) return color(35, 32, 32);
    if (colour.equals("Brown")) return color(125, 75, 40);
    if (colour.equals("Blue")) return color(65, 105, 145);
    if (colour.equals("Burgundy")) return color(120, 35, 55);
    if (colour.equals("Cream")) return color(245, 225, 185);

    return color(180, 145, 105);
  }

  // Display each data observation
  void display(float x, float y) {

    pushMatrix();

    translate(x, y);

    // Location influences rotation
    int locationCode = abs(location.hashCode() % 1000);
    float locationAngle = map(locationCode, 0, 999, -0.35, 0.35);

    rotate(locationAngle + random(-0.15, 0.15));

    float s = getSize();

    // Transparency creates a layered effect
    fill(getColour(), 185);
    noStroke();

    // Different shapes represent different bag types
    if (type.equals("H")) {

      // Handbags become organic circular shapes
      ellipse(0, 0, 25 * s, 33 * s);

      noFill();
      stroke(getColour(), 210);
      strokeWeight(2);
      ellipse(0, 0, 13 * s, 19 * s);

    } else {

      // Backpacks become abstract geometric shapes
      beginShape();
      vertex(-13 * s, -13 * s);
      vertex(10 * s, -17 * s);
      vertex(17 * s, 5 * s);
      vertex(5 * s, 16 * s);
      vertex(-16 * s, 10 * s);
      endShape(CLOSE);

      noFill();
      stroke(getColour(), 220);
      strokeWeight(1.5);

      beginShape();
      vertex(-7 * s, -7 * s);
      vertex(6 * s, -10 * s);
      vertex(10 * s, 5 * s);
      vertex(-7 * s, 7 * s);
      endShape(CLOSE);
    }

    // Small decorative data detail
    noStroke();
    fill(245, 220, 180, 180);
    circle(0, 0, 3 * s);

    popMatrix();
  }
}
