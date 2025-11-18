// Experiment 1b: Simple Dart Program to understand language basics

void main() {
  // Variables and Data Types
  print('=== Dart Language Basics ===\n');
  
  // 1. Variables
  var name = 'Flutter Developer';
  int age = 25;
  double height = 5.9;
  bool isStudent = true;
  
  print('1. Variables:');
  print('Name: $name');
  print('Age: $age');
  print('Height: $height');
  print('Is Student: $isStudent\n');
  
  // 2. Lists
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  print('2. Lists:');
  print('Fruits: $fruits');
  print('First fruit: ${fruits[0]}\n');
  
  // 3. Maps
  Map<String, dynamic> person = {
    'name': 'John Doe',
    'age': 30,
    'city': 'New York'
  };
  print('3. Maps:');
  print('Person: $person');
  print('Person name: ${person['name']}\n');
  
  // 4. Functions
  print('4. Functions:');
  int sum = addNumbers(10, 20);
  print('Sum of 10 and 20: $sum');
  print('Product of 5 and 6: ${multiplyNumbers(5, 6)}\n');
  
  // 5. Control Flow
  print('5. Control Flow:');
  checkNumber(15);
  checkNumber(25);
  
  // 6. Loops
  print('\n6. Loops:');
  print('For loop:');
  for (int i = 1; i <= 5; i++) {
    print('  Count: $i');
  }
  
  print('\nFor-in loop:');
  for (String fruit in fruits) {
    print('  Fruit: $fruit');
  }
  
  // 7. Classes and Objects
  print('\n7. Classes and Objects:');
  Student student = Student('Alice', 20, 'Computer Science');
  student.displayInfo();
  
  // 8. Null Safety
  print('\n8. Null Safety:');
  String? nullableString;
  print('Nullable string: $nullableString');
  nullableString = 'Now it has a value';
  print('After assignment: $nullableString');
}

// Function with return type
int addNumbers(int a, int b) {
  return a + b;
}

// Arrow function
int multiplyNumbers(int a, int b) => a * b;

// Function with conditional logic
void checkNumber(int number) {
  if (number < 20) {
    print('  Number $number is less than 20');
  } else if (number == 20) {
    print('  Number $number is equal to 20');
  } else {
    print('  Number $number is greater than 20');
  }
}

// Class definition
class Student {
  String name;
  int age;
  String course;
  
  Student(this.name, this.age, this.course);
  
  void displayInfo() {
    print('  Student Name: $name');
    print('  Age: $age');
    print('  Course: $course');
  }
}

