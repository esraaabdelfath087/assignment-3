import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

int getMin(List<int> arr) {
  arr.sort();
  return arr.first;
}

void main() {
  print("Please Enter Array:");
  print(getMin(readArray()));
}