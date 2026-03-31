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
  private float gravidade = 0.2f;
  private float forcaPulo = -7f;
  private PVector velocity = null;
  
  private PVector Dimensoes_Passaro = null;

  private long duracaoPulo = 350;
  private long tempoInicioPulo;
  private boolean pulando = false;
  
  private Brain cerebro;
  private int score;
  
  /**
   * @brief Construtor padrão.
   * Inicializa um pássaro em uma posição específica com um cérebro aleatório.
   * @param posicao Vetor PVector indicando a posição inicial (x, y).
   */
  Passaro(PVector posicao){
    this.posicao = posicao;
    this.Dimensoes_Passaro = new PVector(70.0f, 40,0f);
    this.velocity = new PVector(0, 0);
    this.cerebro = new Brain();
    this.score = 0;
  }
  
  /**
   * @brief Construtor para reprodução.
   * Inicializa um pássaro com um cérebro herdado/mutado.
   * @param posicao Vetor PVector indicando a posição inicial.
   * @param cerebro Objeto Brain já configurado (filho de outros pássaros).
   */
  Passaro(PVector posicao, Brain cerebro){
    this.posicao = posicao;
    this.Dimensoes_Passaro = new PVector(70.0f, 40,0f);
    this.velocity = new PVector(0, 0);
    this.cerebro = cerebro;
    this.score = 0;
  }
  
  /**
   * @brief Atualiza a física do pássaro.
   * Aplica gravidade, atualiza a velocidade vertical e limita a posição
   * para que o pássaro não saia pelo teto ou chão. Também incrementa o score.
   */
  private void move(){
    score++;
    println(score);
    float limiteTeto = this.Dimensoes_Passaro.y / 2.0f;
    if (posicao.y < limiteTeto) {
      posicao.y = limiteTeto;
      velocity.y = 0; // Para de subir
    }
    
    if((posicao.y < height - 1.5*this.Dimensoes_Passaro.y)){ 
      velocity.y += gravidade;
      posicao.y += velocity.y;
    }
    else{
      velocity.y = 0;
      posicao.y = height - 1.5*this.Dimensoes_Passaro.y;
    }
      
    /*if (pulando) {
      long agora = millis();
      
      // Verifica se o tempo do pulo já acabou
      if (agora - tempoInicioPulo > duracaoPulo) {
        pulando = false; // O pulo acabou
      } else {
        // Se ainda não acabou, aplica a força para cima
        if(posicao.y > 25.f){ 
          velocity.y += forcaPulo ;
          posicao.y += velocity.y;
        }
        else posicao.y = 25.0f;
      }
    }*/
    
  }
  
  /**
   * @brief Atualiza o estado do pássaro a cada frame.
   * Chama a movimentação, consulta a IA para decidir se pula e desenha o pássaro.
   * @param c O objeto Cano atual (próximo obstáculo) para servir de input para a IA.
   */
  void update(Cano c){
    move();
    if(this.cerebro.decide(this.posicao,c.getPosicaoVao())) jump();
    PVector direcao = new PVector(5, velocity.y);
    float angulo = direcao.heading();
    
    pushMatrix();
    translate(posicao.x, posicao.y);
    rotate(angulo);
    
    fill(255, 0, 0);
    ellipse(0, 0, this.Dimensoes_Passaro.x, this.Dimensoes_Passaro.y);
    popMatrix();
  }
  
  PVector getPosicao(){
    return new PVector(this.posicao.x + (Dimensoes_Passaro.x/2.5),this.posicao.y);  
  }
  
  /**
   * @brief Verifica colisão entre o pássaro e um cano.
   * Testa se o pássaro está dentro da área horizontal do cano e,
   * se estiver, verifica se ele está fora da abertura segura (bateu em cima ou embaixo).
   * @param c O objeto Cano a ser testado.
   * @return true se houve colisão, false caso contrário.
   */
  boolean TestaColisao(Cano c){
    //confere se esta entre os canos horizontalmente
    boolean Horizontal = false;
    
    if(((this.posicao.x >= c.posicao.x) && (this.posicao.x <= c.posicao.x + c.largura))) Horizontal = true;
    
    if(!Horizontal) return false;
    
    //confere se esta entre os canos verticalmente quando estiver entre eles horizontalmente
    if(Horizontal && ((this.posicao.y > c.tamanho_cima) && (this.posicao.y < height - c.tamanho_baixo))) return false;
    else return true;
    
  }
  
  /**
   * @brief Faz o pássaro pular.
   * Altera a velocidade vertical instantaneamente para a força de pulo.
   */
  void jump(){
    if (!pulando) { 
      //pulando = true;
      //tempoInicioPulo = millis();
      // Salva a hora exata que o pulo começou
      velocity.y = forcaPulo;
    }
    
  }
  
  int getScore(){
    return this.score;
  }
  
  void setScore(int val){
    score = val;
  }
  
  /**
   * @brief Retorna os genes (pesos da rede neural) deste pássaro.
   * @return ArrayList<Float> contendo os pesos.
   */
  ArrayList<Float> getGenes(){
    return this.cerebro.getPesos();
  }
 
}
