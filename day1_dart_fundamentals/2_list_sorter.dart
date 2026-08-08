// Day 1 — Exercise 2: List Sorter
// Covers: List collection, common methods (map, where, forEach), for/while
// loops, and writing a sort algorithm by hand vs using the built-in sort.

List<int> bubbleSort(List<int> input) {
  final list = List<int>.from(input); // copy so the original isn't mutated
  var n = list.length;
  var swapped = true;
  while (swapped) {
    swapped = false;
    for (var i = 0; i < n - 1; i++) {
      if (list[i] > list[i + 1]) {
        final temp = list[i];
        list[i] = list[i + 1];
        list[i + 1] = temp;
        swapped = true;
      }
    }
    n--;
  }
  return list;
}

void main() {
  final numbers = [42, 7, 19, 3, 88, 15, 4];

  print('Original:      $numbers');
  print('Bubble sorted: ${bubbleSort(numbers)}');
  print('Built-in sort: ${[...numbers]..sort()}');

  final evens = numbers.where((n) => n.isEven).toList();
  final doubled = numbers.map((n) => n * 2).toList();
  var sum = 0;
  numbers.forEach((n) => sum += n);

  print('Evens:   $evens');
  print('Doubled: $doubled');
  print('Sum:     $sum');
  print('Max:     ${numbers.reduce((a, b) => a > b ? a : b)}');
}
