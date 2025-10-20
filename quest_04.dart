void main() {
  // Listas dadas
  List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];
  List<int> b = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13];

  // Usa um Set para eliminar duplicatas e encontrar interseção
  Set<int> setA = a.toSet();
  Set<int> setB = b.toSet();

  // Interseção entre os dois conjuntos
  Set<int> comuns = setA.intersection(setB);

  // Converte de volta para lista (se quiser)
  List<int> resultado = comuns.toList();

  print("Elementos comuns (sem duplicatas): $resultado");
}
