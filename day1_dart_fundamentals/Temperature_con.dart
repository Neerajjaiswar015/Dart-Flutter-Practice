// temp_converter.dart

import 'dart:io';

double celsiusToFahrenheit(double celsius) {
  return (celsius * 9 / 5) + 32;
}

double fahrenheitToCelsius(double fahrenheit) {
  return (fahrenheit - 32) * 5 / 9;
}

void main() {
  print('--- Temperature Converter ---');

  // 1. Get Celsius input from the user
  stdout.write('Enter a temperature in Celsius: ');
  String? inputC = stdin.readLineSync();

  // Attempt to convert the String input into a double
  double? currentCelsius = double.tryParse(inputC ?? '');

  if (currentCelsius != null) {
    double convertedToF = celsiusToFahrenheit(currentCelsius);
    print('$currentCelsius°C is ${convertedToF.toStringAsFixed(1)}°F\n');
  } else {
    print('Invalid input. Please enter a valid number.\n');
  }

  // 2. Get Fahrenheit input from the user
  stdout.write('Enter a temperature in Fahrenheit: ');
  String? inputF = stdin.readLineSync();

  // Attempt to convert the String input into a double
  double? currentFahrenheit = double.tryParse(inputF ?? '');

  if (currentFahrenheit != null) {
    double convertedToC = fahrenheitToCelsius(currentFahrenheit);
    print('$currentFahrenheit°F is ${convertedToC.toStringAsFixed(1)}°C');
  } else {
    print('Invalid input. Please enter a valid number.');
  }
}

// dart run "day1_dart_fundamentals/Temperature_con.dart"
// run
