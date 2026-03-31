import java.util.Queue;
import java.util.LinkedList;
import java.util.ArrayList;

enum Estado{
  inicio,
  jogando,
  fim,
}

Estado estadoAtual = Estado.inicio;

Grafo grafo;
Mundo mundo;
Queue <Inimigo> teste;

char ultimaTecla = ' ';

void setup() {
  size(1024, 1024);
  frameRate(10);
  teste = new LinkedList<Inimigo>();
  mundo = new Mundo();
  
  for(int i = 0; i<10; i++) teste.offer(new Inimigo());
}

void draw(){
  if(estadoAtual == Estado.inicio){
    background(mundo.inicio);
  }

  if(estadoAtual == Estado.jogando){
    if(mundo.CoreVida > 0){
      background(mundo.getCenario());
      mundo.mostraGrid();
      mundo.AtualizaMundo();

      //crio uma lista de quem remover
      ArrayList<Inimigo> remover = new ArrayList<>();
      
      for (Inimigo i : teste) {
          i.DesenhaInimigo(mundo.MatrizMundo, mundo.matrizAdj, 50);
          
          //caso o inimigo chegue no nucleo dou dano e removo
          if (i.EstadoAnteriorMalha == 2) {
              mundo.CoreVida -= i.dano;
              remover.add(i);
          }
      }

      teste.removeAll(remover); // remove tudo fora do loop
    } else {
      estadoAtual = Estado.fim;
    }
  }

  if(estadoAtual == Estado.fim){
    background(mundo.fim);
  }
  
}

void keyPressed(){
  ultimaTecla = key;
}

void mousePressed() {
  if(estadoAtual == Estado.inicio){
    // Variáveis do botão
    int btnX = 390;   // um pouco mais à esquerda
    int btnY = 700;   // mais para baixo
    int btnW = 240;   // mais largo
    int btnH = 90;    // mais alto
    
    // Verifica se clicou dentro do botão
    if (mouseX > btnX && mouseX < btnX + btnW &&
        mouseY > btnY && mouseY < btnY + btnH) {
      
      estadoAtual = Estado.jogando;
    }
  }



  if(estadoAtual == Estado.jogando){
    switch (ultimaTecla) {
      case 'a':
        mundo.AdicionaAreia(mouseX, mouseY);
      break;
    }
  }
}