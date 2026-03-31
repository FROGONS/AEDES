enum Estado {
  SUSCETIVEL, INFECTADO, RECUPERADO
}

/**
 * @file   Pessoa.pde
 * @brief  Arquivo com a implementação do objeto Pessoa.
 * @author Arthur David Rosa Leal Maciel
 * @date   2025-05-07
 */
 
class Pessoa{
  int id;                // Identificador único do indivíduo
  Estado estado;         // Estado atual do indivíduo
  int tempoReacao;       // frequencia das acoes 
  int tempoInfectado;    // Quanto tempo já está infectado
  int tempoParaRecuperar;  // Tempo que precisa para ficar recuperado
  int quantosInfectou;   // Quantidade de indivíduos infectados por ele
  int pecInfect;
  PVector pos;
  
  Pessoa(int id, Estado estadoInicial, PVector posGrid) {
    this.id = id;
    this.estado = estadoInicial;
    this.tempoReacao = int(random(30, 120));
    this.tempoInfectado = 0;
    this.tempoParaRecuperar = int(random(300, 600));
    this.quantosInfectou = 0;
    this.pos = posGrid;
    this.Pinfect = (int)random(1);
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

      // Esvazia posição anteriormente ocupada
      grid[(int)this.pos.x][(int)this.pos.y] = -1;
      // Coloca indivíduo na nova posição
      grid[(int)posNova.x][(int)posNova.y] = grid[(int)this.pos.x][(int)this.pos.y];
      // Atualiza coordenadas
      this.pos.x = posNova.x;
      this.pos.y = posNova.y;
    } else {
      return;
    }
  }

  void infecta(int grid[][]) {
    if(this.enum.Estado != enum.Estado.INFECTADO) {
      return;
    }
    int i = (int)this.pos.x;
    int j = (int)this.pos.y;
    
    for(int ki = -1; ki <= 1; ki++){
      for(int kj = -1; kj <= 1; kj++){
        // Usa o operador módulo para implementar condições de contorno periódicas.
        if(grid[(n + i + ki) % n][(n + j + kj) % n] != vazio) {
          // Caso seja ou imune ou infectado retorna
          if(grid[(n + i + ki) % n][(n + j + kj) % n] == imune || grid[(n + i + ki) % n][(n + j + kj) % n] == infectado) {
            return;
          }
          int chance = 
        }
      }
    }
  }
}

