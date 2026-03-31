/**
 * @file   Pipe.pde
 * @brief  Arquivo com a implementação da classe Cano.
 * @author Arthur David
 * @date   2025-11-01
 */
class Cano{
  private PVector posicao = null;
  private color cor;
  private float velocidade = 3;
  
  private float largura = 40;
  private float tamanho_cima;
  private float tamanho_baixo;
  
  /**
   * @brief Construtor.
   * Define a posição inicial, cor aleatória e calcula aleatoriamente
   * o tamanho das partes superior e inferior do cano, garantindo uma abertura fixa.
   * @param posicao Posição inicial do cano (geralmente fora da tela à direita).
   */
  Cano(PVector posicao){
    this.cor = color((int)random(255), (int)random(255), (int)random(255));
    this.posicao = posicao;
    
    tamanho_cima =  random(20.0f, height/2);
    tamanho_baixo = height - tamanho_cima - 200;
  }
  
  /**
   * @brief Atualiza a posição do cano.
   * Move o cano para a esquerda com base na velocidade definida.
   */
  private void atualiza(){
    this.posicao.x -= velocidade;
  }
  
  /**
   * @brief Desenha o cano na tela.
   * Chama a função de atualização e renderiza os retângulos superior e inferior.
   */
  void desenha(){
    this.atualiza();
    fill(cor);
    //desenha cima
    rect(posicao.x, 0, largura, tamanho_cima);
    
    //desenha baixo
    fill(cor);
    rect(posicao.x, height, largura, -tamanho_baixo);
  }
  
  /**
   * @brief Obtém a posição X atual do cano.
   * Usado para verificar se o cano saiu da tela.
   * @return float Posição X.
   */
  float getPosicaoX(){
    return posicao.x;
  }
  
  /**
   * @brief Calcula a posição do vão (abertura) entre os canos.
   * Usado como input para a Inteligência Artificial do pássaro.
   * @return PVector com a posição (x, y) do centro ou base do vão.
   */
  PVector getPosicaoVao(){
    return new PVector(posicao.x, tamanho_baixo+100);  
  }
  
}
 
