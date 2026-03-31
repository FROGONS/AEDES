
int grid[][] = new int[50][50];
static int n = 50;
static int vazio = -1;
static int saudavel = 1;
static int infectado = 2;
static int imune = 0;
// grid[x][y] == índice em "agentes" significa célula ocupada

Pessoa agentes[] = new Pessoa[10000]; // máximo 200 indivíduos
static int totalAgentes = 0;

// No início do arquivo, após as outras declarações globais
Rank ranking;

/**
 * Função que inicializa o grid com os percentuais de cada cor.
 */

void inicializagrid() {
  grid = new int[n][n];
  totalAgentes = 0;

  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {
      float chance = random(1);

      if (chance < 0.9) {  // 30% vazio
        grid[i][j] = vazio;
      } else if (chance < 0.95) {  // 60% saudável (azul)
        if (totalAgentes < agentes.length) {
          grid[i][j] = saudavel;
          PVector posicao = new PVector(i, j);
          agentes[totalAgentes] = new Pessoa(totalAgentes, Estado.SUSCETIVEL, posicao);
          totalAgentes++;
        } else {
          grid[i][j] = vazio; // fallback
        }
      } else {  // 10% infectado (vermelho)
        if (totalAgentes < agentes.length) {
          grid[i][j] = infectado;
          PVector posicao = new PVector(i, j);
          agentes[totalAgentes] = new Pessoa(totalAgentes, Estado.INFECTADO, posicao);
          totalAgentes++;
        } else {
          grid[i][j] = vazio; // fallback
        }
      }
    }
  }
}

/**
 * Função que desenha o grid com os valores adequados de infectado, saudável e vazio.
 */
 
void desenhaGrid(){
    
    float l = width/(float)n;
    float a = height/(float)n;
 
    for(int i = 0; i < n; i++) {
        for(int j = 0; j < n; j++) {
            if(grid[i][j] == -1){
                // Branco
                fill(255);  
            } else if(grid[i][j] == 1) {
                // Azul
                fill(0, 0, 255);
            } else if(grid[i][j] == 2) {
                // Vermelho
                fill(255, 0,0);
            } else if(grid[i][j] == 0){
                //verde
                fill(0, 255, 0);
            }
        rect(i*l, j*a, l, a);
        }
    }
}

void ColocaCara(){
  float l = width/(float)n;
  float a = height/(float)n;  
  
  if(mousePressed && mouseButton == LEFT) {
        int i = int(mouseX / (width / float(n)));
        int j = int(mouseY / (height / float(n))); 
        if(grid[i][j] == -1){
            // Vermelho
            fill(255, 0,0);
            rect(i*l, j*a, l, a);
            grid[i][j] = infectado;
            PVector posicao = new PVector(i, j);
            agentes[totalAgentes] = new Pessoa(totalAgentes, Estado.INFECTADO, posicao);
            totalAgentes++;
        
        }
    } else if(mousePressed && mouseButton == RIGHT) {
        int i = int(mouseX / (width / float(n)));
        int j = int(mouseY / (height / float(n))); 
        if(grid[i][j] == -1){
            // AZUL
            fill(0, 0, 255);
            rect(i*l, j*a, l, a);
            grid[i][j] = saudavel;
            PVector posicao = new PVector(i, j);
            agentes[totalAgentes] = new Pessoa(totalAgentes, Estado.SUSCETIVEL, posicao);
            totalAgentes++;
        }
    }
}


void setup() {
    size(1000, 700);
    inicializagrid();
    ranking = new Rank(agentes); // Inicializa o ranking
}

int framecount = 0;
void draw() {
  framecount++;
  desenhaGrid();
  ColocaCara();
  
  // Processa os agentes (código original)
  for(int i = 0; i < totalAgentes;i++){
    agentes[i].move(framecount, grid);
    
    if(agentes[i].estado == Estado.INFECTADO){
      if(agentes[i].horaDeAgir(framecount)){
        agentes[i].infecta(grid, agentes);
      }
      agentes[i].SeCurou(grid);
    }
  }
  
  // Atualiza o ranking a cada 60 frames
  if(frameCount % 60 == 0) {
    ranking.atualizar(agentes);
  }
  
  // Desenha o ranking (opcional - pode remover se não quiser visualização)
  ranking.desenhar();
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    ranking = new Rank(agentes); // Recria o ranking com dados atualizados
  }
}
