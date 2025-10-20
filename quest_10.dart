import 'dart:io';

void main() {
  stdout.write('Digite a fita de DNA: ');
  String? dna = stdin.readLineSync();

  if (dna == null || dna.trim().isEmpty) {
    print('Entrada inválida! A fita de DNA não pode estar vazia.');
    return;
  }

  // Converte a fita para maiúsculas e remove espaços extras
  dna = dna.trim().toUpperCase();

  // Transcrição DNA → RNA
  String rna = dna
      .split('')
      .map((nucleotideo) {
        switch (nucleotideo) {
          case 'G':
            return 'C';
          case 'C':
            return 'G';
          case 'T':
            return 'A';
          case 'A':
            return 'U';
          default:
            return '?'; // Marca caracteres inválidos
        }
      })
      .join('');

  print('Fita de DNA: $dna');
  print('Fita de RNA: $rna');
}
