import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

int getSecondSmallest(List<int> arr) {
  List<int> list = arr.toSet().toList();
  list.sort();
  return list[1];
}

void main() {
  print("Please Enter Array:");
  print(getSecondSmallest(readArray()));
}