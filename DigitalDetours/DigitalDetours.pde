  Table data;
  PhoneSession[] sessions;
  
  void setup() {
    size(900, 710);
  
    data = loadTable("observations.csv", "header");
  
    if (data == null) {
      println("Could not load observations.csv from the data folder.");
      exit();
      return;
    }
  
    println("Number of observations: " + data.getRowCount());
  
    sessions = new PhoneSession[data.getRowCount()];
  
    for (int i = 0; i < data.getRowCount(); i++) {
      TableRow row = data.findRow(str(i + 1), "id");
      if (row == null) {
    println("Missing observation ID " + (i + 1));
    exit();
    return;
  }
  
      int id = row.getInt("id");
      int minutes = row.getInt("minutes");
      String startApp = row.getString("start_app");
      String endApp = row.getString("end_app");
      String detour = row.getString("detour");
      String category = row.getString("intended");
  
      sessions[i] = new PhoneSession(
        id, minutes, startApp, endApp, detour, category
      );
    }
  }
  
  void draw() {
    background(255);
  
    fill(0);
    textAlign(CENTER);
    textSize(28);
    text("Digital Detours", width / 2, 38);
  
    textSize(14);
    text("Each shape represents one phone-use observation",
        width / 2, 65);
  
    fill(220, 65, 65);
    ellipse(320, 93, 14, 14);
    fill(0);
    text("Detour", 375, 98);
  
    fill(60, 165, 90);
    ellipse(480, 93, 14, 14);
    fill(0);
    text("No detour", 558, 98);
    fill(100);
  noStroke();
  
    ellipse(120, 122, 14, 14);
    rectMode(CENTER);
    rect(370, 122, 14, 14);
    triangle(620, 115, 613, 129, 627, 129);
  
    fill(0);
    textSize(12);
    text("Entertainment", 185, 126);
    text("Information", 425, 126);
    text("Communication", 690, 126);
    
    fill(0);
    text("Duration:", 210, 158);

    fill(100);
    ellipse(300, 154, getCircleSize(10), getCircleSize(10));
    ellipse(450, 154, getCircleSize(60), getCircleSize(60));
    ellipse(600, 154, getCircleSize(120), getCircleSize(120));

    fill(0);
    text("10 min", 350, 158);
    text("60 min", 500, 158);
    text("120 min", 660, 158);    
    
    int detourCount = 0;
  int totalMinutes = 0;
  
  for (int i = 0; i < sessions.length; i++) {
    totalMinutes += sessions[i].minutes;
  
    if (sessions[i].detour.equals("yes")) {
      detourCount++;
    }
  }
  
    fill(240);
    noStroke();
    rectMode(CORNER);
    rect(20, 650, 860, 45, 10);
  
    fill(0);
    textAlign(CENTER);
    textSize(14);
  
    text("Observations: " + sessions.length, 130, 677);
    text("Detours: " + detourCount, 330, 677);
    text("No detours: " + (sessions.length - detourCount), 530, 677);
    text("Total minutes: " + totalMinutes, 750, 677);
  
    for (int i = 0; i < sessions.length; i++) {
      float x = 45 + (i % 10) * 90;
      float y = 185 + (i / 10) * 48;
  
      sessions[i].display(x, y);
    }
  }
  
  float getCircleSize(int minutes) {
    return map(minutes, 0, 120, 8, 25);
}
  
  class PhoneSession {
    int id;
    int minutes;
    String startApp;
    String endApp;
    String detour;
    String category;
  
    PhoneSession(int id, int minutes,
                 String startApp, String endApp,
                 String detour, String category) {
      this.id = id;
      this.minutes = minutes;
      this.startApp = startApp;
      this.endApp = endApp;
      this.detour = detour;
      this.category = category;
    }
  
    void display(float x, float y) {
    if (detour.equals("yes")) {
      fill(220, 65, 65);
    } else {
      fill(60, 165, 90);
    }
  
    noStroke();
  
    float circleSize = getCircleSize(minutes);
  
    if (category.equals("entertainment")) {
      ellipse(x, y, circleSize, circleSize);
    } else if (category.equals("information")) {
      rectMode(CENTER);
      rect(x, y, circleSize, circleSize);
    } else if (category.equals("communication")) {
      triangle(
        x, y - circleSize / 2,
        x - circleSize / 2, y + circleSize / 2,
        x + circleSize / 2, y + circleSize / 2
      );
    } else {
      ellipse(x, y, circleSize, circleSize);
    }
  
    fill(0);
    textAlign(CENTER);
    textSize(10);
    text("ID " + id, x, y + 23);
  }
  }
