import 'dart:io';

void main() {
  if (!isLoggedIn) {
    login();
  }
  // Run all tutorial sections
  variablesTutorial();
  collectionsTutorial();
  functionsTutorial();
  controlFlowTutorial();
  classesTutorial();
  exceptionHandlingTutorial();
  practiceExercise();
}

bool isLoggedIn = false;
String username = 'Robiul';
int password = 123;

void login() {
  stdout.write('Enter Your Username: ');
  String? inputName = stdin.readLineSync();

  stdout.write('Enter Your Password: ');
  int inputPass = int.parse(stdin.readLineSync()!);

  if (inputName == username && inputPass == password) {
    isLoggedIn = true;
    print('Login Successful!');
  } else {
    print('Invalid username or password!');
  }
}

// =============================================
// COMPLETE DART TUTORIAL - ALL IN ONE FILE
// =============================================


// =============================================
// 1. VARIABLES AND DATA TYPES
// =============================================
void variablesTutorial() {
  print("1. VARIABLES AND DATA TYPES");
  print("=" * 30);

  // Basic variables
  var name = 'John'; // Type inference
  String greeting = 'Hello'; // Explicit type
  int age = 25;
  double height = 5.9;
  bool isStudent = true;

  print('Basic Variables:' + name);
  print('Name: $name, Type: ${name.runtimeType}');
  print('Age: $age, Type: ${age.runtimeType}');
  print('Height: $height, Type: ${height.runtimeType}');
  print('Is Student: $isStudent, Type: ${isStudent.runtimeType}');

  // Dynamic and final
  dynamic dynamicVar = 'Hello';
  print('\nDynamic variable: $dynamicVar (${dynamicVar.runtimeType})');
  dynamicVar = 100;
  print('Now dynamic variable: $dynamicVar (${dynamicVar.runtimeType})');

  final finalName = 'Alice';
  const double pi = 3.14159;
  print('Final: $finalName, Const: $pi');

  // Null safety
  String? nullableString = null;
  String nonNullableString = 'Cannot be null';

  print('\nNull Safety:');
  print('Nullable: $nullableString');
  print('Non-nullable: $nonNullableString');

  // Null-aware operators
  String? possibleNull;
  String result = possibleNull ?? 'Default Value';
  print('Null-aware result: $result');

  print('\n');
}

// =============================================
// 2. COLLECTIONS
// =============================================
void collectionsTutorial() {
  print("2. COLLECTIONS");
  print("=" * 30);

  // Lists
  List<String> fruits = ['Apple', 'Banana', 'Orange'];
  var numbers = [1, 2, 3, 4, 5];

  print('Lists:');
  print('Fruits: $fruits');
  print('Numbers: $numbers');

  // List operations
  fruits.add('Mango');
  fruits.addAll(['Grapes', 'Pineapple']);
  print('After adding: $fruits');

  fruits.remove('Banana');
  print('After removing Banana: $fruits');

  // List mapping
  var upperCaseFruits = fruits.map((f) => {f.toUpperCase() + ' ABC'}).toList();

  // var uppar = [];
  // for (var element in fruits) {
  //   uppar.add(element.toUpperCase() + " ABC");
  // }

  print('Uppercase fruits: $upperCaseFruits');

  // Sets
  Set<String> countries = {'USA', 'UK', 'Japan', 'USA'};
  print('\nSets (unique elements):');
  print('Countries: $countries');

  // Set operations
  Set<int> setA = {1, 2, 3, 4};
  Set<int> setB = {3, 4, 5, 6};
  print('Set A: $setA, Set B: $setB');
  print('Union: ${setA.union(setB)}');
  print('Intersection: ${setA.intersection(setB)}');
  print('Difference A-B: ${setA.difference(setB)}');

  // Maps
  Map<String, int> ages = {'John': 25, 'Alice': 30, 'Bob': 35};

  print('\nMaps (key-value pairs):');
  print('Ages: $ages');
  print('John\'s age: ${ages['John']}');

  // Map operations
  ages['Charlie'] = 28; // add new value
  ages['John'] = 26; // change value
  print('After updates: $ages');

  ages.forEach((key, value) {
    print(' $key is $value years old');
  });

  for (var key in ages.keys) {
    print(key + ' value ' + ages[key].toString());
  }

  print('\n');
}

// =============================================
// 3. FUNCTIONS/METHODS
// =============================================
void functionsTutorial() {
  print("3. FUNCTIONS AND METHODS");
  print("=" * 30);

  // Basic function calls
  greet('John');
  int sum = add(5, 3);
  print('Sum of 5 and 3: $sum');

  // Functions with different parameters
  printInfo('Alice');
  printInfo('Bob', 30);
  printInfo('Charlie', 27, 'Engineer');

  // Named parameters
  createUser('John', age: 25, isActive: true);
  createUser('Alice', isActive: true, age: 50); // Optional parameters

  // Arrow functions
  print('Square of 5: ${square(5)}');
  print('Is 20 adult? ${isAdult(20)}');

  // Higher-order functions
  var numbers = [1, 2, 3, 4, 5];
  print('\nHigher-order functions:');
  print('Original numbers: $numbers');

  var doubled = numbers.map((n) => n * 2);
  print('Doubled: $doubled');

  var evens = numbers.where((n) => n % 2 == 0);
  print('Even numbers: $evens');

  // Function as first-class citizen
  var operation = multiply;
  print('Multiplication result: ${operation(4, 5)}');

  // Passing function as parameter
  calculate(10, 5, add);
  calculate(10, 5, multiply);

  print('\n');
}

// Basic function definitions
void greet(String name) {
  print('Hello, $name!');
}

int add(int a, int b) {
  return a + b;
}

void printInfo(String name, [int age = 25, String? job]) {
  print('Name: $name, Age: $age, Job: $job');
}

void createUser(String name, {int? age, bool isActive = false}) {
  print('User created - Name: $name, Age: $age, Active: $isActive');
}

int square(int x) => x * x;

bool isAdult(int age) => age >= 18;
int multiply(int a, int b) => a * b;

void calculate(int a, int b, Function operation) {
  var result = operation(a, b);
  print('Calculation result: $result');
}

// =============================================
// 4. CONTROL FLOW
// =============================================
void controlFlowTutorial() {
  // var result = age >= 18 ? "Adult" : "Minor";
  // print(result);

  String? name;
  var finalName = name ?? "Guest";
  print(finalName); // Guest

  print("4. CONTROL FLOW");
  print("=" * 30);

  // If-else statements
  int score = 85;
  String grade;

  if (score >= 90) {
    grade = 'A';
  } else if (score >= 80) {
    grade = 'B';
  } else if (score >= 70) {
    grade = 'C';
  } else {
    grade = 'F';
  }
  print('Score: $score, Grade: $grade');

  // Switch statement
  String day = 'Monday';
  print('Day: $day');
  switch (day) {
    case 'Monday':
      print('Start of work week');
      break;
    case 'Friday':
      print('Weekend is near!');
      break;
    default:
      print('Regular day');
  }

  // Ternary operator
  String status = score >= 60 ? 'Pass' : 'Fail';
  print('Status: $status');

  // Loops
  var numbers = [1, 2, 3, 4, 5];

  print('\nLoops:');
  print('For loop:');
  for (int i = 0; i < numbers.length; i++) {
    print('  Index $i: ${numbers[i]}');
  }

  print('For-in loop:');
  for (var number in numbers) {
    print('  Number: $number');
  }

  print('While loop:');
  int count = 0;
  while (count < 3) {
    print('  Count: $count');
    count++;
  }

  print('Loop control (continue/break):');
  for (var number in numbers) {
    if (number == 3) continue; // Skip 3
    if (number == 5) break; // Stop at 5
    print('  Processing: $number');
  }

  print('\n');
}

// =============================================
// 5. CLASSES AND OBJECTS
// =============================================
void classesTutorial() {
  print("5. CLASSES AND OBJECTS");
  print("=" * 30);

  // Creating objects
  var person1 = Person('John', 25);
  var person2 = Person('Alice', 30);
  var newborn = Person.newborn('Baby');
  var newborn1 = Person.defaultConstructor();

  print('Person objects:');
  person1.introduce();
  person2.introduce();
  newborn.introduce();
  newborn1.introduce();



  // Using getters and setters
  print('${person1.name} is ${person1.ageStatus}');
  person1._age = 26;
  person1.introduce();

  // Inheritance
  var student = Student('Bob', 20, 'Computer Science');
  var employee = Employee('Carol', 35, 50000);

  print('\nInheritance:');
  student.introduce();
  student.study();

  employee.introduce();
  employee.work();

  print('\n');
}

class Person {
  String name;
  int _age;

  // Named default constructor
  Person.defaultConstructor() : name = "Unknown", _age = 0 {
    print("Default Constructor Called");
  }

  // Main parameterized constructor
  Person(this.name, this._age);

  // Named constructor (redirecting)
  Person.newborn(String name) : this(name, 0);

  Person.abc(String name) : this(name, 0);

  // Method
  void introduce() {
    print("Hello, I'm $name and I'm $_age years old.");
  }

  // Getter
  String get ageStatus => _age >= 18 ? "adult" : "minor";

  int get age => _age;

// Setter example (commented)
// set ageValue(int value) {
//   if (value >= 0) {
//     age = value;
//   }
// }
}

// class Person {
//   String name;
//   int age;

//   // Constructor
//   Person(this.name, this.age);

//   // Named constructor
//   Person.newborn(String name) : this(name, 0);

//   // Method
//   void introduce() {
//     print('Hello, I\'m $name and I\'m $age years old.');
//   }

//   // Getter
//   String get ageStatus => age >= 18 ? 'adult' : 'minor';

//   // Setter
//   // set age(int value) {
//   //   if (value >= 0) {
//   //     age = value;
//   //   }
//   // }
// }

class Student extends Person {
  String major;

  Student(String name, int age, this.major) : super(name, age);

  void study() {
    print('$name is studying $major');
  }

  @override
  void introduce() {
    print('I\'m $name, a $major student (age: $age)');
  }
}

class Employee extends Person {
  double salary;

  Employee(String name, int age, this.salary) : super(name, age);

  void work() {
    print('$name is working with salary \$$salary');
  }

  @override
  void introduce() {
    print('I\'m $name, an employee earning \$$salary (age: $age)');
  }
}

// =============================================
// 6. EXCEPTION HANDLING
// =============================================
void exceptionHandlingTutorial() {
  print("6. EXCEPTION HANDLING");
  print("=" * 30);

  // Basic try-catch
  print('Basic exception handling:');
  try {
    var result = divide(10, 0);
    print('Result: $result');
  } catch (e) {
    print('Error: $e');
  }

  // Specific exception handling
  print('\nSpecific exception handling:');
  try {
    var number = int.parse('abc'); // This will fail
    print('Number: $number');
  } on FormatException {
    print('Invalid number format!');
  } catch (e) {
    print('Other error: $e');
  } finally {
    print('Finally block always executes');
  }

  // Custom exception
  print('\nCustom exception:');
  try {
    validateAge(15);
  } on InvalidAgeException catch (e) {
    print('Custom error: ${e.message}');
  }

  try {
    validateAge(20);
  } on InvalidAgeException catch (e) {
    print('Custom error: ${e.message}');
  }

  print('\n');
}

double divide(int a, int b) {
  if (b == 0) {
    throw DivisionByZeroError();
  }
  return a / b;
}

class DivisionByZeroError {}

class InvalidAgeException implements Exception {
  final String message;
  InvalidAgeException(this.message);

  @override
  String toString() => 'InvalidAgeException: $message';
}

void validateAge(int age) {
  if (age < 18) {
    throw InvalidAgeException('Age must be at least 18 (provided: $age)');
  }
  print('Valid age: $age');
}

// =============================================
// 7. PRACTICE EXERCISE - LIBRARY MANAGEMENT
// =============================================
void practiceExercise() {
  print("7. PRACTICE EXERCISE - LIBRARY MANAGEMENT");
  print("=" * 30);

  // Create library system
  var library = Library();

  // Add books
  library.addBook(Book('Dart Programming', 'John Doe', 2023));
  library.addBook(Book('Flutter Guide', 'Jane Smith', 2024));
  library.addBook(Book('Advanced Dart', 'Bob Wilson', 2022));
  library.addBook(Book('Dart for Beginners', 'John Doe', 2023));

  // Display all books
  library.displayBooks();

  // Find books by author
  var johnsBooks = library.findBooksByAuthor('John Doe');
  print('\nBooks by John Doe:');
  for (var book in johnsBooks) {
    print('- ${book.title} (${book.year})');
  }

  // Borrow and return books
  print('\nBook borrowing:');
  var firstBook = library.books[0];
  firstBook.borrow();
  firstBook.displayInfo();

  firstBook.returnBook();
  firstBook.displayInfo();

  // Statistics
  print('\nLibrary Statistics:');
  print('Total books: ${library.totalBooks}');
  print('Available books: ${library.availableBooks}');
  print('Borrowed books: ${library.borrowedBooks}');
}

class Book {
  String title;
  String author;
  int year;
  bool isAvailable = true;

  Book(this.title, this.author, this.year);

  void displayInfo() {
    var status = isAvailable ? 'Available' : 'Borrowed';
    print('"$title" by $author ($year) - $status');
  }

  void borrow() {
    if (!isAvailable) {
      print('"$title" is already borrowed!');
      return;
    }
    isAvailable = false;
    print('"$title" has been borrowed');
  }

  void returnBook() {
    if (isAvailable) {
      print('"$title" is already available!');
      return;
    }
    isAvailable = true;
    print('"$title" has been returned');
  }
}

class Library {
  List<Book> books = [];

  void addBook(Book book) {
    books.add(book);
    print('Added to library: "${book.title}"');
  }

  void displayBooks() {
    print('\nAll Library Books:');
    for (var book in books) {
      book.displayInfo();
    }
  }

  List<Book> findBooksByAuthor(String author) {
    return books.where((book) => book.author == author).toList();
  }

  int get totalBooks => books.length;
  int get availableBooks => books.where((book) => book.isAvailable).length;
  int get borrowedBooks => totalBooks - availableBooks;
}

// =============================================
// RUN THE COMPLETE TUTORIAL
// =============================================


// void totalVariable() {
//   print("=== Dart Variables (All-in-One) ===\n");

//   // -------------------------
//   // 1. var (type is inferred)
//   // -------------------------
//   var name = "Saiful";       // String
//   var age = 25;              // int
//   print("Name: $name, Age: $age");

//   // -------------------------------------
//   // 2. dynamic (can change the data type)
//   // -------------------------------------
//   dynamic value = 10;
//   print("Dynamic initial: $value");
//   value = "Now I am a String";
//   print("Dynamic changed: $value\n");

//   // -------------------------------------
//   // 3. Explicit type variables
//   // -------------------------------------
//   String city = "Dhaka";
//   int year = 2025;
//   double price = 99.99;
//   bool isActive = true;
//   print("City: $city, Year: $year, Price: $price, Active: $isActive\n");

//   // ------------------------------------------------------------
//   // 4. final (runtime constant, cannot change once assigned)
//   // ------------------------------------------------------------
//   final today = DateTime.now();
//   print("Final today: $today");

//   // ------------------------------------------------------------
//   // 5. const (compile-time constant)
//   // ------------------------------------------------------------
//   const pi = 3.1416;
//   const appName = "My Dart App";
//   print("Const pi: $pi, App Name: $appName\n");

//   // ------------------------------------------------------------
//   // 6. late (initialize later, but must initialize before use)
//   // ------------------------------------------------------------
//   late String lateValue;
//   lateValue = "I was assigned later!";
//   print("Late value: $lateValue\n");

//   // ------------------------------------------------------------
//   // 7. Nullable variables (can hold null)
//   // ------------------------------------------------------------
//   String? nickname = null;
//   print("Nickname: $nickname");
//   nickname = "Safi";
//   print("Nickname updated: $nickname\n");

//   // ------------------------------------------------------------
//   // 8. Using var + final + const together
//   // ------------------------------------------------------------
//   var product = "Laptop";     // inferred String
//   final createdAt = DateTime.now(); // runtime constant
//   const version = 1.0;        // compile-time constant

//   print("Product: $product");
//   print("Created At: $createdAt");
//   print("Version: $version\n");

//   print("=== End of All-in-One Dart Variables Demo ===");
// }