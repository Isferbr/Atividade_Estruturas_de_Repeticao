import 'dart:io';

void main() {
  stdout.write('Diga algo para o Bob: ');
  String? entrada = stdin.readLineSync();

  // Trata o caso de entrada nula ou vazia
  if (entrada == null || entrada.trim().isEmpty) {
    print('Bob: Tudo bem. Seja desse jeito!');
    return;
  }

  String frase = entrada.trim();

  bool ehPergunta = frase.endsWith('?');
  bool ehGrito =
      frase.toUpperCase() == frase && frase.contains(RegExp(r'[A-Z]'));

  // Regras de resposta
  if (ehGrito && ehPergunta) {
    print('Bob: Calma, eu sei o que estou fazendo!');
  } else if (ehGrito) {
    print('Bob: Uau, relaxe!');
  } else if (ehPergunta) {
    print('Bob: Ok.');
  } else {
    print('Bob: Tanto faz.');
  }
}
