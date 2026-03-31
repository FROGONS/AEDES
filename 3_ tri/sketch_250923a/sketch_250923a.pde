enum sexo { homi,
             muie
           };
class Organismo {
  
  PVector posicao;
  PVector velocidade;
  float[] dna;
  float vida;    // Indica a aptidão (quanto mais saúde, melhor)
  float velocidadeMax;
  float percepcao; // Distância máxima para detectar recursos
  float tamanho;
  sexo sim;
  float distrep = 20;
  
  Organismo(PVector posicao, float[] dna) {
    this.posicao = posicao.copy();
    this.dna = dna;
    this.vida = 100;
    
    if(random(1) >= 0.5) this.sim = sexo.muie;
    else this.sim = sexo.homi;
    
    // Fenótipo derivado do genótipo (DNA)
    this.velocidadeMax = map(dna[0], 0, 1, 2, 5);
    this.percepcao = map(dna[1], 0, 1, 50, 200);
    this.tamanho = map(dna[2], 0, 1, 4, 8);
    this.velocidade = PVector.random2D();
  }
  
  void atualiza() {
    // Movimento simples
    posicao.add(velocidade);
    // Consume energia ao se mover
    vida -= velocidadeMax/35.0;
    
    // Limites da tela
    if (posicao.x > width) posicao.x = 0;
    if (posicao.x < 0) posicao.x = width;
    if (posicao.y > height) posicao.y = 0;
    if (posicao.y < 0) posicao.y = height;
  }
  
  void procuraComida(ArrayList<Organismo> org) {
    PVector maisProximo = null;
    float dist = Float.MAX_VALUE;
    
    for (PVector r : comida) {
      float d = PVector.dist(posicao, r);
      if (d < dist && d < percepcao) {
        dist = d;
        maisProximo = r;
      }
    }
    
    if (maisProximo != null) {
      PVector desejado = PVector.sub(maisProximo, posicao);
      desejado.setMag(velocidadeMax);
      
      PVector direcao = PVector.sub(desejado, velocidade);
      velocidade.add(direcao);
      
      // Se reach o recurso, consome-o
      if (dist < tamanho) {
        vida += 20;
        comida.remove(maisProximo);
      }
    }
    
    //canibalismo
    Organismo maisProximoOrg = null;
    float distOrg = Float.MAX_VALUE;
    
    for (Organismo r : org) {
      float d = PVector.dist(this.posicao, r.posicao);
      if (d < distOrg && d < distrep) {
        distOrg = d;
        maisProximoOrg = r;
      }
    }
  }
  
  Organismo reproduzir(ArrayList<Organismo> org) {
    Organismo maisProximo = null;
    float dist = Float.MAX_VALUE;
    
    for (Organismo r : org) {
      float d = PVector.dist(this.posicao, r.posicao);
      if (d < dist && d < distrep && this.sim != r.sim) {
        dist = d;
        maisProximo = r;
      }
    }
    
   if(maisProximo == null) return null;
   // Reproduz com uma probabilidade baseada na saúde
   if (random(1) < 0.005 && this.vida > 45) {
      float[] novoDna = new float[3];
      //arrayCopy(dna, novoDna);
      
      //pega os genes aleatoriamente
      if(random(1) <= 5){
        novoDna[0] = this.dna[random(1)<0.5 ? 1:0];
        novoDna[1] = this.dna[random(1)<0.5 ? 1:0];
        novoDna[2] = maisProximo.dna[random(1)<0.5 ? 1:0];
      } else {
        novoDna[0] = maisProximo.dna[random(1)<0.5 ? 1:0];
        novoDna[1] = maisProximo.dna[random(1)<0.5 ? 1:0];
        novoDna[2] = this.dna[random(1)<0.5 ? 1:0];
      }
      
      // mutacao
      for(int k = 0; k < novoDna.length; k++)
        if(random(1) < 0.001) novoDna[k] = constrain(novoDna[k] + random(-0.1, 0.1), 0, 1);
      
      vida-=10;
      return new Organismo(posicao, novoDna);
    } else {
      return null;
    }
  }
  
  boolean morreu() {
    return vida <= 0;
  }
  
  void mostra() {
    stroke(0);
    colorMode(HSB, 360, 100, 100);
    fill(cor(map(velocidadeMax, 2, 5, 0, 100)));
    ellipse(posicao.x, posicao.y, tamanho, tamanho);
    colorMode(RGB, 255, 255, 255);
  }
  
  color cor(float valor) {
    valor = constrain(valor, 0, 100);
    float matiz = map(valor, 0, 100, 0, 120);
    return color(matiz, 100, 100);
  }
}
