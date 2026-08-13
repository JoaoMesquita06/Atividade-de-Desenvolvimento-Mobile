import 'dart:io';

void main() {
  print('Digite seu nome:');
  String nome = stdin.readLineSync()!;

  print('Digite sua idade:');
  int idade = int.parse(stdin.readLineSync()!);

  int anoAtual = 2026;
  int anoNascimento = anoAtual - idade;

  print('\nOlá $nome, você tem $idade anos.');
  print('Você nasceu em $anoNascimento.');

  print('\nHistórico de idade:');

  for (int ano = anoNascimento; ano <= anoAtual; ano++) {
    int idadeNoAno = ano - anoNascimento;

    if (ano == anoNascimento) {
      print('No ano de $ano você nasceu!');
    } else if (ano == anoAtual) {
      print('No ano de $ano você tem $idadeNoAno anos.');
    } else {
      print('No ano de $ano você tinha $idadeNoAno anos.');
    }
  }

  int anosPara100 = 100 - idade;

  print('\nFaltam $anosPara100 anos para você completar 100 anos.');
}