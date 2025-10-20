import 'dart:io';

void main() {
  // Mapa de valores das letras no Scrabble
  Map<String, int> valores = {
    'A': 1,
    'E': 1,
    'I': 1,
    'O': 1,
    'U': 1,
    'L': 1,
    'N': 1,
    'R': 1,
    'S': 1,
    'T': 1,
    'D': 2,
    'G': 2,
    'B': 3,
    'C': 3,
    'M': 3,
    'P': 3,
    'F': 4,
    'H': 4,
    'V': 4,
    'W': 4,
    'Y': 4,
    'K': 5,
    'J': 8,
    'X': 8,
    'Q': 10,
    'Z': 10,
  };

  stdout.write('Digite uma palavra: ');
  String palavra = stdin.readLineSync()!.toUpperCase();

  int pontuacao = 0;

  // Percorre cada letra e soma o valor correspondente
  for (int i = 0; i < palavra.length; i++) {
    String letra = palavra[i];
    if (valores.containsKey(letra)) {
      pontuacao += valores[letra]!;
    } else {
      print('Caractere inválido ignorado: $letra');
    }
  }

  print('A palavra "$palavra" vale $pontuacao pontos no Scrabble.');
}
