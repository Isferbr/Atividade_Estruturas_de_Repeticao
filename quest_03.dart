import 'dart:io';

void main() {
  // Solicitar um número ao usuário
  print('Digite um número:');
  int numero = int.parse(stdin.readLineSync()!);

  // Lista para armazenar os divisores
  List<int> divisores = [];

  // Laço para encontrar os divisores
  for (int i = 1; i <= numero; i++) {
    if (numero % i == 0) {
      divisores.add(i);
    }
  }

  // Imprimir os divisores
  print('Os divisores de $numero são: $divisores');
}
