// Day 1 — Exercise 1: Calculator
// Covers: variables & type inference, functions (positional/named/optional
// params), arrow functions, operators, control flow, null safety.

import 'dart:io';

double add(double a, double b) => a + b;
double subtract(double a, double b) => a - b;
double multiply(double a, double b) => a * b;

// Named + optional parameter: precision defaults to 2 if not given.
double? divide(double a, double b, {int precision = 2}) {
  if (b == 0) return null; // division by zero -> null instead of crashing
  final result = a / b;
  return double.parse(result.toStringAsFixed(precision));
}

double? readNumber(String prompt) {
  stdout.write(prompt);
  final input = stdin.readLineSync();
  return double.tryParse(input ?? '');
}

void main() {
  const validOperators = ['+', '-', '*', '/'];

  final x = readNumber('Enter first number: ');
  if (x == null) {
    print('That\'s not a valid number.');
    return;
  }

  final y = readNumber('Enter second number: ');
  if (y == null) {
    print('That\'s not a valid number.');
    return;
  }

  stdout.write('Enter an operator (${validOperators.join(' ')}): ');
  final op = stdin.readLineSync()?.trim();

  switch (op) {
    case '+':
      print('$x + $y = ${add(x, y)}');
      break;
    case '-':
      print('$x - $y = ${subtract(x, y)}');
      break;
    case '*':
      print('$x * $y = ${multiply(x, y)}');
      break;
    case '/':
      final result = divide(x, y, precision: 3);
      // ?? provides a fallback when result is null
      print('$x / $y = ${result ?? "undefined (division by zero)"}');
      break;
    default:
      print('Unknown operator: $op');
  }
}



// dart run "day1_dart_fundamentals/1_calculator.dart"
// run this in terminal