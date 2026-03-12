Map<String, int> summarize(List<int> numbers) => {
      'sum': numbers.reduce((a, b) => a + b),
      'min': numbers.reduce((a, b) => a < b ? a : b),
      'max': numbers.reduce((a, b) => a > b ? a : b),
    };

void main() {
  var numbers = [10, 25, 3, 47, 18];
  var result = summarize(numbers);

  print('Numbers: $numbers');
  print('Sum: ${result['sum']}');
  print('Min: ${result['min']}');
  print('Max: ${result['max']}');
}
