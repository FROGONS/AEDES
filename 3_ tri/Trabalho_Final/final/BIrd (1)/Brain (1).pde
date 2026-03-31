import java.util.ArrayList;

/**
 * @file   Brain.pde
 * @brief  Arquivo com a implementação da classe Brain.
 * @author Arthur David
 * @date   2025-11-01
 */
class Brain{
   private ArrayList<Float> pesos;
   private final int Npesos = 4;
   
   /**
    * @brief Construtor padrão.
    * Inicializa os pesos da rede neural com valores aleatórios entre -1 e 1.
    */
   Brain(){
     this.pesos = new ArrayList<Float>(Npesos);
     
     for(int i =0; i<Npesos; i++){
       this.pesos.add(random(-1, 1));
     }
     
   }
   
   /**
    * @brief Construtor de cópia/herança.
    * Cria um cérebro com pesos pré-definidos (usado na reprodução).
    * @param pesos Lista de pesos flutuantes.
    */
   Brain(ArrayList<Float> pesos){
     this.pesos = pesos;
   }
   
   
   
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
   /**
    * @brief Função de decisão (Feedforward).
    * Calcula uma soma ponderada das entradas normalizadas.
    * Entradas: Altura do Pássaro, Distância Horizontal do Cano, Altura do Vão do Cano, Viés.
    * @param posicaoPassaro Posição atual do pássaro.
    * @param PosicaoVaoCano Posição do centro do vão do próximo cano.
    * @return true se a soma for maior que 0 (Pular), false caso contrário (Não pular).
    */
   boolean decide(PVector posicaoPassaro, PVector PosicaoVaoCano){
     
     //antes de realizar a soma, preciso normalizar as entradas para elas ficarem tambem entre 0 e 1
     float soma = ((posicaoPassaro.y/height) * this.pesos.get(0)) + 
      (((PosicaoVaoCano.x - posicaoPassaro.x)/width) * this.pesos.get(1)) + 
      ((PosicaoVaoCano.y/height) * this.pesos.get(2)+
       this.pesos.get(3));
       
      if(soma > 0) return true;
      return false;
   }
   
   /**
    * @brief Obtém a lista de pesos da rede neural.
    * @return ArrayList<Float> com os pesos atuais.
    */
   ArrayList<Float> getPesos(){
     return this.pesos;
   }
}
