/**
 * @file   Brain.pde
 * @brief  Arquivo com a implementação da classe Brain.
 * @author Arthur David
 * @date   2025-11-01
 */
 
import java.util.ArrayList;

class Brain{
   private ArrayList<Float> pesos;
   private final int Npesos = 4;
   
   Brain(){
     this.pesos = new ArrayList<Float>(Npesos);
     
     for(int i =0; i<Npesos; i++){
       this.pesos.add(random(-1, 1));
     }
     
   }
   
   Brain(ArrayList<Float> pesos){
     this.pesos = pesos;
   }
   
   
   
   //As entradas serão:
   /*
   *Sua própria altura (posição Y).
   *A distância horizontal até o próximo cano.
   *A altura do centro do vão do próximo cano
   *
   *Além disso, também adicionei um vies pq talvez o melhor limiar de pulo nao seja um valor escolhido por mim
   * dessa forma o algoritimo também consegue encontrar o melhor limiar já que o limiar definido por mim volta a ser 0
   *(matematica basica: (soma_original) + (1.0 * -3.0) > 0 
   *(soma_original) - 3.0 > 0
   *(soma_original) > 3.0)
   **/
   boolean decide(PVector posicaoPassaro, PVector PosicaoVaoCano){
     
     //antes de realizar a soma, preciso normalizar as entradas para elas ficarem tambem entre 0 e 1
     float soma = ((posicaoPassaro.y/height) * this.pesos.get(0)) + 
      (((PosicaoVaoCano.x - posicaoPassaro.x)/width) * this.pesos.get(1)) + 
      ((PosicaoVaoCano.y/height) * this.pesos.get(2)+
       this.pesos.get(3));
       
      if(soma > 0) return true;
      return false;
   }
   
   ArrayList<Float> getPesos(){
     return this.pesos;
   }
}
