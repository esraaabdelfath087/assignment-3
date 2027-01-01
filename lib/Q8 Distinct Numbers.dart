import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

void getDistinctNumbers(List<int> arr) {
  Set<int> distinct = arr.toSet();
  print("The number of distinct number is ${distinct.length}");
  print("The distinct numbers are: ${distinct.join(" ")}");
}

void main() {
  print("Please Enter Array:");
  getDistinctNumbers(readArray());
}