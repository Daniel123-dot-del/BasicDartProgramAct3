import 'dart:io';

void main() {
  print('=== This is my Calculator ===');

  while (true) {
    stdout.write('Pakilagay ang unang numero: ');
    double num1 = double.parse(stdin.readLineSync()!);

    stdout.write('Pakilagay ang pangalawang numero: ');
    double num2 = double.parse(stdin.readLineSync()!);

    stdout.write('Pakilagay ang operators na gusto mo +, -, *, /: ');
    String operators = stdin.readLineSync()!;

    Choosen operation = Choosen();
    dynamic answer = operation.choosing(operators, num1, num2);
    result(operators, num1, num2, answer);

    stdout.write('Gusto mo pa ba mag-compute? (oo/hindi): ');
    String response = stdin.readLineSync()!.toLowerCase();
    if (response == 'hindi') {
      print('Salamat sa paggamit ng aking  calculator!');
      break;
    }
  }
}

class Choosen {
  dynamic choosing(String operators, double num1, double num2) {
    if (operators == '+') {
      return num1 + num2;
    } else if (operators == '-') {
      return num1 - num2;
    } else if (operators == '*') {
      return num1 * num2;
    } else if (operators == '/') {
      return num1 / num2;
    } else {
      print("Mali ka, mamili ka ulit pls lang");
      return null;
    }
  }
}

void result(String operators, double num1, double num2, dynamic answer) {
  print("Ang unang numero mo ay: $num1");
  print("Ang pangalawang numero mo ay: $num2");
  print("Gamit mo ang operator na '$operators'");

  if (answer != null && answer is num) {
    print("At ang sagot ay: ${answer.toStringAsFixed(2)}");
  } else {
    print("Walang valid na sagot.");
  }
}
