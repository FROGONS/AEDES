class Torre {
  PVector posicaoCentro;
  int dano = 20;
  int alcance = 7; // raio de 10 quadrados
  int tempoRecarga = 30; // frames entre ataques
  int contadorRecarga = 0;
  boolean podeAtacar = true;
  int tamanho = 3; // ocupa 3x3 quadrados
  PImage imgTorre;
  
  Torre(int mouseX, int mouseY) {
    // Converte coordenadas do mouse para coordenadas do grid
    float cellW = width / 50.0;
    float cellH = height / 50.0;
    int j = (int)(mouseX / cellW);
    int i = (int)(mouseY / cellH);
    
    // Ajusta para que o clique fique no centro da área 3x3
    this.posicaoCentro = new PVector(i, j);
    
    // Carrega a imagem da torre
    imgTorre = loadImage("./img/torre.png");
    if (imgTorre == null) {
      println("Erro: Imagem da torre não encontrada!");
    }
  }
  
  // Retorna todas as posições que a torre ocupa (3x3)
  ArrayList<PVector> getPosicoesOcupadas() {
    ArrayList<PVector> posicoes = new ArrayList<PVector>();
    for (int i = -1; i <= 1; i++) {
      for (int j = -1; j <= 1; j++) {
        int x = (int)posicaoCentro.x + i;
        int y = (int)posicaoCentro.y + j;
        if (x >= 0 && x < 50 && y >= 0 && y < 50) {
          posicoes.add(new PVector(x, y));
        }
      }
    }
    return posicoes;
  }
  
  void desenhaTorre() {
    float cellW = width / 50.0;
    float cellH = height / 50.0;
    
    if (imgTorre != null) {
      // Calcula a posição e tamanho para a imagem cobrir a área 3x3
      float x = (posicaoCentro.y - 1) * cellW;
      float y = (posicaoCentro.x - 1) * cellH;
      float w = cellW * 3;
      float h = cellH * 3;
      
      // Desenha a imagem da torre
      image(imgTorre, x, y, w, h);
    } else {
      // Fallback: desenho geométrico caso a imagem não carregue
      for (PVector pos : getPosicoesOcupadas()) {
        float px = pos.y * cellW;
        float py = pos.x * cellH;
        
        fill(0, 0, 255, 150); // azul semi-transparente
        rect(px, py, cellW, cellH);
        
        // Desenha borda
        stroke(0, 0, 200);
        noFill();
        rect(px, py, cellW, cellH);
        noStroke();
      }
      
      // Desenha o centro da torre
      float pxCentro = posicaoCentro.y * cellW + cellW/2.0;
      float pyCentro = posicaoCentro.x * cellH + cellH/2.0;
      
      fill(0, 0, 255); // azul sólido
      ellipse(pxCentro, pyCentro, cellW * 0.8, cellH * 0.8);
    }
    
    // Desenha o alcance (apenas para debug - normalmente desativado)
    if (1 == 1) {
      float pxCentro = posicaoCentro.y * cellW + cellW/2.0;
      float pyCentro = posicaoCentro.x * cellH + cellH/2.0;
      
      noFill();
      stroke(255, 0, 0, 100);
      ellipse(pxCentro, pyCentro, alcance * cellW * 2, alcance * cellH * 2);
      noStroke();
    }
  }
  
  // Retorna true se eliminou um inimigo
  boolean atacar(Queue<Inimigo> inimigos, Mundo mundo) {
    // Verifica recarga
    if (!podeAtacar) {
      contadorRecarga++;
      if (contadorRecarga >= tempoRecarga) {
        podeAtacar = true;
        contadorRecarga = 0;
      }
      return false;
    }
    
    // Procura inimigo mais próximo dentro do alcance
    Inimigo alvo = null;
    float menorDistancia = Float.MAX_VALUE;
    
    for (Inimigo inimigo : inimigos) {
      float distancia = dist(
        posicaoCentro.x, posicaoCentro.y, 
        inimigo.posicaoAtual.x, inimigo.posicaoAtual.y
      );
      
      if (distancia <= alcance && distancia < menorDistancia) {
        menorDistancia = distancia;
        alvo = inimigo;
      }
    }
    
    // Ataca o inimigo mais próximo
    if (alvo != null) {
      alvo.vida -= dano;
      println("Torre atacou inimigo! Vida restante: " + alvo.vida);
      
      boolean eliminouInimigo = false;
      
      // Remove inimigo se morreu
      if (alvo.vida <= 0) {
        // Restaura o tipo de terreno anterior
        mundo.MatrizMundo[(int)alvo.posicaoAtual.x][(int)alvo.posicaoAtual.y] = alvo.EstadoAnteriorMalha;
        inimigos.remove(alvo);
        println("Inimigo eliminado!");
        eliminouInimigo = true;
      }
      
      podeAtacar = false;
      
      // Opcional: efeito visual de ataque (projétil)
      desenharProjetil(alvo);
      
      return eliminouInimigo;
    }
    
    return false;
  }
  
  // Método opcional para desenhar um projétil/efeito de ataque
  void desenharProjetil(Inimigo alvo) {
    float cellW = width / 50.0;
    float cellH = height / 50.0;
    
    float x1 = posicaoCentro.y * cellW + cellW/2;
    float y1 = posicaoCentro.x * cellH + cellH/2;
    float x2 = alvo.posicaoAtual.y * cellW + cellW/2;
    float y2 = alvo.posicaoAtual.x * cellH + cellH/2;
    
    stroke(255, 255, 0); // amarelo para o projétil
    strokeWeight(2);
    line(x1, y1, x2, y2);
    noStroke();
  }
  
  // Retorna true se eliminou um inimigo
  boolean atualizar(Queue<Inimigo> inimigos, Mundo mundo) {
    desenhaTorre();
    return atacar(inimigos, mundo);
  }
}