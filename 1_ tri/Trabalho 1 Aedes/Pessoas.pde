enum Estado {
  SUSCETIVEL, INFECTADO, RECUPERADO
}

/**
 * @file   Pessoa.pde
 * @brief  Arquivo com a implementação do objeto Pessoa.
 * @author Arthur David, Veronica Fernandes, Sofia Gabrielle, Julia Cruz
 * @date   2025-05-07
 */
 
class Pessoa{
  int id;                // Identificador único do indivíduo
  Estado estado;         // Estado atual do indivíduo
  int tempoReacao;       // frequencia das acoes 
  int tempoInfectado;    // Quanto tempo já está infectado
  int tempoParaRecuperar;  // Tempo que precisa para ficar recuperado
  int quantosInfectou;   // Quantidade de indivíduos infectados por ele
  float chance = 0.5; // chance de ser infectado
  PVector pos;
  
  Pessoa(int id, Estado estadoInicial, PVector posGrid) {
    this.id = id;
    this.estado = estadoInicial;
    this.tempoReacao = int(random(30, 120));
    this.tempoInfectado = 0;
    this.tempoParaRecuperar = int(random(300, 600));
    this.quantosInfectou = 0;
    this.pos = posGrid;
  }
  
  

  /*
  *Função que verifica se tem uma celula vazia ao redor
  *@param matriz de int grid
  *@return Pvector posição
  */
  PVector verifica(int grid[][]) {
    int i = (int)this.pos.x;
    int j = (int)this.pos.y;
    
    for(int ki = -1; ki <= 1; ki++){
      for(int kj = -1; kj <= 1; kj++){
        // Usa o operador módulo para implementar condições de contorno periódicas.
        if(grid[(n + i + ki) % n][(n + j + kj) % n] == vazio) {
          return new PVector((n + i + ki) % n, (n + j + kj) % n);
        }
      }
    }
    return null;
  }

  /*
  *Função que verifica se a pessoa conseguiu reagir
  *@param int framecount
  *@return boolean age
  */
  
  boolean horaDeAgir(int framecount) {
    if(framecount % this.tempoReacao == 0) {
      boolean age = true;
      return age;
    }
    boolean age = false;
    return age;
  }
  
  void FuiInfectado(PVector pos, int grid[][]){
    int x = (int)pos.x;
    int y = (int)pos.y;
    
    grid[x][y] = infectado;
  }
  
  /*
  *Função faz a pessoa se mover
  *@param int framecount
  *@param int grid[][]
  */

  void move(int framecount, int grid[][]) {
    boolean move = horaDeAgir(framecount);
    
    if(move) {
      // Verifica se tem posicoes
      PVector posNova = verifica(grid);
      // Se nao tem local, fica onde esta
      if(posNova == null){
        return;
      }
      
      int valorAtual = grid[(int)this.pos.x][(int)this.pos.y];
      // Esvazia posição anteriormente ocupada
      grid[(int)this.pos.x][(int)this.pos.y] = -1;
      // Coloca indivíduo na nova posição
      grid[(int)posNova.x][(int)posNova.y] = valorAtual;
      // Atualiza coordenadas
      this.pos.x = posNova.x;
      this.pos.y = posNova.y;
    } else {
      return;
    }
  }
  
  /*
  *Função faz o infectado infectar
  *@param Pessoas[] array de agentes
  *@param int grid[][] malha de pessoas
  */
  void infecta(int grid[][], Pessoa agentes[]) {
    if(this.estado != Estado.INFECTADO) {
      return; // Se não estiver infectado, não faz nada
    }
    
    int i = (int)this.pos.x;
    int j = (int)this.pos.y;
    
    for(int ki = -1; ki <= 1; ki++) {
      for(int kj = -1; kj <= 1; kj++) {
        // Calcula a posição ao redor, considerando bordas do grid (condições periódicas)
        int ni = (n + i + ki) % n;
        int nj = (n + j + kj) % n;
        
        // Verifica se a célula não está vazia
        if(grid[ni][nj] == vazio) {
          continue;
        }
        
        // Caso a célula seja ocupada por um agente saudável
        if(grid[ni][nj] == saudavel) {
          // Verifica a chance de infecção
          if(random(1) < this.chance) {
            this.quantosInfectou++;
            // Encontra o agente que está na posição (ni, nj)
            for (int k = 0; k < agentes.length; k++) {
              if(agentes[k] != null && agentes[k].pos.x == ni && agentes[k].pos.y == nj) {
                // Atualiza o estado do agente para INFECTADO
                agentes[k].estado = Estado.INFECTADO;
                
                // Marca a célula como infectada
                grid[ni][nj] = infectado;
                
                break; // Encontrei o agente, posso parar
              }
            }
          }
        }
      }
    }
  }
   
   /*
   *Funcao que verifica se o infectado se curou
   *@param int grid[][] malha de pessoas
   */
   void SeCurou(int grid[][]){
    if (this.estado == Estado.INFECTADO) {
      this.tempoInfectado++;  // atualiza tempo infectado

      if (this.tempoInfectado >= this.tempoParaRecuperar) {
        // Muda o estado do agente
        this.estado = Estado.RECUPERADO;
  
        // Atualiza o grid com valor correspondente (ex: imune = 0)
        grid[(int)this.pos.x][(int)this.pos.y] = imune;
  
        // Mostra visualmente (opcional)
        float l = width / (float)n;
        float a = height / (float)n; 
        fill(0, 255, 0); // Verde
        rect(this.pos.x * l, this.pos.y * a, l, a);
       }
     }
   }
   
}
