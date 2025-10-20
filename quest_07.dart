import 'dart:io';

void main() {
  // Lê o valor de N
  stdout.write('Digite o valor de N: ');
  int? n = int.tryParse(stdin.readLineSync()!);

  if (n == null || n <= 0) {
    print('Por favor, digite um número natural válido.');
    return;
  }

  // Calcula a soma dos números de 1 até N
  int soma = 0;
  int somaDosQuadrados = 0;

  for (int i = 1; i <= n; i++) {
    soma += i;
    somaDosQuadrados += i * i;
  }

  int quadradoDaSoma = soma * soma;
  int diferenca = quadradoDaSoma - somaDosQuadrados;

  print('Quadrado da soma: $quadradoDaSoma');
  print('Soma dos quadrados: $somaDosQuadrados');
  print('Diferença: $diferenca');
}
