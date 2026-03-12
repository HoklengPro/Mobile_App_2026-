// === Exercise 1 ===
class Student {
  String name;
  double? gpa;
  int year;

  Student(this.name, this.gpa, this.year);

  Student.unknown()
      : name = 'Unknown',
        gpa = null,
        year = 1;

  String status() => 'GPA: ${gpa?.toString() ?? 'Not Available'}';
}

// === Exercise 2 ===
Map<String, int> summarize(List<int> numbers) => {
      'sum': numbers.reduce((a, b) => a + b),
      'min': numbers.reduce((a, b) => a < b ? a : b),
      'max': numbers.reduce((a, b) => a > b ? a : b),
    };

// === Exercise 3 ===
Future<List<int>> fetchGrades() async {
  await Future.delayed(Duration(seconds: 2));
  return [85, 92, 78, 95, 88];
}

// === Single main() ===
void main() async {
  // Exercise 1
  var s1 = Student('Alice', 3.8, 2);
  var s2 = Student('Bob', null, 3);
  var s3 = Student.unknown();
  print('--- Exercise 1 ---');
  print('${s1.name} (Year ${s1.year}) - ${s1.status()}');
  print('${s2.name} (Year ${s2.year}) - ${s2.status()}');
  print('${s3.name} (Year ${s3.year}) - ${s3.status()}');

  // Exercise 2
  var numbers = [10, 25, 3, 47, 18];
  var result = summarize(numbers);
  print('\n--- Exercise 2 ---');
  print('Numbers: $numbers');
  print('Sum: ${result['sum']}');
  print('Min: ${result['min']}');
  print('Max: ${result['max']}');

  // Exercise 3
  print('\n--- Exercise 3 ---');
  try {
    print('Fetching grades...');
    var grades = await fetchGrades();
    var average = grades.reduce((a, b) => a + b) / grades.length;
    print('Grades: $grades');
    print('Average: ${average.toStringAsFixed(1)}');
  } catch (e) {
    print('Error fetching grades: $e');
  }
}
