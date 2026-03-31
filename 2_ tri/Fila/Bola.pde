class Bola{
  private PVector pos, acel, vel;
  private color cor;
  private int R;
  private int QuadraX, QuadraY;
  
  
  Bola(PVector pos, PVector vel, color cor, int raio){
    this.pos = pos;
    this.vel = vel;
    this.acel = new PVector(0, 0.1);
    this.R = raio;
  }
  
  private void move(float dt) {
    if (pos.x - R <= 0 || pos.x + R > width ) {
      vel.x *= -0.1;
    }
    if (pos.y + R >= height) {
      vel.y *= -0.9;
    }
  
    vel = PVector.add(vel, PVector.mult(acel, dt));
    pos = PVector.add(pos, PVector.mult(vel, dt));
  }
  
  /**
   *Metodo que desenha o peixe
   *@param Valor do aumento da velocidade.
   **/
   void DesenhaBola(float dt){
     move(dt);
     //angulo do vetor velocidade
     float angulo = vel.heading();
     
     //rotacao do peixe na direcao do vetor velocidade.
     pushMatrix();
     translate(pos.x, pos.y);
     rotate(angulo);
     
     //corpo do peixe
     fill(cor);
     ellipse(0, 0, R, R);
     
     popMatrix();
   }
  
}
