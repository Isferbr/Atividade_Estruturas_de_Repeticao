import 'dart:io';

void main() {
  // Solicitar nome e idade do usuário
  print('Digite seu nome:');
  String nome = stdin.readLineSync()!;

  print('Digite sua idade:');
  int idade = int.parse(stdin.readLineSync()!);

  // Calcular o ano de nascimento
  int anoAtual = 2025; // Ano atual considerado
  int anoDeNascimento = anoAtual - idade;

  // Imprimir saudação inicial
  print('Olá $nome, você tem $idade anos.');
  print('Você nasceu em $anoDeNascimento.');

  // Laço para imprimir os anos desde o nascimento até 2025
  for (int ano = 2000; ano <= anoAtual; ano++) {
    int idadeAno = ano - anoDeNascimento;
    print('No ano de $ano você tinha $idadeAno anos.');
  }

  // Calcular quantos anos faltam para a pessoa completar 100 anos
  int anosPara100 = 100 - idade;
  print('Faltam $anosPara100 anos para você completar 100 anos.');
}
