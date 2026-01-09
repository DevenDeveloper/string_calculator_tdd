class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    
    String delimiter = ',';
    String numbersToProcess = numbers;
    
    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      if (newlineIndex != -1) {
        delimiter = numbers.substring(2, newlineIndex);
        numbersToProcess = numbers.substring(newlineIndex + 1);
      }
    }
    
    // Replace newline with delimiter for consistent splitting
    numbersToProcess = numbersToProcess.replaceAll('\n', delimiter);
    
    final parts = numbersToProcess.split(delimiter);
    int sum = 0;
    for (final part in parts) {
      if (part.isNotEmpty) {
        sum += int.parse(part);
      }
    }
    return sum;
  }
}
