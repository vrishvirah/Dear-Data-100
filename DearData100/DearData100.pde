// Gym lift tracker: 8 spokes, 10 stepping stones on each
// Classes: Spoke (tab "fish") and LiftDot (tab "fish 2")
// Data runs up to October 2026

// Spokes go clockwise, starting from the top
String[] names = {"Tricep pushdown", "Deadlift", "Seated row", "Chest press",
                  "Hyperextension", "Leg extension", "Leg curl", "Squat"};

int[] maxKg = {50, 150, 100, 100, 150, 120, 120, 90};

// 0 = perfectly even spacing, 1 = spacing based fully on weight
float blend = 0.5;

// One row per spoke, lightest to heaviest
float[][] weights = {
  {12.5, 15, 17.5, 20, 22.5, 25, 27.5, 30, 32.9, 35.7},
  {40, 50, 60, 70, 75, 80, 90, 100, 110, 120},
  {32, 40, 45, 47.5, 52, 54.3, 55, 59, 60, 66},
  {39, 40, 45, 50, 52, 55, 59, 60, 60, 61},
  {25, 32.5, 40, 45, 55, 65, 75, 85, 90, 95},
  {45, 55, 60, 70, 75.3, 86, 93, 100, 104.6, 110},
  {30, 35, 45, 50, 52, 55, 59, 60, 66, 73},
  {20, 30, 40, 50, 55, 60, 70, 80, 80, 80}
};

// Dates match the weights above, position by position
String[][] dates = {
  {"26 Mar 25","10 Mar 25","26 Mar 25","12 Apr 25","4 Apr 25","2 May 25","19 Jul 25","24 Jul 25","3 Apr 26","11 Apr 26"},
  {"14 Oct 25","14 Oct 25","14 Oct 25","14 Oct 25","20 Nov 25","22 Oct 25","29 Nov 25","7 Nov 25","9 Apr 26","29 Mar 26"},
  {"24 Mar 25","29 Mar 25","3 Nov 25","25 Nov 25","6 Dec 25","20 Dec 25","4 Dec 25","26 Feb 26","29 Mar 25","12 Mar 26"},
  {"10 Nov 25","2 Dec 25","22 Dec 25","2 Dec 25","6 Mar 26","2 Dec 25","11 Apr 26","13 Dec 25","24 Jul 26","8 Aug 26"},
  {"25 Nov 25","15 Dec 25","17 Feb 26","24 Feb 26","17 Mar 26","14 Apr 26","4 May 26","16 Jun 26","22 Jun 26","8 Sep 26"},
  {"23 May 25","23 May 25","15 Jul 25","29 Jul 25","22 Dec 25","8 Feb 26","8 Mar 26","28 Feb 26","2 Jul 26","8 Aug 26"},
  {"22 May 25","9 Jul 25","1 Jun 25","17 Jul 25","20 Dec 25","17 Jul 25","6 Feb 26","22 Jul 25","6 Mar 26","9 Apr 26"},
  {"12 Oct 25","18 Nov 25","12 Oct 25","18 Nov 25","17 Feb 26","6 Jan 26","17 Mar 26","10 Mar 26","1 Apr 26","22 Sep 26"}
};

// 8 Spoke objects, each holding 10 LiftDot objects
Spoke[] spokes = new Spoke[8];

void setup() {
  size(800, 800);

  // One colour per spoke
  color[] colours = {
    color(80, 200, 255), color(255, 90, 90), color(255, 170, 50), color(250, 230, 70),
    color(110, 230, 110), color(60, 220, 200), color(180, 130, 255), color(255, 110, 200)
  };

  for (int s = 0; s < 8; s++) {
    spokes[s] = new Spoke(names[s], maxKg[s], radians(-90 + s * 45),
                          colours[s], weights[s], dates[s]);
  }
}

void draw() {
  background(20);
  textAlign(CENTER, CENTER);

  for (Spoke s : spokes) {
    s.display();
  }

  // Centre marker
  fill(255);
  textSize(16);
  text("0kg", 400, 400);

  // Find the dot closest to the mouse
  LiftDot hovered = null;
  float closest = 7;
  for (Spoke s : spokes) {
    for (LiftDot d : s.dots) {
      float gap = dist(mouseX, mouseY, d.x, d.y);
      if (gap < closest) {
        closest = gap;
        hovered = d;
      }
    }
  }

  // Enlarged dot is drawn last so it sits on top
  if (hovered != null) hovered.displayBig();
}
