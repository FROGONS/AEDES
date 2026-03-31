int raio = 20;
int aquarioX = 100;
int aquarioY = 100;
peixe[] cardume = new peixe[raio];

int alturaAquario = 600;
int LarguraAquario = 1000;
void setup(){
 size(1200, 800);
 for(int i = 0; i < cardume.length; i++){
   cardume[i] = new peixe(
      new PVector(
        random(aquarioX + raio, aquarioX + LarguraAquario - raio),  // Posição X dentro do aquário
        random(aquarioY + raio, aquarioY + alturaAquario - raio)   // Posição Y dentro do aquário
      ),
      new PVector(0, 0),                                                          // aceleração
      new PVector(random(-0.5, 0.5), random(-0.5, 0.5)),                          // velocidade
      raio                                                                        // raio
    );

 }
}

void draw() {
  background(#3B040E); // cor de fundo (parede)

  // Desenhar borda do aquário
  stroke(0);            // cor da borda (preta)
  strokeWeight(5);      // espessura da borda
  fill(#81F1FF);        // cor da água
  rect(100, 100, LarguraAquario, alturaAquario); // posição do aquário

  // Desenhar peixes
  for (peixe X : cardume) {
    X.DesenhaPeixe(10);
  }
}
