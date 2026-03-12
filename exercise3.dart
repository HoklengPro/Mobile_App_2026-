Future<List<int>> fetchGrades() async {
  await Future.delayed(Duration(seconds: 2));
  return [85, 92, 78, 95, 88];
}

void main() async {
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
