class Inimigo{  
  PVector posicaoAtual;
  int EstadoAnteriorMalha = 3;
  int framesParado = 0;
  int tipo = 4;
  boolean anda = false;
  int dano = 10;
  int velocidade = 5;
  int vida = 30;
  
  Inimigo(){
    this.posicaoAtual = new PVector((int)random(50), 49);
  }
  
  int[] dijkstra(int origem, int destino, int[][] MatrizAdj) {
      int n = MatrizAdj.length; // número de vértices
      int[] dist = new int[n];       // dist[v] = distância mínima da origem até v
      int[] anterior = new int[n];   // anterior[v] = vértice anterior no caminho mais curto para v
      boolean[] visitado = new boolean[n];  // marca os vértices já processados
      
      // Inicializa distâncias e anteriores
      for (int i = 0; i < n; i++) {
          dist[i] = Integer.MAX_VALUE; // infinito
          anterior[i] = -1;            // indefinido
          visitado[i] = false;
      }
      dist[origem] = 0;
      
      for (int count = 0; count < n; count++) {
          // Escolhe o vértice não visitado com menor distância
          int u = -1;
          int menorDist = Integer.MAX_VALUE;
          for (int i = 0; i < n; i++) {
              if (!visitado[i] && dist[i] < menorDist) {
                  menorDist = dist[i];
                  u = i;
              }
          }
          
          if (u == -1) break; // Todos acessíveis visitados ou isolados
          
          visitado[u] = true;
          
          // Atualiza as distâncias dos vizinhos de u
          for (int v = 0; v < n; v++) {
              // Se existe aresta de u para v e v não visitado
              if (MatrizAdj[u][v] != 0 && !visitado[v]) {
                  int alt = dist[u] + MatrizAdj[u][v]; // peso da aresta = MatrizAdj[u][v]
                  if (alt < dist[v]) {
                      dist[v] = alt;
                      anterior[v] = u;
                  }
              }
          }
      }
      
      // Retorna o array com os predecessores para reconstruir o caminho
      return anterior;
  }
  
  PVector proximoPassoPVector(int origem, int destino, int[][] MatrizAdj, int tamanhoMundo) {
    int[] anterior = dijkstra(origem, destino, MatrizAdj);

    if (anterior[destino] == -1) return null;

    ArrayList<Integer> path = new ArrayList<>();
    for (int at = destino; at != -1; at = anterior[at]) {
        path.add(0, at);
    }

    if (path.size() < 2 || path.get(0) != origem) return null;

    int proxVertice = path.get(1);
    return verticeParaPVector(proxVertice, tamanhoMundo);
  }

  
  PVector verticeParaPVector(int vertice, int tamanhoMundo) {
    int linha = vertice / tamanhoMundo;
    int coluna = vertice % tamanhoMundo;
    return new PVector(linha, coluna); // x = linha, y = coluna (consistente)
  }

  
  int PVectorParaVertice(PVector pos, int tamanhoMundo) {
    int linha  = (int)pos.x;
    int coluna = (int)pos.y;
    return linha * tamanhoMundo + coluna;
  }

  
    void DesenhaInimigo(int[][] MatrizMundo, int[][] MatrizAdj, int tamanhoMundo){
      int origem = PVectorParaVertice(this.posicaoAtual, 50);
      int destino = PVectorParaVertice(new PVector(24, 0), 50);
      
      
      float cellW = width  / (float)tamanhoMundo;
      float cellH = height / (float)tamanhoMundo;
      
      // Se sua convenção for pos.x = linha, pos.y = coluna:
      float px = posicaoAtual.y * cellW + cellW/2.0f; // coluna -> x em pixels
      float py = posicaoAtual.x * cellH + cellH/2.0f; // linha  -> y em pixels
      fill(255, 0, 0);
      circle(px, py, min(cellW, cellH) * 0.8f);
      
      //caso o estado anterior da malha seja alguma outra coisa
      switch(EstadoAnteriorMalha){
        //caso seja areia, leva o dobro do tempo pra passar
        case 10:
            if(frameCount % 2 == 0) framesParado++;
        break;

        default:
            framesParado++;
        break;	

      }

      if(framesParado == velocidade|| anda) anda = true;

      if(anda){
        PVector teste = proximoPassoPVector(origem, destino, MatrizAdj, tamanhoMundo);
        if (teste == null) {
            return; // não há caminho
        }
        //se tem um inimigo ali, não anda.
        if (MatrizMundo[(int)teste.x][(int)teste.y] == 4) {
            anda = false;
            framesParado = 0;
            return;
        }
                
        //coloco o que estava antes
        MatrizMundo[(int)posicaoAtual.x][(int)posicaoAtual.y] = EstadoAnteriorMalha;
        
        //atualizo a malha e posicao
        posicaoAtual = teste;
        EstadoAnteriorMalha = MatrizMundo[(int)posicaoAtual.x][(int)posicaoAtual.y];        
        MatrizMundo[(int)posicaoAtual.x][(int)posicaoAtual.y] = tipo;
        
        //espera pra andar dnv
        framesParado = 0;
        anda = false;
        velocidade = 10;

      }
    }


}
