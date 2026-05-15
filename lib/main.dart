import 'dart:io';
import 'dart:math';

void main() {
  List<String> studentNames = [];
  List<List<double>> allGrades = [];

  print("Enter the number of students:");
  int numStudents = getValidIntegerInput();
  
  for (int i = 0; i < numStudents; i++) {
    print("\nEnter name for student ${i + 1}:");
    String name = stdin.readLineSync() ?? "";
    while (name.trim().isEmpty) {
      print("Name cannot be empty. Please enter a valid name:");
      name = stdin.readLineSync() ?? "";
    }
    studentNames.add(name);
    
    print("Enter number of subjects for $name:");
    int numSubjects = getValidIntegerInput();
    
    List<double> subjectGrades = [];
    for (int j = 0; j < numSubjects; j++) {
      print("Enter grade for subject ${j + 1}:");
      double grade = getValidDoubleInput();
      subjectGrades.add(grade);
    }
    allGrades.add(subjectGrades);
  }
  
  while (true) {
    print("\n" + "=" * 40);
    print("MENU");
    print("=" * 40);
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");
    print("=" * 40);
    print("Choose an option (1-3):");
    
    String? choice = stdin.readLineSync();
    
    if (choice == "1") {
      showAllResults(studentNames, allGrades);
    } else if (choice == "2") {
      searchStudent(studentNames, allGrades);
    } else if (choice == "3") {
      print("Exiting program... Goodbye!");
      break;
    } else {
      print("Invalid option! Please enter 1, 2, or 3.");
    }
  }
}

int getValidIntegerInput() {
  while (true) {
    try {
      int input = int.parse(stdin.readLineSync() ?? "");
      if (input > 0) {
        return input;
      } else {
        print("Please enter a positive number:");
      }
    } catch (e) {
      print("Invalid input! Please enter a valid number:");
    }
  }
}

double getValidDoubleInput() {
  while (true) {
    try {
      double input = double.parse(stdin.readLineSync() ?? "");
      if (input >= 0 && input <= 100) {
        return input;
      } else {
        print("Please enter a grade between 0 and 100:");
      }
    } catch (e) {
      print("Invalid input! Please enter a valid grade:");
    }
  }
}

void showAllResults(List<String> names, List<List<double>> grades) {
  if (names.isEmpty) {
    print("\nNo students to display.");
    return;
  }
  
  print("\n" + "=" * 50);
  print("ALL STUDENT RESULTS");
  print("=" * 50);
  
  for (int i = 0; i < names.length; i++) {
    double average = calculateAverage(grades[i]);
    String letterGrade = getLetterGrade(average);
    print("${names[i].toUpperCase()}: Average = ${average.toStringAsFixed(2)}, Grade = $letterGrade");
  }
  print("=" * 50);
}

void searchStudent(List<String> names, List<List<double>> grades) {
  print("\nEnter student name to search:");
  String searchName = stdin.readLineSync() ?? "";
  searchName = searchName.trim();
  
  int index = -1;
  for (int i = 0; i < names.length; i++) {
    if (names[i].toLowerCase() == searchName.toLowerCase()) {
      index = i;
      break;
    }
  }
  
  if (index != -1) {
    double average = calculateAverage(grades[index]);
    int roundedAverage = average.round();
    print("\nStudent: ${names[index]}");
    print("Average Grade: $roundedAverage");
  } else {
    print("\nStudent '$searchName' not found!");
  }
}

double calculateAverage(List<double> grades) {
  if (grades.isEmpty) return 0.0;
  double sum = 0;
  for (double grade in grades) {
    sum += grade;
  }
  return sum / grades.length;
}

String getLetterGrade(double average) {
  if (average >= 90) {
    return 'A';
  } else if (average >= 80) {
    return 'B';
  } else if (average >= 70) {
    return 'C';
  } else if (average >= 60) {
    return 'D';
  } else {
    return 'F';
  }
}