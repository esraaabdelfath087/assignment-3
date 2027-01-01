import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

void reverseArray(List<int> arr) {
  print(arr.reversed.join(" "));
}

void main() {
  print("Please Enter Array:");
  reverseArray(readArray());
}