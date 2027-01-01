import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

int CalculateEven(List<int> arr) {
  int sum = 0;
  for (int x in arr) {
    if (x % 2 == 0) sum += x;
  }
  return sum;
}

void main() {
  print("Please Enter Array:");
  print(CalculateEven(readArray()));
}