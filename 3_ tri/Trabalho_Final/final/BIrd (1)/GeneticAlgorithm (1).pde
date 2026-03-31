static class CNpopulacao{static int Npopulacao = 50;}

/**
 * @file   GeneticAlgorithm.pde
 * @brief  Implementação do Algoritmo Genético.
 * Gerencia a avaliação, seleção natural e reprodução da população de pássaros.
 * @author Arthur David
 * @date   2025-11-01
 */
class GeneticAlgorithm{
  
  private float[] fitness = new float[CNpopulacao.Npopulacao];
  
  /**
   * @brief Avalia a aptidão (fitness) de cada pássaro.
   * Calcula o fitness baseando-se no score (score ao quadrado para dar mais peso aos melhores)
   * e normaliza os valores para que a soma total seja 1.
   * @param population Lista contendo a geração atual de pássaros.
   */
  private void evaluate(ArrayList<Passaro> population){
    float SomaTotal = 0;
    for(int i =0; i<CNpopulacao.Npopulacao; i++){
      Passaro p = population.get(i);
      fitness[i] = p.getScore()*p.getScore();
      
      SomaTotal += fitness[i];
    }
    
    for(int i =0; i<CNpopulacao.Npopulacao; i++){
      fitness[i] /= SomaTotal;
    }
  }
  
  /**
   * @brief Seleção Natural (Mating Pool).
   * Cria uma "piscina de reprodução" onde pássaros com maior fitness têm
   * mais cópias, aumentando sua chance de serem escolhidos como pais.
   * @param population Lista da população atual.
   * @return ArrayList<Passaro> Lista de candidatos para reprodução.
   */
  private ArrayList<Passaro> selection(ArrayList<Passaro> population){
    ArrayList<Passaro> matingPool = new ArrayList<Passaro>();
      evaluate(population);
      for(int i = 0; i < CNpopulacao.Npopulacao; i++){
          
          int n = (int)(fitness[i] * 100); 
          for(int j =0; j<n; j++){
            matingPool.add(population.get(i));
          }
      }
      
      return matingPool;
  }
   
   /**
   * @brief Reproduz a nova geração.
   * Realiza o crossover (mistura de genes de dois pais) e a mutação
   * (pequena alteração aleatória nos pesos) para criar a próxima população.
   * @param population A população da geração que acabou de morrer.
   * @return ArrayList<Passaro> A nova população de pássaros pronta para o jogo.
   */
   ArrayList<Passaro> reproduce(ArrayList<Passaro> population){
      ArrayList<Passaro> matingPool = selection(population);
      ArrayList<Passaro> novaGen = new ArrayList<Passaro>(CNpopulacao.Npopulacao);
      
      while(!(novaGen.size() == CNpopulacao.Npopulacao)){
        Passaro pai = matingPool.get((int) (Math.random() * matingPool.size()));
        Passaro mae = matingPool.get((int) (Math.random() * matingPool.size()));
        ArrayList<Float> cerebroFilho = new ArrayList<Float>();
        
        cerebroFilho.add(Math.random() > 0.5? mae.getGenes().get(0) : pai.getGenes().get(0));
        cerebroFilho.add(Math.random() > 0.5? mae.getGenes().get(1) : pai.getGenes().get(1));
        cerebroFilho.add(Math.random() > 0.5? mae.getGenes().get(2) : pai.getGenes().get(2));
        cerebroFilho.add(Math.random() > 0.5? mae.getGenes().get(3) : pai.getGenes().get(3));
        
        for(int i=0; i<4; i++){
          if(random(1) < 0.04) cerebroFilho.set(i, random(-1,1));
        }
        
        novaGen.add(new Passaro(new PVector(200.0f, 500.0f), new Brain(cerebroFilho)));
        
      }
      
      return novaGen;
  }
  
}
