import java.util.Queue;
import java.util.LinkedList;

boolean modoTurbo = false;
int geracao = 1;
int melhorScoreAnterior = 0;

int tempoParaProximoCano = 120;
int contadorTimerCano = 0;

int Ncanos = 3;
ArrayList<Passaro> passaros;
PImage img, img2;
boolean bateu;
Queue<Cano> canos1 = new LinkedList<Cano>();
int Npopulacao = CNpopulacao.Npopulacao;
GeneticAlgorithm bercario = new GeneticAlgorithm();

ArrayList<Passaro> passaros_vivos = new ArrayList<Passaro>();
void setup(){
  size(750, 1000);
  img = loadImage("Cenario.jpg");
  img2 = loadImage("Game_Over.jpg");
  
  passaros = new ArrayList<Passaro>(Npopulacao);
  for(int i = 0; i<Npopulacao; i++){
    Passaro p = new Passaro(new PVector(200.0f, 500.0f));
    passaros.add(p);
    passaros_vivos.add(p);
  }
  bateu = false;
  contadorTimerCano = tempoParaProximoCano;
}

void draw(){
  if (modoTurbo) {
    frameRate(200); // Roda o mais rápido que puder
  } else {
    frameRate(60); // Velocidade normal
  }
  
  if(passaros_vivos.size() == 0 && canos1.peek().getPosicaoX() <= 110){
    melhorScoreAnterior = 0; // Reseta o score
    for(Passaro p : passaros) {
        melhorScoreAnterior = max(melhorScoreAnterior, p.getScore());
    }
    passaros = bercario.reproduce(passaros);
    geracao++;
    for(Passaro p : passaros){
      passaros_vivos.add(p);
    }
    canos1.clear();
  }
  background(bateu? img2:img);
  
  if(passaros_vivos.size() > 0 && !canos1.isEmpty()){
    for(int i = passaros_vivos.size()-1 ; i>=0; i--){
      Passaro p = passaros_vivos.get(i);
      if(p.TestaColisao(canos1.peek())){ 
        passaros_vivos.remove(p);
        continue;
      }
      
      p.update(canos1.peek());
    }
  }
  for(Cano c : canos1){
    c.desenha();
  }
  if(!canos1.isEmpty() && canos1.peek().getPosicaoX() < 100){ // -50 para dar margem
    canos1.poll(); 
    // NÃO adicione um novo cano aqui
  }
  contadorTimerCano++;
  if (contadorTimerCano >= tempoParaProximoCano) {
    canos1.offer(new Cano(new PVector(width + 10, 0))); // Adiciona um novo cano
    contadorTimerCano = 0; // Reseta o timer
  }
  
  // Define a cor do texto (preto)
  fill(0); 
  // Define o tamanho da fonte
  textSize(24); 
  
  // 1. Geração Atual
  text("Geração: " + geracao, 20, 30); 
  
  // 2. Pássaros Vivos (usa o .size() da lista)
  text("Vivos: " + passaros_vivos.size(), 20, 60);

  // 3. Melhor Score Anterior
  text("Melhor Score (Anterior): " + melhorScoreAnterior, 20, 90);
}

/*void keyPressed() {
  if(key == 'r'){
   bateu = false; 
   canos = new Cano(new PVector(width+ 10, 0));
   teste = new Passaro(new PVector(200.0f, 100.0f));
  }
  // Repassa o evento de tecla para o pássaro
  if (key == ' ')teste.jump();
}*/
