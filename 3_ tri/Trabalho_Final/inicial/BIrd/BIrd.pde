/**
 * @file   Bird.pde
 * @brief  Arquivo com a implementação da classe Passaro.
 * @author Arthur David
 * @date   2025-11-01
 */
 
import java.util.Timer;
import java.util.TimerTask;

class Passaro {
  private PVector posicao = null;
  private float gravidade = 12.0f;
  private float forcaPulo = -21.0f;
  
  private PVector Dimensoes_Passaro = null;

  private long duracaoPulo = 250;
  private long tempoInicioPulo;
  private boolean pulando = false;
  
  Passaro(PVector posicao){
    this.posicao = posicao;
    this.Dimensoes_Passaro = new PVector(70.0f, 40,0f);
  }
  
  private void move(){
    if(posicao.y < height - 1.5*this.Dimensoes_Passaro.y) posicao.y += gravidade;
    else posicao.y = height - 1.5*this.Dimensoes_Passaro.y;
      
    if (pulando) {
      long agora = millis();
      
      // Verifica se o tempo do pulo já acabou
      if (agora - tempoInicioPulo > duracaoPulo) {
        pulando = false; // O pulo acabou
      } else {
        // Se ainda não acabou, aplica a força para cima
        if(posicao.y > 25.f) posicao.y += forcaPulo;
        else posicao.y = 25.0f;
      }
    }
  }
  
  void update(){
    move();
    fill(255, 0, 0);
    ellipse(posicao.x, posicao.y, this.Dimensoes_Passaro.x, this.Dimensoes_Passaro.y);
  }
  
  PVector getPosicao(){
    return new PVector(this.posicao.x + (Dimensoes_Passaro.x/2.5),this.posicao.y);  
  }
  
  void keyPressed(){
    if(key == ' '){
      if (!pulando) { 
        pulando = true;
        tempoInicioPulo = millis(); // Salva a hora exata que o pulo começou
      }
    }
  }
 
}
