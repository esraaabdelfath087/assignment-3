import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

void analyzeScores(List<int> scores) {
  int sum = 0;
  for (int s in scores) {
    sum += s;
  }
  double avg = sum / scores.length;

  print("Above average:${scores.where((s) => s > avg).length}");
  print("Below average:${scores.where((s) => s < avg).length}");
  print("Equal average:${scores.where((s) => s == avg).length}");
}

void main() {
  print("Please Enter Array:");
  analyzeScores(readArray());
}