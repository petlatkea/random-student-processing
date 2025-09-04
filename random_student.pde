int centerX = 0;
int radius = 450;
float wheelRotation = 0;
float spinSpeed = 0;

boolean spinning = false;

void setup() {
  size(1400, 1000);
  createStudentList();
  centerX = width/2 - 200;
}

void draw() {
  background(128);

  // draw spin-button
  fill(200);
  strokeWeight(4);
  rect(centerX+radius+30, 30, 250, 125);
  textSize(110);
  fill(0);
  text("SPIN", centerX+radius+44, 128);

  // draw wheel
  ellipseMode(CENTER);
  fill(100, 0, 0);
  circle(centerX, height/2, radius*2);
  fill(128);
  circle(centerX, height/2, 100);

  fill(255);

  textSize(32);

  // calculate rotation for each student
  float rotateEach = (2*PI)/students.size();
  // center for rotation
  translate(centerX, height/2);

  // rotate the entire wheel;
  rotate(wheelRotation);
  for ( Student student : students) {
    rotate(rotateEach);
    // draw the background in the color of the current student
    translate(-centerX, -height/2);
    fill(student.col);
    arc(centerX, height/2, radius*2, radius*2, -rotateEach/2-PI/100, rotateEach/2-PI/100, PIE);
    translate(centerX, height/2);

    // calculate indentation to right-align name
    float indent = radius - textWidth(student.name) - 16;
    translate(indent, 0);
    // and write the name - with a 2px offset drop-shadow
    fill(0);
    text(student.name, 2, 2);
    fill(255);
    text(student.name, 0, 0);
    translate(-indent, 0);
  }

  // reset rotation for everything to draw normally
  rotate(-wheelRotation);
  translate(-centerX, -height/2);

  // draw the center "hole"
  fill(128);
  circle(centerX, height/2, 120);

  // draw "pointer"
  stroke(0);
  fill(200);
  triangle(centerX+radius-30, height/2, centerX+radius+50, height/2-20, centerX+radius+50, height/2+20);

  // rotate the entire wheel
  wheelRotation += spinSpeed;

  // spin the wheel
  if (spinning) {
    // slow down until stopped
    spinSpeed *=.985;
    if ( spinSpeed <= 0.005 ) {
      spinSpeed = 0;
      spinning = false;
      // Calculate where it stopped ...
      // not entirely reliable yet - a bit experimental
      float stoppedAt = wheelRotation + PI/50;
      println("Stopped at: " + stoppedAt);
      int full = int(stoppedAt/(2*PI));
      float remain = stoppedAt - (full*2*PI);
      println("Rotations: " + full);
      println("remain: " + remain);
      println("index: " + remain/rotateEach);
      int index = students.size()-ceil(remain/rotateEach);
      println("student@: " + students.get(index).name);
    }
  }
}

void mousePressed() {
  int x = mouseX;
  int y = mouseY;

  int rx = centerX+radius+30;
  int ry = 30;
  int rw = 250;
  int rh = 125;
  
  // check if "SPIN" button is clicked
  if (!spinning && rx < x && x < rx+rw && ry < y && y < ry+rh) {
    spinning = true;
    spinSpeed = random(PI/10, PI/2);
  }
}
