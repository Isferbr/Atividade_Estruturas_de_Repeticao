void main() {
  // Lista original
  List<int> a = [1, 4, 9, 16, 25, 36, 49, 64, 81, 100];

  // Filtra apenas os números pares
  List<int> pares = a.where((numero) => numero % 2 == 0).toList();

  print("Números pares: $pares");
}
