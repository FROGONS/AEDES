/**
 * @file   Peixe.pde
 * @brief  Arquivo com a implementação do objeto Peixe.
 * @author Arthur David Rosa Leal Maciel
 * @date   2025-04-25  
 */
 
class peixe{
  
  //constante que define o tamanho do peixe
  final int R;
  
  //Numero maximo de interacoes
  final int maxInteracoes = 600;
  
  //Valor que conta o numero de interaçoes
  int interacoes = 0;
  
  PVector pos, acel, vel;
  color cor;
  boolean ehfemea;
  
  int aquarioX = 100;
  int aquarioY = 100;
  int LarguraAquario = 1000;
  int alturaAquario = 600;
  
  
  /**
   * Função que inicializa o peixe com os valores adequados.
   * @param posicao;
   * @param velocidade;
   * @param aceleracao;
   * @param cor;
   * @param femea.
   */
  peixe(PVector pos, PVector acel, PVector vel, color cor, boolean femea, int r){
    this.pos = pos;
    this.acel = acel;
    this.vel = vel;
    this.cor = cor;
    this.ehfemea = femea;
    this.R = r; 
  }
  
  
    /**
     * Função que inicializa o peixe com os valores adequados de posicao, velocidade e aceleracao, porém com aleatoriedade quanto a sexo e cor.
     * @param posicao;
     * @param velocidade;
     * @param aceleracao.
     */
  peixe(PVector pos, PVector acel, PVector vel, int r){
    this.pos = pos;
    this.acel = acel;
    this.vel = vel;
    this.cor = color((int)random(256),(int)random(256),(int)random(256));
    this.ehfemea = random(1) < 0.5;
    this.R = r; 
  }
  
   /**
    * Metodo que movimenta o peixe.
    * @param Valor do aumento da velocidade.
    **/
   void move(float dt) {
    if (pos.x - R < aquarioX || pos.x + R > aquarioX + LarguraAquario) {
      vel.x *= -1;
    }
    if (pos.y - R < aquarioY || pos.y + R > aquarioY + alturaAquario) {
      vel.y *= -1;
    }
  
    vel = PVector.add(vel, PVector.mult(acel, dt));
    pos = PVector.add(pos, PVector.mult(vel, dt));
  }
   
   /**
    * Metodo que desenha um laco no peixe 
    **/
  void DesenhaLaco() {
    float y = -R / 2 - 4; // ajustado para não sobrepor o corpo

    fill(#7C2C93);

    // Círculo central do laço (maior)
    circle(0, y, 6);

    // Triângulo direito (maior e mais largo)
    triangle(5, y, 13, y - 5, 13, y + 5);

    // Triângulo esquerdo (espelhado)
    triangle(-5, y, -13, y - 5, -13, y + 5);
  }

   
    /**
     *Metodo que desenha o peixe
     *@param Valor do aumento da velocidade.
     **/
   void DesenhaPeixe(float dt){
     move(dt);
     //angulo do vetor velocidade
     float angulo = vel.heading();
     
     //rotacao do peixe na direcao do vetor velocidade.
     pushMatrix();
     translate(pos.x, pos.y);
     rotate(angulo);
     
     //corpo do peixe
     fill(cor);
     ellipse(0, 0, 2*R, R);
     
     //calda
     fill(cor);
     triangle(-R, 0, -R - R/2, -R/2, -R - R/2, R/2);
      
     //caaso seja femea, ganha um laco
     if(ehfemea) DesenhaLaco();
     
     popMatrix();
     
     //aumento o numero de interacoes
     interacoes++;
     
     
     if(interacoes >= maxInteracoes){
       interacoes = 0;
       this.vel.x = random(-0.5, 0.5);
       this.vel.y = random(-0.5, 0.5);
     }
     
   }
   
   
}
