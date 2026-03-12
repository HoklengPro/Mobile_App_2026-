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

void main() {
  var s1 = Student('Alice', 3.8, 2);
  var s2 = Student('Bob', null, 3);
  var s3 = Student.unknown();

  print('${s1.name} (Year ${s1.year}) - ${s1.status()}');
  print('${s2.name} (Year ${s2.year}) - ${s2.status()}');
  print('${s3.name} (Year ${s3.year}) - ${s3.status()}');
}
