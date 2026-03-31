import java.util.Queue;

Passaro teste;
PImage img, img2;
boolean bateu;
Cano canos;

void setup(){
  size(750, 1000);
  teste = new Passaro(new PVector(200.0f, 100.0f));
  img = loadImage("Cenario.jpg");
  img2 = loadImage("Game_Over.jpg");
  canos = new Cano(new PVector(width+ 10, 0));
  bateu = false;
}

void draw(){
  if(!bateu) bateu = canos.TestaColisao(teste.getPosicao());
  background(bateu? img2:img);
  
  if(!bateu){  
    teste.update();
    canos.desenha();
    if(canos.getPosicaoX() < 0) canos = new Cano(new PVector(width, 0));
  }
}

void keyPressed() {
  if(key == 'r'){
   bateu = false; 
   canos = new Cano(new PVector(width+ 10, 0));
   teste = new Passaro(new PVector(200.0f, 100.0f));
  }
  // Repassa o evento de tecla para o pássaro
  teste.keyPressed();
}
