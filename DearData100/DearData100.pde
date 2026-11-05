// Biggest weight on the chart (kg)
float maxKg = 150;

// Longest spoke from the centre (pixels)
float maxRadius = 250;

void setup() {
  size(600, 600);

  // Test my method with 3 weights
  println(weightToRadius(60));   // prints 100.0
  println(weightToRadius(120));  // prints 200.0
  println(weightToRadius(150));  // prints 250.0
}

void draw() {
  background(20);   // dark background
  stroke(120);      // grey lines

  line(300, 50, 300, 550);    // up and down
  line(50, 300, 550, 300);    // left and right
  line(123, 123, 477, 477);   // diagonal one way
  line(477, 123, 123, 477);   // diagonal the other way

  // Use my method to get the deadlift distance
  float r = weightToRadius(120);

  fill(80, 200, 255);          // blue dot
  ellipse(300 + r, 300, 12, 12);  // draw on the right spoke
}

// My method: takes a weight in kg, returns a distance in pixels
float weightToRadius(float kg) {
  return map(kg, 0, maxKg, 0, maxRadius);
}