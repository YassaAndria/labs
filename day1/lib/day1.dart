// const pi = 3.14;
// const name = "Yassa";
// //error

// final finalVariable = 'You can only set me once.';

import 'dart:io';

void main() {
  String name = "Yassa";
  int age = 23;
  double height = 1.80;
  bool isActive = true;

  int birthYear = DateTime.now().year - age;

  print("My name is $name");
  print("My age is $age");
  print("My height is $height");
  print("My birth year is $birthYear");
  print("Am I active? $isActive");

  String isAdult = (age >= 18) ? "Adult" : "Not Adult";
  print("Status: $isAdult");

  switch (height) {
    case 1.65:
      print("You are of short.");
      break;
    case 1.80:
      print("You are height average.");
      break;
    case 1.90:
      print("You are tall.");
      break;
    default:
      print("Height is unknown.");
  }
  ///////

  String calculateGrade(Map<String, int?> marks) {
    int total = 0;
    int count = 0;

    for (var subject in marks.keys) {
      int mark = marks[subject] ?? 0;
      total += mark;
      count++;
    }

    double average = total / count;

    if (average >= 90) {
      return "A+";
    } else if (average >= 80) {
      return "B";
    } else if (average >= 70) {
      return "C";
    } else if (average >= 60) {
      return "D";
    } else {
      return "F";
    }
  }

  Map<String, int?> marks = {
    "Math": 90,
    "Science": 90,
    "English": null,
    "History": 100,
  };

  String grade = calculateGrade(marks);

  print("Final Grade: $grade");

  ///////////////////////

  List prices = [100, 200, 300, 400];

  List pricesWithTax = prices.map((price) {
    return price * 1.10;
  }).toList();

  print("Original Prices: $prices");
  print("Prices with Tax: $pricesWithTax");
  Set categories = {"watch", "Mobile", "TV"};
  print("Categories: $categories");
  categories.add("Laptop");
  categories.add("Mobile");
  print("After Adding: $categories");

  double threshold = 100;
  int i = 0;

  while (i < prices.length) {
    if (prices[i] <= threshold) {
      prices.removeAt(i);
    } else {
      i++;
    }
  }
  print("Filtered Prices: $prices");

  /////////////////////////////////

  void checkLuckyNumber(input) {
    if (input is! int) {
      print(" input Not an integer");
      return;
    }

    int luckyNumber = input;

    print("Your lucky number is: $luckyNumber");

    for (int i = 1; i <= 20; i++) {
      if (luckyNumber % 2 != 0 && i % 2 == 0) {
        continue;
      }
      if (i == luckyNumber) {
        print("You won!");
        break;
      }
    }
  }

  print("Enter your lucky number:");
  String? input = stdin.readLineSync();
  int? number = int.tryParse(input ?? "");
  checkLuckyNumber(number);
  
  //////////////////////////////

double applyDiscount(double price, {double discount = 0.1}) =>
    price * (1 - discount);


  List<double> discountedPrices =
      prices.map((price) => applyDiscount(price)).toList();

  print("Discounted Prices: $discountedPrices");


  List<double> filteredPrices =
      discountedPrices.where((price) => price > 50).toList();

  print("Filtered Prices (>50): $filteredPrices");

  bool hasCheapItem =
      discountedPrices.any((price) => price < 50);

  print(hasCheapItem ? "Big Discount!" : "Regular Discount");




}
