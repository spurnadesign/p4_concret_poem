import processing.pdf.*;
boolean record;
PFont myfont;
String o = "bip bip";

void setup() {

  size(595, 879);
  frameRate(2);
  myfont = createFont("B.S.-Mono-Regular.otf", 10);
}

void draw() {
  if (record) {
    beginRecord(PDF,"entrega-####.pdf");
  }

  background(255);
  fill(0);
  textFont(myfont);
  cua(int(random(10, 100)), int(random(height - 100)));
  rueda(int(random(height - 100)), int(random (width-200)));
  otro(100);

  //letra b
  for (float y = height-100; y > 50; y /= 1.1) {
    for (float x = 3; x < width-50; x = x * 1.2) {
      text(o.charAt(0), x + 50 + random(-10, 15), y + random(-5, 20));
    }
  }
  //letra i
  for (float y = height-100; y > 200; y /= 1.1) {
    for (float x = 30; x < width-50; x = x * 1.05) {
      text(o.charAt(1), x + 10 + random(-5, 5), y + random(-5, 20));
    }
  }
        if (record) {
    endRecord();
    record = false;
  }
}

//Letra p
void cua (int inici_y, int fi_y) {
  for (int y3 = inici_y; y3 < height - fi_y; y3 += 6) {
    for (int x3 = 400; x3 < width - 100; x3 += 10) {
      float vibraX = random(-3, 3);
      float vibraY = random(-3, 3);
      text(o.charAt(2), x3 + 10 + vibraX, y3 + 50 + vibraY);
    }
  }
}

//letra b
void rueda(int inici_x, int fi_x) {
  for (int g=0; g<360; g=g+5) {
    for (int x =inici_x; x < width - fi_x; x +=100) {
      push();
      translate(x + random(-20, 10), height-100+ random(-10, 10));
      rotate(radians(g + frameCount*5));
      text(o.charAt(0), 50, 0);
      pop();
    }
  }
}

//letra i2
void otro(int fi_y) {
  int inici_y = int(random(0, height - fi_y));
  for (int y3 = inici_y; y3 < height - fi_y; y3 += 6) {
    for (int x3 = 300; x3 < width - 100; x3 += 50) {
      float vibraX = random(-3, 3);
      float vibraY = random(-3, 3);
      text(o.charAt(2), x3 + 10 + vibraX, y3 + 50 + vibraY);
    }
  }
}


  void mousePressed() {
  record = true;
}
