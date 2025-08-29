class Calculator {
  int add(String numbers) {

    if (numbers.isEmpty){
      print('0');
      return 0;
    }

    String delimiter = ',';

    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final delimiterLineEnd = numbers.indexOf('\n');
      delimiter = numbers.substring(2, delimiterLineEnd);
      numbers = numbers.substring(delimiterLineEnd + 1);
    }

    // Replace newlines with delimiter
    numbers = numbers.replaceAll('\n', delimiter);

    // Split into number strings
    List<String> numStrings = numbers.split(delimiter);

    // Convert to integers
    List<int> integers = numStrings.map((e) => int.parse(e)).toList();

    // Check for negatives
    List<int> negatives = integers.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      String message = 'negative numbers not allowed: ${negatives.join(",")}';
      print(message);
      throw Exception(message);
    }

    // Sum the numbers
    int sum= integers.fold(0, (sum, n) => sum + n);
    print(sum.toString());
    return sum;
  }
}
