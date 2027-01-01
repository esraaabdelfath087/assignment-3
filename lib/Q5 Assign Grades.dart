import 'dart:io';

List<int> readArray() {
  String line = stdin.readLineSync().toString();
  line = line.replaceAll("[", "").replaceAll("]", "");
  return line.split(",").map((x) => int.parse(x.trim())).toList();
}

void assignGrades(List<int> scores) {
  List<int> sorted = [...scores];
  sorted.sort();
  int best = sorted.last;

  for (int i = 0; i < scores.length; i++) {
    int s = scores[i];
    String grade = "F";
    if (s >= best - 10) {
      grade = "A";
    } else if (s >= best - 20) {
      grade = "B";
    } else if (s >= best - 30) {
      grade = "C";
    } else if (s >= best - 40) {
      grade = "D";
    }
    print("Student ${i + 1} score is $s and grade is $grade");
  }
}

void main() {
  print("Please Enter Score Array:");
  assignGrades(readArray());
}