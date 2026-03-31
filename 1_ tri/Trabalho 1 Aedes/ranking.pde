/**
 * Classe que gerencia e exibe o ranking dos 5 agentes que mais infectaram outros
 * @author Arthur David
 * @date 2023-10-20
 */
class Rank {
  int[] topValores = new int[5];    // Armazena os 5 maiores valores de infecções
  int[] topIds = new int[5];        // Armazena os IDs correspondentes aos agentes
  color corRanking = color(255, 0, 0); // Cor vermelha para o ranking
  
  /**
   * Construtor da classe Rank
   * @param agentes Array de objetos Pessoa para inicializar o ranking
   */
  Rank(Pessoa[] agentes) {
    atualizar(agentes);
  }
  
  /**
   * Atualiza o ranking com os valores mais recentes de infecções usando Merge Sort
   * @param agentes Array de objetos Pessoa contendo os agentes a serem avaliados
   */
  void atualizar(Pessoa[] agentes) {
    // Filtrar agentes não nulos e criar array de pares (id, infectados)
    int count = 0;
    for (Pessoa p : agentes) {
      if (p != null) count++;
    }
    
    int[][] dados = new int[count][2];
    int index = 0;
    for (Pessoa p : agentes) {
      if (p != null) {
        dados[index][0] = p.id;          // ID do agente
        dados[index][1] = p.quantosInfectou; // Número de infecções
        index++;
      }
    }
    
    // Ordenar usando Merge Sort
    mergeSort(dados, 0, dados.length - 1);
    
    // Resetar os tops
    for (int i = 0; i < 5; i++) {
      topValores[i] = -1;
      topIds[i] = -1;
    }
    
    // Pegar os top 5 (os maiores estão no final após a ordenação)
    int start = max(0, dados.length - 5);
    for (int i = start; i < dados.length; i++) {
      int rankPos = 4 - (i - start); // Inverte a ordem para ficar decrescente
      if (rankPos >= 0 && rankPos < 5) {
        topIds[rankPos] = dados[i][0];
        topValores[rankPos] = dados[i][1];
      }
    }
  }
  
  /**
   * Implementação do Merge Sort para ordenar os agentes pelo número de infecções
   * @param array Array a ser ordenado (cada elemento é um par [id, infectados])
   * @param left Índice inicial
   * @param right Índice final
   */
  void mergeSort(int[][] array, int left, int right) {
    if (left < right) {
      int middle = (left + right) / 2;
      
      mergeSort(array, left, middle);
      mergeSort(array, middle + 1, right);
      
      merge(array, left, middle, right);
    }
  }
  
  /**
   * Método auxiliar do Merge Sort para combinar dois subarrays ordenados
   * @param array Array principal
   * @param left Índice inicial
   * @param middle Índice do meio
   * @param right Índice final
   */
  void merge(int[][] array, int left, int middle, int right) {
    int n1 = middle - left + 1;
    int n2 = right - middle;
    
    // Arrays temporários
    int[][] L = new int[n1][2];
    int[][] R = new int[n2][2];
    
    // Copiar dados para os arrays temporários
    for (int i = 0; i < n1; i++) {
      L[i] = array[left + i];
    }
    for (int j = 0; j < n2; j++) {
      R[j] = array[middle + 1 + j];
    }
    
    // Combinar os arrays temporários
    int i = 0, j = 0;
    int k = left;
    
    while (i < n1 && j < n2) {
      if (L[i][1] <= R[j][1]) {
        array[k] = L[i];
        i++;
      } else {
        array[k] = R[j];
        j++;
      }
      k++;
    }
    
    // Copiar elementos restantes de L[]
    while (i < n1) {
      array[k] = L[i];
      i++;
      k++;
    }
    
    // Copiar elementos restantes de R[]
    while (j < n2) {
      array[k] = R[j];
      j++;
      k++;
    }
  }
  
  /**
   * Desenha o ranking na tela com formato visual
   * O ranking mostra os 5 agentes que mais infectaram outros em ordem decrescente
   * Cada entrada mostra posição, ID do agente e número de infecções
   */
  void desenhar() {
    // Estilo do painel
    fill(0, 150); // Fundo semi-transparente
    rect(20, 100, 200, 200);
    fill(corRanking);
    textSize(16);
    textAlign(CENTER);
    text("TOP 5 INFECTORES", 120, 130);
    
    // Desenha cada item do ranking
    for (int i = 0; i < 5; i++) {
      if (topIds[i] == -1) continue; // Pula slots vazios
      
      float y = 150 + i * 35;
      
      // Posição (1º, 2º...)
      textSize(14);
      text((i+1) + "º", 40, y);
      
      // ID do agente
      text("ID " + topIds[i], 90, y);
      
      // Número de infecções
      text(topValores[i], 170, y);
      
      // Barra de proporção
      float larguraBarra = map(topValores[i], 0, max(topValores), 0, 150);
      fill(corRanking, 100);
      rect(40, y + 10, larguraBarra, 5);
    }
  }
}
