// Dear Data 100 - everything I eat and drink
// Each circle is one thing I ate or drank.
// They're grouped by week, weekdays or weekend, and time of day.

ArrayList<Meal> meals;

// 18 boxes: 6 rows (week 1 weekdays, week 1 weekend, week 2 weekdays...)
// and 3 columns (morning, afternoon, evening). box number = row * 3 + column
int[] count = new int[18];      // how many things are in each box so far
float[] spent = new float[18];  // how much I spent in each box
float[] days = new float[6];    // how many days each row covers, for the averages

void setup() {
  size(1000, 700);

  meals = new ArrayList<Meal>();

  String[] lines = loadStrings("meals.csv");

  int day = -1;          // goes up by 1 every new date. 19/10 was a Monday, so day 0 is a Monday
  String lastDate = "";  // the date on the line before

  // start at 1 so we skip the header row
  for (int i = 1; i < lines.length; i++) {
    String[] tokens = split(lines[i], ',');

    String date = tokens[0];
    String time = tokens[1];
    String place = tokens[2];
    String kind = tokens[3];
    float cost = float(tokens[4]);

    // new date? count a new day
    boolean newDay = !date.equals(lastDate);
    if (newDay) {
      day = day + 1;
      lastDate = date;
    }

    // which row: each week has a weekdays row, then a weekend row
    // days 5 and 6 of each week are Saturday and Sunday
    int week = day / 7;
    int row = week * 2;
    if (day % 7 >= 5) {
      row = row + 1;
    }

    if (newDay) {
      days[row] = days[row] + 1;
    }

    // which column: the hour is the bit of the time before the :
    int hour = int(split(time, ':')[0]);
    int col = 0;            // morning
    if (hour >= 12) {
      col = 1;              // afternoon
    }
    if (hour >= 17) {
      col = 2;              // evening
    }

    int box = row * 3 + col;

    // 8 circles to a line, then start a new line
    float x = boxX(col) + 20 + (count[box] % 8) * 32;
    float y = boxY(row) + 22 + (count[box] / 8) * 32;

    meals.add(new Meal(date, place, kind, cost, x, y));

    count[box] = count[box] + 1;
    spent[box] = spent[box] + cost;
  }
}

void draw() {
  background(245, 243, 238);

  drawKey();
  drawBoxes();

  for (int i = 0; i < meals.size(); i++) {
    meals.get(i).draw();
  }
}

// left edge of a box: column 0 is morning, 1 is afternoon, 2 is evening
float boxX(int col) {
  return 140 + col * 285;
}

// top edge of a box: each week takes 200 pixels, weekdays first, then the weekend
float boxY(int row) {
  int week = row / 2;
  float y = 85 + week * 200;
  if (row % 2 == 1) {
    y = y + 130;
  }
  return y;
}

// weekday boxes hold more, so they're taller
float boxHeight(int row) {
  if (row % 2 == 1) {
    return 65;
  }
  return 125;
}

// the titles, the boxes and the average a day in each one
void drawBoxes() {
  textSize(14);
  noStroke();
  fill(60);
  text("morning", boxX(0), 75);
  text("afternoon", boxX(1), 75);
  text("evening", boxX(2), 75);

  for (int row = 0; row < 6; row++) {
    int week = row / 2 + 1;
    noStroke();
    fill(60);
    if (row % 2 == 0) {
      text("Week " + week + " weekdays", 10, boxY(row) + 25);
    } else {
      text("Week " + week + " weekend", 10, boxY(row) + 25);
    }

    for (int col = 0; col < 3; col++) {
      int box = row * 3 + col;

      noFill();
      stroke(215);
      rect(boxX(col), boxY(row), 275, boxHeight(row));

      float perDay = count[box] / days[row];
      float spentPerDay = spent[box] / days[row];
      noStroke();
      fill(110);
      text(round(perDay * 10) / 10.0 + " a day,  £" + round(spentPerDay) + " a day",
           boxX(col) + 8, boxY(row) + boxHeight(row) - 8);
    }
  }
}

// the key along the top, so people know what the colours mean
void drawKey() {
  noStroke();
  textSize(14);

  fill(100, 170, 110);
  circle(150, 30, 14);
  fill(215, 95, 85);
  circle(280, 30, 14);
  fill(90, 145, 200);
  circle(410, 30, 14);

  fill(60);
  text("I cooked it", 165, 35);
  text("I bought it", 295, 35);
  text("family made it", 425, 35);
  text("bigger circle = cost more", 580, 35);
}
