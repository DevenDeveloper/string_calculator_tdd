class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    
    List<String> delimiters = [','];
    String numbersToProcess = numbers;
    
    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      if (newlineIndex != -1) {
        final delimiterPart = numbers.substring(2, newlineIndex);
        // Check if delimiter is wrapped in brackets (e.g., [***] or [*][%])
        if (delimiterPart.startsWith('[')) {
          // Extract all delimiters from brackets
          delimiters = [];
          final regex = RegExp(r'\[([^\]]+)\]');
          final matches = regex.allMatches(delimiterPart);
          for (final match in matches) {
            delimiters.add(match.group(1)!);
          }
        } else {
          delimiters = [delimiterPart];
        }
        numbersToProcess = numbers.substring(newlineIndex + 1);
      }
    }
    
    // Replace newline with comma for consistent splitting
    numbersToProcess = numbersToProcess.replaceAll('\n', ',');
    
    // Create regex pattern that matches any of the delimiters
    final delimiterPattern = delimiters.map((d) => RegExp.escape(d)).join('|');
    final parts = numbersToProcess.split(RegExp(delimiterPattern));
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
