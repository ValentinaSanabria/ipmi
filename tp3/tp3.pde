// Enlace al video de YouTube: https://www.youtube.com/watch?v=IwJ2UkQ5kxc
// Alumna: Fernandez Sanabria Valentina Denise Com-4

boolean activo = true;
float dx = 0;
float dy = 0;
float cVerde = 255;
float angulo = 0.1;
PImage foto;

void setup() {
  size(800, 400);
  rectMode(CENTER);
  foto = loadImage("34.jpg");
}

void draw() {
  background(255);

  if (foto != null) {
    image(foto, 0, 0, 400, 400);
  } else {
    fill(200);
    rect(200, 200, 400, 400);
  }

  if (mouseX > 400 && activo) {
    dx = map(mouseX, 400, 800, -4, 4);
    dy = map(mouseY, 0, 400, -4, 4);

    float distac = dist(mouseX, mouseY, 600, 200);  
    cVerde = map(distac, 0, 250, 255, 0);
  } else {
    dx = 0;
    dy = 0;
    cVerde = 255;
  }

  
  noStroke();
  fill(0);
  for (int x = 500; x <= 700; x += 200) {
    for (int y = 100; y <= 300; y += 200) {
      rect(x, y, 200, 200);
    }
  }

 
  pushMatrix();
  translate(600, 200);
  dibujarOpArt(24, angulo, dx, dy, cVerde); 
  popMatrix();
}

void mouseMoved() {
  activo = true;
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    angulo = 0.1;
    activo = false;
  }
  else if (key == ' ') {
    angulo = random(-0.25, 0.25);
    activo = true;
  }
}

void dibujarOpArt(int cant, float rot, float mx, float my, float col) {
  float tam = 340; 

  for (int i = 0; i < cant; i++) {
   
    if (i % 2 == 0) {
      fill(255, col, 255);
    } else {
      fill(0);
    }

    noStroke();  
  
    pushMatrix();  
    translate(mx * (i+1), my * (i+1));   
    rotate(rot * (i+1));  
    rect(0, 0, tam, tam);  
    popMatrix();  
  
    tam = escala(tam, 0.85);
  }
}

float escala(float tam, float mult) {
  float resultado = tam * mult;
  return resultado;
}
