class Mundo extends Grafo{
  int[][] MatrizMundo;
  int TamanhoMundo = 50;
  int CoreVida = 100;
  PImage cenario;
  PImage fim = loadImage("./img/GameOver.png");
  PImage inicio = loadImage("./img/TelaInicio.png");

  PImage areia = loadImage("./img/Areia.png");
  
  
    Mundo() {
        super(50 * 50); // 2500 vértices (50x50 grid)
        MatrizMundo = new int[50][50];
        construirMundo();
        construirMatrizAdjacencia();
        cenario = loadImage("./img/cenario1.png");
  }
    
    private void construirMundo() {
        // Inicializa tudo como grama (0)
        for (int i = 0; i < TamanhoMundo; i++) {
            for (int j = 0; j < TamanhoMundo; j++) {
                MatrizMundo[i][j] = 0;
            }
        }
        
        // Define o spawn (3)
        for(int i =0; i<50; i++){
            MatrizMundo[i][49] = 3;
        }
        
        
        // Define o caminho (1)
        for (int j = 1; j < 49; j++) {
            MatrizMundo[24][j] = 1;
            MatrizMundo[25][j] = 1;
        }
        
        // Caminho alternativo 1 (curva por cima) PARTE DE CIMA
        for (int j = 48; j >= 33; j--) { // da borda até coluna 35
            MatrizMundo[10][j] = 1;
        }
        for (int j = 48; j >= 33; j--) { // da borda até coluna 35
            MatrizMundo[11][j] = 1;
        }
        for (int j = 48; j >= 33; j--) { // da borda até coluna 35
            MatrizMundo[12][j] = 1;
        }
        
        //PARTE QUE SOBE/DESCE
        for (int i = 10; i <= 24; i++) { // desce até encontrar o núcleo na linha 24
            MatrizMundo[i][35] = 1;
        }
        for (int i = 10; i <= 24; i++) { // desce até encontrar o núcleo na linha 24
            MatrizMundo[i][34] = 1;
        }
        for (int i = 10; i <= 24; i++) { // desce até encontrar o núcleo na linha 24
            MatrizMundo[i][33] = 1;
        }
        
        
        // Caminho alternativo 2 (curva por baixo)
        for (int j = 48; j >= 16; j--) { // da borda até coluna 20
            MatrizMundo[40][j] = 1;
        }
        for (int j = 48; j >= 16; j--) { // da borda até coluna 20
            MatrizMundo[41][j] = 1;
        }
        for (int j = 48; j >= 16; j--) { // da borda até coluna 20
            MatrizMundo[42][j] = 1;
        }
        
        for (int i = 40; i >= 24; i--) { // sobe até encontrar o núcleo na linha 24
            MatrizMundo[i][18] = 1;
        }
        for (int i = 40; i >= 24; i--) { // sobe até encontrar o núcleo na linha 24
            MatrizMundo[i][17] = 1;
        }
        for (int i = 40; i >= 24; i--) { // sobe até encontrar o núcleo na linha 24
            MatrizMundo[i][16] = 1;
        }
                
        // Define o core (2)
        MatrizMundo[24][0] = 2;
        MatrizMundo[25][0] = 2;
        MatrizMundo[24][1] = 2;
        MatrizMundo[25][1] = 2;

    }
    
    PImage getCenario(){
      return cenario;
    }
    
    private void construirMatrizAdjacencia() {
        int totalVertices = TamanhoMundo * TamanhoMundo;
        this.matrizAdj = new int[totalVertices][totalVertices];
        
        // Inicializa todas as posições com 0 (sem conexão)
        for (int i = 0; i < totalVertices; i++) {
            for (int j = 0; j < totalVertices; j++) {
                this.matrizAdj[i][j] = 0;
            }
        }
        
        // Conecta células vizinhas automaticamente
        for (int i = 0; i < TamanhoMundo; i++) {
            for (int j = 0; j < TamanhoMundo; j++) {
                // Ignora células de grama
                if (MatrizMundo[i][j] == 0) continue;
                
                int origem = i * TamanhoMundo + j;
                int peso = MatrizMundo[i][j];
                
                // Conecta com célula à direita (se existir e não for grama)
                if (j < TamanhoMundo - 1 && MatrizMundo[i][j + 1] != 0) {
                    int destino = i * TamanhoMundo + (j + 1);
                    this.matrizAdj[origem][destino] = peso;
                    this.matrizAdj[destino][origem] = peso;
                }
                
                // Conecta com célula abaixo (se existir e não for grama)
                if (i < TamanhoMundo - 1 && MatrizMundo[i + 1][j] != 0) {
                    int destino = (i + 1) * TamanhoMundo + j;
                    this.matrizAdj[origem][destino] = peso;
                    this.matrizAdj[destino][origem] = peso;
                }
            }
        }
    }
    
    //funcao com a malha de testes
    void mostraGridTeste(){
        float l = width/(float)TamanhoMundo;
        float h = height/(float)TamanhoMundo;
        
        // Define o core (2) - isso deveria estar em outro lugar, não aqui
        MatrizMundo[24][0] = 2;
        MatrizMundo[25][0] = 2;
        MatrizMundo[24][1] = 2;
        MatrizMundo[25][1] = 2;

        for(int i = 0; i < TamanhoMundo; i++){
            for(int j = 0; j < TamanhoMundo; j++){
                float x = j*l, y = i*h;

                // Primeiro verifica se é areia e desenha
                if (MatrizMundo[i][j] == 10) {
                    if (areia != null) {
                        image(areia, x, y, l, h);
                    } else {
                        fill(220, 190, 100);
                        rect(x, y, l, h);
                    }
                    continue; // Pula para a próxima célula
                }

                // Para outros tipos, usa o switch normal
                switch(MatrizMundo[i][j]){
                    case 0: fill(#0A481D, 100); break; // grama
                    case 1: fill(#FCFCFC, 100); break; // caminho
                    case 2: fill(#000EFF, 100); break; // core
                    case 3: fill(#FF0004, 100); break; // spawn
                    case 4: fill(#FF0099, 100); break; // inimigo
                }
                
                rect(x, y, l, h); 
            }
        }
    }


    //funcao para desenhar sem a malha de testes
    void mostraGrid(){
        float l = width/(float)TamanhoMundo;
        float h = height/(float)TamanhoMundo;
        
        // Define o core (2) - isso deveria estar em outro lugar, não aqui
        MatrizMundo[24][0] = 2;
        MatrizMundo[25][0] = 2;
        MatrizMundo[24][1] = 2;
        MatrizMundo[25][1] = 2;

        for(int i = 0; i < TamanhoMundo; i++){
            for(int j = 0; j < TamanhoMundo; j++){
                float x = j*l, y = i*h;

                // Primeiro verifica se é areia e desenha
                if (MatrizMundo[i][j] == 10) {
                    if (areia != null) {
                        image(areia, x, y, l, h);
                    } else {
                        fill(220, 190, 100);
                        rect(x, y, l, h);
                    }
                    continue; // Pula para a próxima célula
                } 
            }
        }
    }
  void AtualizaMundo(){
    // Define o core (2)
    MatrizMundo[24][0] = 2;
    MatrizMundo[25][0] = 2;
    MatrizMundo[24][1] = 2;
    MatrizMundo[25][1] = 2;

    construirMatrizAdjacencia();
  }

  

  void AdicionaAreia(int mouseX, int mouseY){
    // Converte coordenadas do mouse para coordenadas do grid
    int j = (int)(mouseX / (width/(float)TamanhoMundo));
    int i = (int)(mouseY / (height/(float)TamanhoMundo));

    
    if (i < 0 || j < 0 || i >= TamanhoMundo || j >= TamanhoMundo) {
        println("Fora dos limites do grid!");
        return;
    }
    
    // Só permite colocar areia em caminho (1) para não sobrepor caminhos
    if (MatrizMundo[i][j] == 1) {
        MatrizMundo[i][j] = 10;  // 10 = areia
        AtualizaMundo(); // recalcula adjacência
    } else {
        println("Não é possível colocar areia aqui - tipo: " + MatrizMundo[i][j]);
    }
  }
}
