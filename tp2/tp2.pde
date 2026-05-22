PImage fondo;
PImage ciudad;
PImage portada;
PImage Light;
PImage Ryuk;
PImage deathnote1;
PImage deathnote2;
PImage Limg;
PImage misa;
PImage textofondo;

PFont fuente;

float offsetX = 0;

// La ciudad
int posX = -230;
int posY = 80;
int textoCiudad = 950;

// PJ light
int lightX = 950;
int textoLightX = -700;

// PJ ryuk
int ryukX = -500;
int textoRyukX = 1000;

// libro death note
int dn1X = -350;
int dn2X = 1200;
int textoDNX = 275;
int textoDNY = 650;

// PJ L
int LX = -500;
int textoLX = 1100;

// PJ misa
int misaX = 950;
int textoMisaX = -900;

// los tiempos de cd uno
int demorapersonajes = 0;
int demoraLight = 0;
int demoraRyuk = 0;
int demoraL = 0;
int demoraDN = 0;
int demoraMisa = 0;

// cambios de cada pantlla
boolean empezar = false;
boolean cambiarPantalla = false;
boolean cambiarLight = false;
boolean cambiarRyuk = false;
boolean cambiarL = false;
boolean cambiarDN = false;
boolean cambiarMisa = false;

int escena = 1;

void setup() {

  size(920, 550);

  fondo = loadImage("fondo.jpg");
  ciudad = loadImage("ciudad.jpg");
  portada = loadImage("portada.jpg");

  Light = loadImage("Light.jpg");
  Ryuk = loadImage("Ryuk.jpg");
  deathnote1 = loadImage("deathnote1.jpg");
  deathnote2 = loadImage("deathnote2.jpg");
  Limg = loadImage("L.jpg");
  misa = loadImage("misa.jpg");

  textofondo = loadImage("textofondo.jpg");

  fuente = createFont("Times New Roman Bold", 32);
  textFont(fuente);
}

void draw() {

  background(0);

  offsetX -= 3;

  // pantalla de inicio
  if (empezar == false) {

    image(portada, 0, 0, width, height);

    fill(150, 0, 0);
    rect(340, 250, 220, 70, 20);

    fill(255);
    textSize(30);
    text("EMPEZAR", 370, 295);

    return;
  }

  // Fondo de death note
  if (offsetX <= -fondo.width) {
    offsetX = 0;
  }

  for (int x = int(offsetX) - fondo.width; x < width; x += fondo.width) {

    image(fondo, x, 0, fondo.width, height);
  }

  fill(0, 100);
  rect(0, 0, width, height);

  // escena 1 tokyo
  if (escena == 1) {

    image(ciudad, posX, posY, 420, 420);

    fill(0);
    textSize(35);
    text("Tokyo, Japon", textoCiudad + 2, 182);

    fill(180, 0, 0);
    text("Tokyo, Japon", textoCiudad, 180);

    fill(255);
    textSize(20);

    text("Death Note transcurre en Tokio, Japon, una de", textoCiudad, 230);
    text("las ciudades mas importantes del mundo, conocida", textoCiudad, 260);
    text("por su tecnologia avanzada, rascacielos y vida", textoCiudad, 290);
    text("acelerada. Durante los años 2000, la ciudad refleja", textoCiudad, 320);
    text("un aumento de crimen y conflictos sociales.", textoCiudad, 350);
    text("Este contexto es clave para la historia.", textoCiudad, 380);

    if (textoCiudad > 430 && cambiarPantalla == false) {
      textoCiudad -= 7;
    }

    if (posX < -10 && cambiarPantalla == false) {
      posX += 5;
    }

    demorapersonajes++;

    if (demorapersonajes > 270) {
      cambiarPantalla = true;
    }

    if (cambiarPantalla == true) {

      posX -= 9;
      textoCiudad += 7;

      if (posX < -600) {
        escena = 2;
      }
    }
  }

  // escena 2 light
  if (escena == 2) {

    image(Light, lightX, 70);

    fill(0);
    textSize(25);
    text("Light Yagami", textoLightX + 2, 172);

    fill(180, 0, 0);
    text("Light Yagami", textoLightX, 170);

    fill(255);
    textSize(20);

    text("Light Yagami es un estudiante con un intelecto", textoLightX, 220);
    text("excepcional que encuentra la Death Note, una libreta", textoLightX, 250);
    text("sobrenatural que le permite eliminar a cualquier", textoLightX, 280);
    text("persona cuyo nombre escriba en ella.", textoLightX, 310);

    text("Su objetivo es crear un mundo sin crimen donde", textoLightX, 350);
    text("el sea el juez absoluto bajo el nombre de Kira.", textoLightX, 380);

    text("Con el poder del cuaderno, decide quien vive", textoLightX, 420);
    text("o muere, generando un conflicto moral.", textoLightX, 450);

    if (cambiarLight == false) {

      if (lightX > 600) {
        lightX -= 6;
      }

      if (textoLightX < 70) {
        textoLightX += 10;
      }

      demoraLight++;

      if (demoraLight > 360) {
        cambiarLight = true;
      }
    }

    else {

      lightX += 10;
      textoLightX -= 10;

      if (lightX > width + 300) {
        escena = 3;
      }
    }
  }

  // escena 3 Ryuk
  if (escena == 3) {

    image(Ryuk, ryukX, 70);

    fill(0);
    textSize(35);
    text("Ryuk", textoRyukX + 2, 172);

    fill(120, 0, 170);
    text("Ryuk", textoRyukX, 170);

    fill(255);
    textSize(20);

    text("Ryuk es un Shinigami, una criatura sobrenatural", textoRyukX, 220);
    text("conocida como dios de la muerte. Proviene de un", textoRyukX, 250);
    text("mundo oscuro donde los Shinigamis utilizan las", textoRyukX, 280);
    text("Death Notes para extender su propia vida.", textoRyukX, 310);
    text("Aburrido de su existencia y buscando diversion,", textoRyukX, 350);
    text("Ryuk deja caer una Death Note en el mundo", textoRyukX, 380);
    text("humano, provocando que Light la encuentre.", textoRyukX, 410);
    text("Aunque acompaña constantemente a Light,", textoRyukX, 450);
    text("Ryuk no toma partido y solo observa.", textoRyukX, 480);

    if (cambiarRyuk == false) {

      if (ryukX < 25) {
        ryukX += 6;
      }

      if (textoRyukX > 470) {
        textoRyukX -= 6;
      }

      demoraRyuk++;

      if (demoraRyuk > 330) {
        cambiarRyuk = true;
      }
    }

    else {

      ryukX -= 10;
      textoRyukX += 10;

      if (ryukX < -700) {
        escena = 4;
      }
    }
  }

  // escena 4 la death note
  if (escena == 4) {

    image(deathnote1, dn1X, 120, 250, 320);
    image(deathnote2, dn2X, 120, 250, 320);

    fill(0);
    textSize(28);
    text("Death Note", textoDNX + 2, textoDNY + 2);

    fill(180, 0, 0);
    text("Death Note", textoDNX, textoDNY);

    fill(255);
    textSize(15);

    text("La Death Note es una libreta sobrenatural utilizada", textoDNX, textoDNY + 40);
    text("por los Shinigamis, dioses de la muerte capaces", textoDNX, textoDNY + 65);
    text("de decidir el destino de las personas.", textoDNX, textoDNY + 90);
    text("Cualquier humano cuyo nombre sea escrito en", textoDNX, textoDNY + 125);
    text("la libreta morira si el usuario conoce", textoDNX, textoDNY + 150);
    text("el rostro de la victima correctamente.", textoDNX, textoDNY + 175);
    text("La libreta tambien permite controlar detalles", textoDNX, textoDNY + 210);
    text("de la muerte antes de que ocurra.", textoDNX, textoDNY + 235);
    text("Cuando Light Yagami encuentra la Death Note,", textoDNX, textoDNY + 270);
    text("decide usar su poder para eliminar criminales", textoDNX, textoDNY + 295);
    text("y crear un nuevo mundo bajo el nombre de Kira.", textoDNX, textoDNY + 320);
    text("Sin embargo, este poder termina afectando", textoDNX, textoDNY + 355);
    text("su mente y su propia moralidad.", textoDNX, textoDNY + 380);

    if (cambiarDN == false) {

      if (dn1X < 10) {
        dn1X += 6;
      }

      if (dn2X > 660) {
        dn2X -= 6;
      }

      if (textoDNY > 110) {
        textoDNY -= 4;
      }

      demoraDN++;

      if (demoraDN > 440) {
        cambiarDN = true;
      }
    }

    else {

      dn1X -= 10;
      dn2X += 10;

      textoDNY += 8;

      if (dn1X < -500) {
        escena = 5;
      }
    }
  }

  // escena 5 L
  if (escena == 5) {

    image(Limg, LX, 70, 380, 420);

    fill(0);
    textSize(35);
    text("L", textoLX + 2, 132);

    fill(220);
    text("L", textoLX, 110);

    fill(255);
    textSize(16);

    text("L es considerado el detective mas inteligente", textoLX, 145);
    text("del mundo. Su verdadera identidad es desconocida", textoLX, 170);
    text("y trabaja ocultando siempre su rostro y nombre.", textoLX, 195);
    text("Tras las misteriosas muertes de criminales", textoLX, 230);
    text("alrededor del mundo, L inicia una investigacion", textoLX, 255);
    text("para descubrir quien se encuentra detras de Kira.", textoLX, 280);
    text("Gracias a su enorme capacidad deductiva,", textoLX, 315);
    text("L descubre rapidamente que Kira se encuentra", textoLX, 340);
    text("en Japon y comienza un peligroso enfrentamiento", textoLX, 365);
    text("intelectual contra Light Yagami.", textoLX, 390);
    text("A diferencia de otros detectives, L utiliza", textoLX, 425);
    text("metodos poco convencionales y arriesgados.", textoLX, 450);
    text("Su rivalidad con Light se convierte en uno de", textoLX, 485);
    text("los mayores conflictos psicologicos del anime.", textoLX, 510);

    if (cambiarL == false) {

      if (LX < 20) {
        LX += 6;
      }

      if (textoLX > 470 ) {
        textoLX -= 7;
      }

      demoraL++;

      if (demoraL > 400) {
        cambiarL = true;
      }
    }

    else {

      LX -= 8;
      textoLX += 8;

      if (LX < -600) {
        escena = 6;
      }
    }
  }

  // escena 6 Misa
  if (escena == 6) {

    image(misa, misaX, 60);

    fill(0);
    textSize(32);
    text("Misa Amane", textoMisaX + 2, 142);

    fill(255, 80, 120);
    text("Misa Amane", textoMisaX, 140);

    fill(255);
    textSize(16);

    text("Misa Amane es una famosa modelo e idol japonesa", textoMisaX, 180);
    text("que se convierte en la segunda Kira tras obtener", textoMisaX, 205);
    text("su propia Death Note y conocer a Light Yagami.", textoMisaX, 230);
    text("A diferencia de Light, Misa actua principalmente", textoMisaX, 265);
    text("movida por sus emociones y por el amor que siente", textoMisaX, 290);
    text("hacia el. Su personalidad es extrovertida,", textoMisaX, 315);
    text("energetica y completamente impredecible.", textoMisaX, 340);
    text("Misa tambien posee los Ojos de Shinigami,", textoMisaX, 375);
    text("un poder que le permite conocer el nombre", textoMisaX, 400);
    text("y el tiempo de vida de cualquier persona.", textoMisaX, 425);
    text("Aunque parece inocente, su participacion", textoMisaX, 460);
    text("en la historia resulta fundamental para", textoMisaX, 485);
    text("el desarrollo de los planes de Kira.", textoMisaX, 510);

    if (cambiarMisa == false) {

      if (misaX > 560) {
        misaX -= 6;
      }

      if (textoMisaX < 60) {
        textoMisaX += 8;
      }

      demoraMisa++;

      if (demoraMisa > 500) {
        cambiarMisa = true;
      }
    }

    else {

      misaX += 10;
      textoMisaX -= 10;

      if (misaX > width + 300) {
        escena = 7;
      }
    }
  }

  // escena 7 final
  if (escena == 7) {

    background(0);

    for (int x = int(offsetX) - fondo.width; x < width; x += fondo.width) {

      tint(255, 60);
      image(fondo, x, 0, fondo.width, height);
    }

    noTint();

    fill(0, 190);
    rect(0, 0, width, height);

    // titulo imagen
    tint(255, 240);
    image(textofondo, width/2 - 320, 35, 640, 170);
    noTint();

    // frase
    fill(255);
    textSize(26);

    text("El poder absoluto puede corromper", 265, 235);
    text("incluso a las personas mas inteligentes.", 245, 275);

    // linea
    stroke(180, 0, 0);
    strokeWeight(3);

    line(250, 325, 670, 325);

    noStroke();

    // creditos
    fill(220);
    textSize(20);

    text("Presentacion hecha en Processing", 320, 375);
    text("sobre el anime Death Note", 350, 410);

    // boton
    fill(0, 120);
    rect(width/2 - 142, 447, 284, 84, 28);

    fill(150, 0, 0);
    rect(width/2 - 140, 445, 280, 80, 28);

    fill(255, 35);
    rect(width/2 - 140, 445, 280, 32, 28);

    fill(255);
    textSize(28);

    text("VER NUEVAMENTE", width/2 - 135, 495);

    // detalles extra xq si
    fill(255, 18);
    textSize(34);

    text("DEATH", 60, 80);
    text("NOTE", 700, 100);

    text("KIRA", 90, 500);
    text("L", 820, 470);
  }
}

void mousePressed() {

  if (empezar == false &&
      mouseX > 340 && mouseX < 560 &&
      mouseY > 250 && mouseY < 320) {

    empezar = true;
  }

  if (escena == 7 &&
      mouseX > width/2 - 140 &&
      mouseX < width/2 + 140 &&
      mouseY > 445 &&
      mouseY < 525) {

    escena = 1;

    posX = -230;
    textoCiudad = 950;

    lightX = 950;
    textoLightX = -700;

    ryukX = -500;
    textoRyukX = 1000;

    dn1X = -350;
    dn2X = 1200;
    textoDNY = 650;

    LX = -500;
    textoLX = 1100;

    misaX = 950;
    textoMisaX = -900;

    demorapersonajes = 0;
    demoraLight = 0;
    demoraRyuk = 0;
    demoraDN = 0;
    demoraL = 0;
    demoraMisa = 0;

    cambiarPantalla = false;
    cambiarLight = false;
    cambiarRyuk = false;
    cambiarDN = false;
    cambiarL = false;
    cambiarMisa = false;

    offsetX = 0;
  }
}
