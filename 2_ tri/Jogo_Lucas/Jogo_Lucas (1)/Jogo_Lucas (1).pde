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

ArrayList<Torre> torres;

char ultimaTecla = ' ';
int moedas = 100; // Moedas iniciais
PImage imgMoeda; // Imagem da moeda
PImage imgAreia; // Imagem da areia
PImage imgMuro;  // Imagem do muro

// Preços
int precoTorre = 50;
int precoAreia = 10;
int precoMuro = 200;

int Nimigos = 10;

void setup() {
  size(1024, 1024);
  frameRate(20);
  teste = new LinkedList<Inimigo>();
  mundo = new Mundo();
  torres = new ArrayList<Torre>();
  
  // Carrega as imagens
  imgMoeda = loadImage("./img/moeda.png");
  imgAreia = loadImage("./img/Areia.png");
  imgMuro = loadImage("./img/muro.png");
  
  if (imgMoeda == null) {
    println("Imagem da moeda não encontrada! Usando fallback.");
  }
  
  for(int i = 0; i<Nimigos; i++) teste.offer(new Inimigo());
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

      // Desenha o HUD com moedas
      desenharHUD();

      //crio uma lista de quem remover
      ArrayList<Inimigo> remover = new ArrayList<>();
      
      for (Inimigo i : teste) {
          i.DesenhaInimigo(mundo.MatrizMundo, mundo.matrizAdj, 50);
          
          //caso o inimigo chegue no nucleo dou dano e removo
          if (i.EstadoAnteriorMalha == 2) {
              mundo.CoreVida -= i.dano;
              remover.add(i);
          }
          if(i.vida <= 0){
            // Ganha 20 moedas por inimigo derrotado
            moedas += 20;
            remover.add(i);
            println("Inimigo eliminado! +20 moedas. Total: " + moedas);
          }
      }

      // Atualiza todas as torres e conta moedas
      for (Torre torre : torres) {
        boolean eliminouInimigo = torre.atualizar(teste, mundo);
        if (eliminouInimigo) {
          moedas += 10;
          println("Torre eliminou inimigo! +20 moedas. Total: " + moedas);
        }
      }

      teste.removeAll(remover); // remove tudo fora do loop
    } else {
      estadoAtual = Estado.fim;
    }

    if(teste.size() == 0){
      Nimigos++;
      for(int i = 0; i<Nimigos; i++) teste.offer(new Inimigo());
    }

    if(Nimigos >= 50) estadoAtual = Estado.fim;

  }

  if(estadoAtual == Estado.fim && mundo.CoreVida <= 0){
    background(mundo.fim);
  } else if (estadoAtual == Estado.fim && Nimigos >= 50){
    background(loadImage("./img/win.png"));
  }
  
}

void desenharHUD() {
  // Fundo semi-transparente para o HUD principal
  fill(0, 0, 0, 150);
  rect(width - 200, 20, 180, 60, 10);
  
  // Texto das moedas
  fill(255);
  textSize(24);
  textAlign(RIGHT, TOP);
  
  // Ícone de moeda (se disponível)
  if (imgMoeda != null) {
    image(imgMoeda, width - 190, 30, 30, 30);
    text(": " + moedas, width - 30, 30);
  } else {
    text("Moedas: " + moedas, width - 30, 30);
  }
  
  // Vida do core
  text("Vida: " + mundo.CoreVida, width - 30, 60);
  
  // HUD de preços na parte inferior
  desenharHUDPrecos();
}

void desenharHUDPrecos() {
  float yBase = height - 120;  // Já ajustado para subir
  
  // Fundo para os preços (aumentei a altura para 90px para caber melhor)
  fill(0, 0, 0, 150);
  rect(20, yBase, width - 40, 90, 10);
  
  fill(255);
  textSize(20);
  textAlign(LEFT, CENTER);
  
  // Torre - Ajuste de posicionamento
  fill(moedas >= precoTorre ? #00FF00 : #FF0000);
  text("T - Torre: " + precoTorre + " moedas", 40, yBase + 20);
  if (imgMoeda != null) {
    image(imgMoeda, 220, yBase + 10, 20, 20); // Mova o ícone mais para a direita
  }
  
  // Areia - Ajuste de posicionamento
  fill(moedas >= precoAreia ? #00FF00 : #FF0000);
  text("A - Areia: " + precoAreia + " moedas", 40, yBase + 45);
  if (imgMoeda != null) {
    image(imgMoeda, 220, yBase + 35, 20, 20); // Mova o ícone mais para a direita
  }
  if (imgAreia != null) {
    image(imgAreia, 250, yBase + 35, 20, 20); // Mova a areia também
  }
  
  // Muro - Ajuste de posicionamento
  fill(moedas >= precoMuro ? #00FF00 : #FF0000);
  text("P - Muro: " + precoMuro + " moedas", 40, yBase + 70);
  if (imgMoeda != null) {
    image(imgMoeda, 220, yBase + 60, 20, 20); // Mova o ícone mais para a direita
  }
  if (imgMuro != null) {
    image(imgMuro, 250, yBase + 60, 20, 20); // Mova o muro também
  }
  
  // Instruções - Ajuste de posição
  fill(255);
  textSize(16);
  text("Clique no mapa após pressionar a tecla", 300, yBase + 45);
}

void keyPressed(){
  ultimaTecla = key;
}

void mousePressed() {
  // Botão da tela inicial
  if(estadoAtual == Estado.inicio){
    int btnX = 390;
    int btnY = 700;
    int btnW = 240;
    int btnH = 90;

    if (mouseX > btnX && mouseX < btnX + btnW &&
        mouseY > btnY && mouseY < btnY + btnH) {
      estadoAtual = Estado.jogando;
    }
  }

  // Adicionar areia, muro ou torre durante o jogo
  if(estadoAtual == Estado.jogando){
    switch (ultimaTecla) {
      case 'a':
        if (moedas >= precoAreia) {
          mundo.AdicionaAreia(mouseX, mouseY);
          moedas -= precoAreia;
          println("Areia colocada! -" + precoAreia + " moedas. Restantes: " + moedas);
        } else {
          println("Moedas insuficientes para areia! Custo: " + precoAreia + ", Você tem: " + moedas);
        }
      break;
      
      case 'p':
        if (moedas >= precoMuro) {
          mundo.Adicionamuro(mouseX, mouseY);
          moedas -= precoMuro;
          println("Muro colocado! -" + precoMuro + " moedas. Restantes: " + moedas);
        } else {
          println("Moedas insuficientes para muro! Custo: " + precoMuro + ", Você tem: " + moedas);
        }
      break;

      case 't':
        // Verifica se tem moedas suficientes
        if (moedas >= precoTorre) {
          // Converte coordenadas do mouse para coordenadas do grid
          float cellW = width / 50.0;
          float cellH = height / 50.0;
          int j = (int)(mouseX / cellW);
          int i = (int)(mouseY / cellH);
          
          // Verifica se a área 3x3 está disponível (apenas grama)
          boolean areaDisponivel = true;
          for (int x = i - 1; x <= i + 1; x++) {
            for (int y = j - 1; y <= j + 1; y++) {
              if (x < 0 || x >= 50 || y < 0 || y >= 50 || mundo.MatrizMundo[x][y] != 0) {
                areaDisponivel = false;
                break;
              }
            }
            if (!areaDisponivel) break;
          }
          
          if (areaDisponivel) {
            Torre novaTorre = new Torre(mouseX, mouseY);
            torres.add(novaTorre);
            
            // Marca todas as posições 3x3 como ocupadas por torre
            for (PVector pos : novaTorre.getPosicoesOcupadas()) {
              mundo.MatrizMundo[(int)pos.x][(int)pos.y] = 30; // 30 = torre
            }
            
            // Deduz o custo da torre
            moedas -= precoTorre;
            println("Torre colocada com sucesso! -" + precoTorre + " moedas. Restantes: " + moedas);
          } else {
            println("Não é possível colocar torre aqui! A área 3x3 deve ser toda grama.");
          }
        } else {
          println("Moedas insuficientes! Custo: " + precoTorre + ", Você tem: " + moedas);
        }
      break;
    }
  }
}