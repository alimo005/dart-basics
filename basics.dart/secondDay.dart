import 'dart:io';

List<Map<String, dynamic>> students = [];

void main() {
  bool isRunning = true;

  while (isRunning) {
    userInterFace();
    print("Enter your Choice : ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        print(' Enter the students name ');
        String? name = stdin.readLineSync();

        print(' Enter the students grade ');
        double grade = double.parse(stdin.readLineSync()!);

        addStudent(name!, grade);
        break;

      case 2:
        print('Names and grades of students on the list: ');
        ShowStudents();
        break;

      case 3:
        print('Enter a name to delete : ');

        String? name = stdin.readLineSync();
        DeleteStudent(name!);
        break;

      case 4:
        EditStudent();
        break;

      default:
        print("INVALLID CHOICE !!");
    }

    print(
      "\nDo you want to perform another operation on the system ? (yes/no): ",
    );
    String? exitChoice = stdin.readLineSync();

    if (exitChoice?.toUpperCase() == 'YES') {
      isRunning = true;
    } else {
      isRunning = false;
    }
  }
}

void userInterFace() {
  print("------Student Names and Grades Display System------");

  print(" 1 Add name ");
  print(" 2 Show names");
  print(" 3 Delete name");
  print(" 4 Edit name");

  print(' 5 Exit !!');
}

void addStudent(String name, double grade) {
  students.add({'name': name, 'grade': grade});
  print(
    ' Name added : $name'
    'His degree : $grade',
  );
}

void ShowStudents() {
  print(students);
}

void DeleteStudent(String name) {
  for (int i = 0; i > students.length; i++) {
    if (students[i]['name'] == name) {
      students.removeAt(i);
      print('Deleted successfully ');
    } else {
      print('Name not available !!');
    }
  }
}

void EditStudent() {
  print("Enter student name to update: ");
  String? searchName = stdin.readLineSync();

  // أولاً: تحقق هل الطالب موجود
  bool found = false;
  for (var student in students) {
    if (student['name'] == searchName) {
      found = true;
      break;
    }
  }

  // إذا مش موجود، اطلع من الدالة
  if (!found) {
    print('Student name not found!');
    return; // يوقف الدالة هنا
  }

  // إذا موجود، اطلب البيانات الجديدة
  print("Student found! Enter new name: ");
  String? newName = stdin.readLineSync();

  print("Enter new grade: ");
  double newGrade = double.parse(stdin.readLineSync()!);

  // الآن عدّل البيانات
  for (var student in students) {
    if (student['name'] == searchName) {
      student['name'] = newName!;
      student['grade'] = newGrade;
      print('Student data has been modified successfully!');
      break;
    }
  }
}
