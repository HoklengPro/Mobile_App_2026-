// Exercise 1 — Control Flow: classifyScores

Map<String, int> classifyScores(List<int> scores) {
  Map<String, int> grades = {'A': 0, 'B': 0, 'C': 0, 'D': 0, 'F': 0};

  for (var score in scores) {
    String grade = switch (score) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _ => 'F',
    };
    grades[grade] = grades[grade]! + 1;
  }

  return grades;
}

void main() => runExercise1();

void runExercise1() {
  List<int> scores = [95, 82, 67, 91, 73, 58, 88, 45, 76, 99, 95, 93];
  Map<String, int> result = classifyScores(scores);
  print(result);
  // Expected: {A: 3, B: 2, C: 2, D: 1, F: 2}
}
