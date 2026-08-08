// Day 1 — Exercise 3: Grade Checker
// Covers: if/else, switch, functions with a positional + optional param.

import 'dart:io';

String letterGrade(int score) {
  if (score >= 90) {
    return 'A';
  } else if (score >= 80) {
    return 'B';
  } else if (score >= 70) {
    return 'C';
  } else if (score >= 60) {
    return 'D';
  } else {
    return 'F';
  }
}

String remark(String grade) {
  switch (grade) {
    case 'A':
      return 'Excellent';
    case 'B':
      return 'Good';
    case 'C':
      return 'Satisfactory';
    case 'D':
      return 'Needs improvement';
    default:
      return 'Failing';
  }
}

String? scoreRangeForGrade(String grade) {
  switch (grade.toUpperCase()) {
    case 'A':
      return '90-100';
    case 'B':
      return '80-89';
    case 'C':
      return '70-79';
    case 'D':
      return '60-69';
    case 'F':
      return '0-59';
    default:
      return null;
  }
}

void main() {
  print('Enter a score (0-100) to see its grade,');
  print('or a grade (A/B/C/D/F) to see its score range.');
  print('Enter a blank line to quit.\n');

  while (true) {
    stdout.write('> ');
    final input = stdin.readLineSync()?.trim();
    if (input == null || input.isEmpty) break;

    final score = int.tryParse(input);
    if (score != null) {
      if (score < 0 || score > 100) {
        print('Score must be between 0 and 100.');
        continue;
      }
      final grade = letterGrade(score);
      print('Score $score -> Grade $grade (${remark(grade)})');
      continue;
    }

    if (input.length == 1) {
      final range = scoreRangeForGrade(input);
      if (range != null) {
        print('Grade ${input.toUpperCase()} -> Score range $range');
        continue;
      }
    }

    print('Enter a number 0-100 or a letter grade A-F.');
  }
}

// dart run "day1_dart_fundamentals/3_grade_checker.dart"
// to run the script
