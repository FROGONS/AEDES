import java.util.LinkedList;

LinkedList<Bola> ListaBolas = new LinkedList<Bola>();

void setup(){
  size(1200, 800);
}

void draw() {
  background(#3B040E); // cor de fundo (parede)
  // Desenhar peixes
  for(Bola B : ListaBolas) {
    B.DesenhaBola(1f);
  }
}

void mousePressed(){
  Bola B = new Bola(new PVector((float)mouseX, (float)mouseY),new PVector(0, 0.1), 0, 30);
  ListaBolas.add(B);
}
