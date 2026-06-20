// Enlace al video de YouTube: https://youtu.be/tdzMtdPELa0
// Alumna: Fernandez Sanabria Valentina Denise Com-4

boolean activo = true;
float desvioX = 0;
float desvioY = 0;
float colorVerde = 255;
float angulo = 0.1;
PImage foto;

void setup() {
  size(800, 400); 
  rectMode(CENTER);
  foto = loadImage("referencia.jpg"); 
}

void draw() {
  background(255);
  
  // Imagen de referencia
  if (foto != null) {
    image(foto, 0, 0, 400, 400);
  } else {
    fill(200);
    rect(200, 200, 400, 400);
  }
  
  // Puntos fondo derecho
  stroke(220);
  for (int x = 400; x <= 800; x += 20) {
    for (int y = 0; y <= 400; y += 20) {
      point(x, y);
    }
  }
  
  // Control de movimiento y estado
  if (mouseX > 400 && activo) {
    desvioX = map(mouseX, 400, 800, -4, 4);
    desvioY = map(mouseY, 0, 400, -4, 4);
    
    float distancia = dist(mouseX, mouseY, 600, 200);
    colorVerde = map(distancia, 0, 250, 255, 0);
  } else {
    desvioX = 0;
    desvioY = 0;
    colorVerde = 255;
  }
  
  pushMatrix();
  translate(600, 200);
  dibujarOpArt(25, angulo, desvioX, desvioY, colorVerde);
  popMatrix();
}

void mouseMoved() {
  activo = true;
}

void keyPressed() {
  // r para reiniciar
  if (key == 'r' || key == 'R') {
    angulo = 0.1;
    activo = false; 
  } 
  // espacio para rotacion random
  else if (key == ' ') {
    angulo = random(-0.25, 0.25); 
    activo = true;
  }
}

void dibujarOpArt(int cant, float rot, float dx, float dy, float canalG) {
  float tam = 380; 
  
  for (int i = 0; i < cant; i++) {
    // intercalado blanco y negro
    if (i % 2 == 0) {
      fill(0);   
    } else {
      fill(255, canalG, 255); 
    }
    
    noStroke();
    
    pushMatrix();
    translate(dx * i, dy * i); 
    rotate(rot * i);
    rect(0, 0, tam, tam);
    popMatrix();
    
    tam = achicar(tam, 0.85);
  }
}

float achicar(float t, float e) {
  return t * e;
}
