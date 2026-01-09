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
        final delimiterPart = numbers.substring(2, newlineIndex);
        // Check if delimiter is wrapped in brackets (e.g., [***])
        if (delimiterPart.startsWith('[') && delimiterPart.endsWith(']')) {
          delimiter = delimiterPart.substring(1, delimiterPart.length - 1);
        } else {
          delimiter = delimiterPart;
        }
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
