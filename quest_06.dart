import 'dart:io';
import 'dart:math';

void main() {
  // Opções possíveis
  List<String> opcoes = ['pedra', 'papel', 'tesoura'];

  // Lê a escolha do jogador
  stdout.write('Escolha pedra, papel ou tesoura: ');
  String? escolhaJogador = stdin.readLineSync()?.toLowerCase();

  // Verifica se a escolha é válida
  if (escolhaJogador == null || !opcoes.contains(escolhaJogador)) {
    print('Escolha inválida! Tente novamente.');
    return;
  }

  // Escolha aleatória do computador
  Random random = Random();
  String escolhaComputador = opcoes[random.nextInt(opcoes.length)];

  print('Computador escolheu: $escolhaComputador');

  // Determina o vencedor
  if (escolhaJogador == escolhaComputador) {
    print('Empate!');
  } else if ((escolhaJogador == 'pedra' && escolhaComputador == 'tesoura') ||
      (escolhaJogador == 'papel' && escolhaComputador == 'pedra') ||
      (escolhaJogador == 'tesoura' && escolhaComputador == 'papel')) {
    print('Você venceu!');
  } else {
    print('Computador venceu!');
  }
}
