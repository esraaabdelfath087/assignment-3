import 'dart:io';

void containsValue(List<int> arr, int target) {
  if (arr.contains(target)) {
    print("yes");
  } else {
    print("no");
  }
}

void main() {
  print("Please Enter Array:");
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  List<int> arr = line.split(",").map((x) => int.parse(x.trim())).toList();

  int target = int.parse(stdin.readLineSync().toString());

  containsValue(arr, target);
}