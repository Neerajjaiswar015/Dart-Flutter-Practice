// word_counter.dart

// Import the 'dart:io' library to read user input from the console
import 'dart:io';

void main() {
  print('--- Word Frequency Counter ---');

  // stdout.write prints without moving to a new line, keeping the cursor next to the prompt
  stdout.write('Please enter a sentence: ');

  // Read the user's input.
  // stdin.readLineSync() returns a nullable String (String?), so we use ?? '' as a fallback
  String sentence = stdin.readLineSync() ?? '';

  // If the user just presses Enter without typing, exit early
  if (sentence.trim().isEmpty) {
    print("No words entered!");
    return;
  }

  // The .split(' ') method breaks the string into a List of individual words
  List<String> words = sentence.trim().split(' ');

  // A Map to store each word as a Key, and its count as the Value
  Map<String, int> wordFrequency = {};

  for (String word in words) {
    // Convert the word to lowercase so "Dart" and "dart" are counted as the same word
    String lowerCaseWord = word.toLowerCase();

    // If the word exists in the map, add 1. If it's null (doesn't exist yet), default to 0 and add 1.
    wordFrequency[lowerCaseWord] = (wordFrequency[lowerCaseWord] ?? 0) + 1;
  }

  print('\n--- Results ---');

  // Loop through the map to print the results
  wordFrequency.forEach((word, count) {
    print('$word: $count');
  });
}



// dart run "day1_dart_fundamentals/Word_freq.dart"
// run