
// Comision 4 - TP 2
// Fernandez Sanabria Valentina Denise
//legajo 85135/8


int estado; 
int tiempo; 
float textoY; 
PImage foto0, foto1, foto2, foto3, foto4, foto5;
PFont mifuente;

void setup() {
  size(640, 480);
  estado = 0;
  tiempo = 0;
  textoY = 100; 

  foto0 = loadImage("foto0.jpg");
  foto1 = loadImage("foto1.jpg");
  foto2 = loadImage("foto2.jpg");
  foto3 = loadImage("foto3.jpg");
  foto4 = loadImage("foto4.jpg");
  foto5 = loadImage("foto5.jpg");

  mifuente = loadFont("ArialMT-48.vlw");
  textFont(mifuente);
}

void draw() {
  background(0);
  
  if (estado == 0) {
    dibujaPantallaInicio();
  } else if (estado == 1) {
    dibujaPantallaFoto1();
  } else if (estado == 2) {
    dibujaPantallaFoto2();
  } else if (estado == 3) {
    dibujaPantallaFoto3();
  } else if (estado == 4) {
    dibujaPantallaFoto4();
  } else if (estado == 5) {
    dibujaPantallaFinal();
  }
}


void dibujaPantallaInicio() {
  image(foto0, 0, 0, width, height);
  fill(255, 192, 203, 200); 
  rect(150, 350, 340, 60, 15);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(24);
  text("EL CAMINO DE NARUTO", width/2, 380);
}

void dibujaPantallaFoto1() {
  image(foto1, 0, 0, width, height);
  
  mostrarCartelAnimado("Solo y marginado, un joven ninja soñaba\ncon el reconocimiento de toda su aldea.", color(255, 182, 193));
  avanzarAutomatico();
}

void dibujaPantallaFoto2() {
  image(foto2, 0, 0, width, height);
 
  mostrarCartelAnimado("A través del esfuerzo\nhizo amigos que lo ayudaron a seguir adelante y se\nconvirtieron en su verdadera fuerza.", color(255, 153, 204));
  avanzarAutomatico();
}

void dibujaPantallaFoto3() {
  image(foto3, 0, 0, width, height);
  
  mostrarCartelAnimado("Enfrentó la oscuridad y el dolor de la guerra,\nsin perder nunca su promesa de no rendirse.", color(255, 51, 153));
  avanzarAutomatico();
}

void dibujaPantallaFoto4() {
  image(foto4, 0, 0, width, height);
  
  mostrarCartelAnimado("Tras batallas legendarias, la aldea finalmente\nreconoció al héroe que siempre llevó dentro.", color(204, 0, 102));
  avanzarAutomatico();
}

void dibujaPantallaFinal() {
  image(foto5, 0, 0, width, height);
  fill(0, 180);
  rect(0, 0, width, height);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(28);
  text("Después de todo\nNaruto logró convertirse en Hokage", width/2, height/2 - 40);
  
  // boton para reiniciar 
  fill(255, 20, 147); 
  rect(width/2 - 80, 320, 160, 50, 12);
  fill(255);
  textSize(18);
  text("Reiniciar", width/2, 345);
}

// animacion del texto

void mostrarCartelAnimado(String mensaje, color colorFondo) {
 
  if (textoY > 65) {
    textoY -= 0.4; 
  }
  
  fill(colorFondo, 210); 
  rect(40, textoY - 35, 560, 85, 15);
  
  fill(255);
  textSize(19);
  textAlign(CENTER, CENTER);
  text(mensaje, width/2, textoY + 5);
}

void avanzarAutomatico() {
 tiempo++;
  if (tiempo > 420) { 
    estado++;
    tiempo = 0; 
    textoY = 100; 
  }
}

void mousePressed() {
  if (estado == 0) {
    if (mouseX > 150 && mouseX < 490 && mouseY > 350 && mouseY < 410) {
      estado = 1;
      tiempo = 0;
      textoY = 100;
    }
  } else if (estado == 5) {
    if (mouseX > 240 && mouseX < 400 && mouseY > 320 && mouseY < 370) {
      estado = 0;
      tiempo = 0;
      textoY = 100;
    }
  }
}
