//link video  https://www.youtube.com/watch?v=Sa4tMgkMEgg&t=3s



PImage imagentp;

int t = 50;
int s = 32;
int g = 5;

int estadoBlancos = 0;
int estadoNegros = 0;
int colorChiquitos = 0;

float angulo = 0;
float moverX = 0;
float moverY = 0;

void setup() {
  size(800, 400);
  imagentp = loadImage("imagentp.jpg");
}

void draw() {
  background(255);

  image(imagentp, 0, 0, 400, 400);

  pushMatrix();
  translate(400, 0);
  dibujarObra(0, 0);
  popMatrix();

  stroke(120);
  strokeWeight(1);
  line(400, 0, 400, 400);
}

void dibujarObra(int inicioX, int inicioY) {
  noStroke();

  for (int fila = 0; fila < 8; fila++) {
    for (int col = 0; col < 8; col++) {

      if ((fila + col) % 2 == 0) {
        if (estadoBlancos == 0) fill(255);
        else if (estadoBlancos == 1) fill(0, 150, 255);
        else if (estadoBlancos == 2) fill(0, 255, 120);
        else fill(255, 255, 0);
      } else {
        if (estadoNegros == 0) fill(0);
        else if (estadoNegros == 1) fill(255, 80, 80);
        else if (estadoNegros == 2) fill(255, 140, 0);
        else fill(180, 0, 255);
      }

      rect(inicioX + col * t, inicioY + fila * t, t, t);
    }
  }

  for (int fila = 0; fila < 5; fila++) {
    for (int col = 0; col < 4; col++) {

      int x = inicioX + 38 + col * 100;
      int y = inicioY - 12 + fila * 100;

      float d = dist(mouseX, mouseY, 400 + x, y);
      float cambio = calcularCambio(d);

      pushMatrix();
      translate(x + moverX, y + moverY);
      rotate(angulo);

      fill(0);
      noStroke();
      rect(s, 0, g, s + g);
      rect(0, s, s + g, g);

      if (colorChiquitos == 0) fill(255);
      else if (colorChiquitos == 1) fill(0, 255, 255);
      else if (colorChiquitos == 2) fill(255, 120, 200);
      else fill(120, 255, 80);

      rect(0, 0, s + cambio, s + cambio);

      popMatrix();
    }
  }
}

float calcularCambio(float distancia) {
  return map(distancia, 0, 500, 5, 0);
}

void mousePressed() {

  if (mouseButton == RIGHT) {
    reiniciar();
    return;
  }

  if (mouseX > 400) {

    int col = int((mouseX - 400) / t);
    int fila = int(mouseY / t);

    if ((fila + col) % 2 == 0) {
      estadoBlancos++;

      if (estadoBlancos > 3) {
        estadoBlancos = 0;
      }

      colorChiquitos++;

      if (colorChiquitos > 3) {
        colorChiquitos = 0;
      }

      s = int(random(28, 38));

    } else {
      estadoNegros++;

      if (estadoNegros > 3) {
        estadoNegros = 0;
      }
    }
  }
}

void mouseMoved() {
  moverX = map(mouseX, 0, width, -4, 4);
  moverY = map(mouseY, 0, height, -4, 4);
  angulo = map(mouseY, 0, height, -0.03, 0.03);
}

void reiniciar() {
  t = 50;
  s = 32;
  g = 5;

  estadoBlancos = 0;
  estadoNegros = 0;
  colorChiquitos = 0;

  angulo = 0;
  moverX = 0;
  moverY = 0;
}
