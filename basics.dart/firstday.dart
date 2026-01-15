import 'dart:io';

void main(List<String> args) {
  bool isRuning = true;

  while (isRuning) {
    print("\n=== حاسبة بسيطة ===");

    print(" Enter the first number : ");

    double num1 = double.parse(stdin.readLineSync()!);

    print('Enter the second number :');

    double num2 = double.parse(stdin.readLineSync()!);

    print("Enter the operation (+, -, *, /): ");

    String? Operation = stdin.readLineSync();

    switch (Operation) {
      case '+':
        Add(num1, num2);
        break;

      case '-':
        Subtract(num1, num2);
        break;

      case '*':
        Multiply(num1, num2);
        break;

      case '/':
        Divide(num1, num2);
        break;

      default:
        print("Choose a correct option !! ");
    }
    print("\nDo you want another calculation? (yes/no): ");
    String? choice = stdin.readLineSync();

    if (choice?.toLowerCase() != 'yes') {
      isRuning = false;
      print("Thank you! Goodbye 👋");
    }
  }

  isRuning = false;
}

void Add(double num1, double num2) {
  double result = num1 + num2;

  print("The Result = ${result}");
}

void Subtract(double num1, double num2) {
  double result = num1 - num2; // بسيطة!
  print("The Result = $result");
}

void Multiply(double num1, double num2) {
  double result = num1 * num2;

  print("The Result = $result");
}

void Divide(double num1, double num2) {
  if (num2 != 0) {
    double result = num1 / num2;
    print("The Result = $result");
  } else {
    print("Error: Cannot divide by zero!");
  }
}
