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
  
  Cano(PVector posicao){
    this.cor = color((int)random(255), (int)random(255), (int)random(255));
    this.posicao = posicao;
    
    tamanho_cima =  random(20.0f, height/2);
    tamanho_baixo = height - tamanho_cima - 200;
  }
  
  private void atualiza(){
    this.posicao.x -= velocidade;
  }
  
  void desenha(){
    this.atualiza();
    fill(cor);
    //desenha cima
    rect(posicao.x, 0, largura, tamanho_cima);
    
    //desenha baixo
    fill(cor);
    rect(posicao.x, height, largura, -tamanho_baixo);
  }
  
  
  float getPosicaoX(){
    return posicao.x;
  }
  
  PVector getPosicaoVao(){
    return new PVector(posicao.x, tamanho_baixo+100);  
  }
  
}
 
