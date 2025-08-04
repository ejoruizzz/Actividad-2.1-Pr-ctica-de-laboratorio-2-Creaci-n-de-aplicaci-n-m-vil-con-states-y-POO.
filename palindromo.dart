import 'dart:io';

bool esPalindromo(String texto) {
  String normalizado = texto.toLowerCase();

  normalizado = normalizado.replaceAll(RegExp(r'[^a-z0-9]'), '');

  String invertida = normalizado.split('').reversed.join('');

  return normalizado == invertida;
}

void main() {
  print('Ingrese un texto para verificar si es palíndromo:');
  String entrada = stdin.readLineSync()!;

  if (esPalindromo(entrada)) {
    print('El texto ingresado ES un palíndromo.');
  } else {
    print('El texto ingresado NO es un palíndromo.');
  }
}
