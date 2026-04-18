PImage pintura;

void setup() {
  size(800, 400);
  pintura = loadImage("pintura.jpeg");
}

void draw() {
  image(pintura, 0, 0, 400, 400);

  // linea del medio
  stroke(0);
  strokeWeight(2);
  line(400, 0, 400, 400);

  // fondo
  noStroke();
  fill(230, 225, 215);
  rect(400, 0, 400, 400);

  // piso de abajo
  fill(110, 75, 45);
  rect(400, 280, 400, 120);

  // parte clara del piso
  fill(235, 225, 205);
  quad(400, 150, 800, 150, 800, 280, 400, 280);

  // lineas del piso
  stroke(160, 120, 90);
  strokeWeight(1);
  line(400, 150, 800, 150);
  line(415, 170, 785, 170);
  line(430, 190, 770, 190);
  line(445, 210, 755, 210);
  line(460, 230, 740, 230);
  line(480, 250, 720, 250);

  line(500, 280, 600, 150);
  line(540, 280, 600, 150);
  line(580, 280, 600, 150);
  line(620, 280, 600, 150);
  line(660, 280, 600, 150);
  line(700, 280, 600, 150);

  // fondo del paisaje
  noStroke();
  fill(215, 215, 210);
  rect(400, 70, 400, 120);

  // edificios

  // primer edificio
  fill(150, 130, 110);
  rect(400, 88, 70, 102);

  // segundo edificio
  fill(165, 140, 120);
  rect(470, 128, 70, 62);

  // edificio derecho
  fill(175, 145, 115);
  rect(690, 80, 120, 110);

  // techo del edificio derecho
  fill(150, 115, 85);
  triangle(685, 80, 800, 80, 730, 50);

  // ventana y puerta
  fill(20, 20, 20);
  rect(695, 120, 10, 12);
  rect(695, 145, 10, 16);

  // barcos
  fill(80, 90, 100);
  quad(650, 180, 690, 180, 680, 190, 655, 190);
  quad(550, 182, 572, 182, 567, 190, 553, 190);

  // mastiles
  stroke(90, 70, 50);
  strokeWeight(2);
  line(668, 145, 668, 180);
  line(560, 155, 560, 182);

  // velas
  noStroke();
  fill(210, 200, 160);
  triangle(668, 148, 668, 176, 684, 164);
  triangle(560, 158, 560, 178, 570, 170);

  // horizonte
  stroke(180, 170, 140);
  strokeWeight(2);
  line(560, 190, 640, 190);

  // base oscura
  noStroke();
  fill(60, 40, 35);
  rect(400, 272, 400, 10);

  // techo
  noStroke();
  fill(70, 55, 45);
  quad(400, 0, 800, 0, 744, 42, 456, 42);

  // decoracion del techo
  fill(40, 90, 70);
  triangle(495, 12, 510, 12, 502, 22);
  triangle(540, 12, 555, 12, 547, 22);
  triangle(585, 12, 600, 12, 592, 22);
  triangle(630, 12, 645, 12, 637, 22);
  triangle(675, 12, 690, 12, 682, 22);

  // columnas
  noStroke();
  fill(125, 110, 95);
  rect(405, 15, 42, 257);
  rect(460, 50, 24, 222);
  rect(716, 50, 24, 222);
  rect(753, 15, 42, 257);

  // rayas de las columnas
  stroke(100, 85, 70); 
  strokeWeight(1);

  // rayas columna izquierda
  line(413, 15, 413, 272);
  line(421, 15, 421, 272);
  line(429, 15, 429, 272);
  line(437, 15, 437, 272);

  // rayas columna del medio izquierda
  line(466, 50, 466, 272);
  line(472, 50, 472, 272);
  line(478, 50, 478, 272);

  // rayas columna del medio derecha
  line(722, 50, 722, 272);
  line(728, 50, 728, 272);
  line(734, 50, 734, 272);

  // rayas columna derecha
  line(761, 15, 761, 272);
  line(769, 15, 769, 272);
  line(777, 15, 777, 272);
  line(785, 15, 785, 272);

  // parte de arriba de las columnas
  noStroke();
  fill(140, 125, 110);
  rect(401, 5, 50, 10); 
  rect(456, 42, 32, 8); 
  rect(712, 42, 32, 8); 
  rect(749, 5, 50, 10);
}
