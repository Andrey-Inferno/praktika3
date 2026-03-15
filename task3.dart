import 'dart:io';

void printNumbers(int a, int b) {
  stdout.write("$a ");

  if (a == b) {
    return;
  }

  if (a < b) {
    printNumbers(a + 1, b);
  } else {
    printNumbers(a - 1, b);
  }
}

void main() {
  int a = 3;
  int b = 8;

  print("Числа от $a до $b:");
  printNumbers(a, b);
  print("");
}
