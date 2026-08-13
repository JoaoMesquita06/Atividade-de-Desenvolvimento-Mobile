import 'dart:io';

void main() {
  print('Converse com Bob.');
  print('Digite uma mensagem:');

  String mensagem = stdin.readLineSync() ?? '';

  if (mensagem.isEmpty) {
    print('Tudo bem. Seja desse jeito!');
    return;
  }

  bool pergunta = mensagem.endsWith('?');
  bool grito = mensagem == mensagem.toUpperCase() &&
      mensagem.contains(RegExp(r'[A-ZÁÉÍÓÚÀÃÕÂÊÔÇ]'));

  if (pergunta && grito) {
    print('Calma, eu sei o que estou fazendo!');
  } else if (grito) {
    print('Uau, relaxe!');
  } else if (pergunta) {
    print('Ok.');
  } else {
    print('Tanto faz');
  }
}