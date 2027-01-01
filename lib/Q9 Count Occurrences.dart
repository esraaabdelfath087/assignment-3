import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

void CountGeneral(List<int> arr) {
  for (int x in arr.toSet()) {
    print("$x->${arr.where((y) => y == x).length}");
  }
}

void main() {
  print("Please Enter Array:");
  CountGeneral(readArray());
}