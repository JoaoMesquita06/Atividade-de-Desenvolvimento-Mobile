import 'dart:io';
import 'dart:math';

void main() {
  Random random = Random();

  List<String> opcoes = [
    'pedra',
    'papel',
    'tesoura'
  ];

  print('=== PEDRA, PAPEL E TESOURA ===');

  print('Escolha uma opção:');
  print('1 - Pedra');
  print('2 - Papel');
  print('3 - Tesoura');

  int escolha = int.parse(stdin.readLineSync()!);

  if (escolha < 1 || escolha > 3) {
    print('Opção inválida!');
    return;
  }

  String jogador = opcoes[escolha - 1];

  String computador = opcoes[random.nextInt(3)];

  print('\nVocê escolheu: $jogador');
  print('Computador escolheu: $computador');

  if (jogador == computador) {
    print('Empate!');
  } else if (
      (jogador == 'pedra' && computador == 'tesoura') ||
      (jogador == 'papel' && computador == 'pedra') ||
      (jogador == 'tesoura' && computador == 'papel')
  ) {
    print('Você venceu!');
  } else {
    print('O computador venceu!');
  }
}