import java.util.Stack;

class Disco{
  private int largura = (int)random(100);
  private int altura;
  private color cor = color((int)random(255), (int)random(255), (int)random(255));
  
  Disco(int altura){
   this.altura = altura;
  }  
    
  void DesenhaDisco(int centro, int h){
    fill(cor);
    ellipse(centro, h*altura, largura, altura);
  }
}

class Torre{
  Stack<Disco> discos = new Stack<Disco>();
  private int Ndiscos = 0;
  private int Ntorre;
  
  Torre(int Ntorre, boolean preencher){
    this.Ntorre = Ntorre;
    if(preencher){
      for(Ndiscos=1; Ndiscos <= 5; Ndiscos++){
        discos.push(new Disco(20));
      }
    }
  }
  
  void DesenhaTorre(){
    fill(200);
    rect(((width/4)*Ntorre), height, 30, -300);
  }
}
