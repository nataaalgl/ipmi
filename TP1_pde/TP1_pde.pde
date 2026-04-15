
PImage img;

void setup() {
  size(800, 400);
  img = loadImage("matrimonio.jpg"); 
}

  void draw(){
    background(200);
    image(img, 0, 0, 400, 400);
    
    pushMatrix();
   translate(400, 0);
   
   
// fondo
  fill(180, 140, 100);
  rect(0, 0, 400, 400);

  // ventana
  fill(210, 230, 245);
  rect(20, 60, 90, 200);
  stroke(120);
  line(65, 60, 65, 260);
  line(20, 160, 110, 160);
  noStroke();

  // pared roja
  fill(150, 40, 40);
  rect(260, 160, 120, 180);
  fill(170, 60, 60);
  rect(260, 160, 120, 40);

  // lámpara
  stroke(120);
  line(200, 0, 200, 90);
  noStroke();
  fill(200, 180, 80);
  ellipse(200, 110, 90, 35);

  // espejo
  fill(120, 80, 40);
  ellipse(200, 200, 80, 80);
  fill(90, 110, 130);
  ellipse(200, 200, 45, 45);

  // esposo
  fill(40, 40, 50);
  beginShape();
  vertex(110, 170);
  vertex(170, 170);
  vertex(190, 350);
  vertex(90, 350);
  endShape(CLOSE);

  // cabeza
  fill(220, 200, 180);
  ellipse(140, 130, 50, 60);

  // sombrero
  fill(20);
  ellipse(140, 100, 110, 30);
  rect(115, 60, 50, 45);

  // piernas
  fill(30);
  rect(115, 350, 15, 40);
  rect(150, 350, 15, 40);

  // zapatos
  fill(20);
  ellipse(122, 392, 25, 10);
  ellipse(157, 392, 25, 10);

  // brazos y manos 
  stroke(220, 200, 180);
  strokeWeight(8);
  line(165, 220, 230, 235); 

  strokeWeight(3);
  fill(220, 200, 180);
  ellipse(240, 240, 20, 15); 
  line(240, 235, 250, 230);
  line(240, 240, 252, 240);
  line(240, 245, 250, 250);

  strokeWeight(8);
  line(135, 200, 110, 170); 

  strokeWeight(3);
  ellipse(105, 165, 18, 14);
  line(105, 160, 95, 150);
  line(105, 165, 92, 165);
  line(105, 170, 95, 180);
  noStroke();

  // esposa
  fill(30, 130, 50);
  beginShape();
  vertex(260, 180);
  vertex(360, 180);
  vertex(390, 380);
  vertex(230, 380);
  endShape(CLOSE);

  // vestido
  fill(40, 150, 60);
  triangle(260, 180, 300, 380, 230, 380);
  triangle(360, 180, 390, 380, 320, 380);

  fill(60, 150, 80);
  rect(280, 170, 70, 50);

  fill(230, 210, 190);
  rect(305, 150, 15, 20);
  ellipse(315, 130, 42, 55);

  // pelo
  fill(120, 80, 40);
  ellipse(315, 120, 45, 35);

  // velo
  fill(245, 245, 245, 200);
  ellipse(315, 125, 80, 60);

  // brazos y manos 
  stroke(230, 210, 190);
  strokeWeight(8);
  line(300, 230, 260, 240);

  strokeWeight(3);
  fill(230, 210, 190);
  ellipse(255, 240, 18, 14);
  line(255, 235, 245, 230);
  line(255, 240, 243, 240);
  line(255, 245, 245, 250);

  strokeWeight(6);
  line(300, 220, 330, 230);
  noStroke();

  // Perro
  fill(130, 90, 50);
  ellipse(240, 350, 65, 40); 
  ellipse(210, 335, 35, 30);

  ellipse(200, 320, 15, 20);
  ellipse(220, 320, 15, 20);

  fill(160, 120, 80);
  ellipse(210, 345, 20, 12);
 
  fill(0);
  ellipse(210, 345, 5, 5);
  ellipse(205, 335, 4, 4);
  ellipse(215, 335, 4, 4);
  

textSize(30);
  text((mouseX - 400) + "-" + mouseY, mouseX - 400, mouseY);
  
  noStroke();

  popMatrix();
}
