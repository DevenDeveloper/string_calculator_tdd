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
    final negatives = <int>[];
    int sum = 0;
    
    for (final part in parts) {
      if (part.isNotEmpty) {
        final num = int.parse(part);
        if (num < 0) {
          negatives.add(num);
        } else if (num <= 1000) {
          sum += num;
        }
      }
    }
    
    if (negatives.isNotEmpty) {
      throw Exception('negatives not allowed: ${negatives.join(', ')}');
    }
    
    return sum;
  }
}
