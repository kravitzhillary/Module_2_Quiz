class Student {
  String _name = "";
  double _gpa = 0.0;

  Student(String name, double gpa) {
    this._name = name;
    this._gpa = gpa;
  }

  String get name {
    return this._name;
  }

  double get gpa {
    return this._gpa;
  }
}

void main() {
  List<Student> students = [
    new Student('Alice', 3.9),
    new Student('Bob', 2.8),
    new Student('Charlie', 4.0),
    new Student('Diana', 3.5),
  ];
  //List<double> gpas = [3.9, 2.8, 4.0, 3.5];

  double totalGpa = 0.0;
  double highestGpa = 0.0;
  String topStudentName = "";
  bool hasFailingStudent = false;

  print("--- Student Roster ---");
  for (Student student in students) {
    print("Student: ${student.name}");
  }

  for (int i = 0; i < students.length; i++) {
    double currGPA = students[i].gpa;
    String currStudent = students[i].name;

    totalGpa += currGPA;

    if (currGPA < 2.0) {
      hasFailingStudent = true;
    }

    if (currGPA > highestGpa) {
      highestGpa = currGPA;
      topStudentName = currStudent;
    }
  }
  double averageGpa = totalGpa / students.length;

  print("--- Roster Analysis ---");
  print("Average GPA: ${averageGpa.toStringAsFixed(2)}");
  print("Top Student: $topStudentName with a GPA of $highestGpa");
  print(
    "It is $hasFailingStudent that this Roster contains a student with a GPA below 2.0 .",
  );
}

// // class Student {
// //   String _name = "";
// //   int _id = 0;
// //   double _gpa = 0.0;

// //   Student(String name, int id) {
// //     this._name = name;
// //     this._id = id;
// //     this._gpa = 0.0;
// //   }

// //   String get name {
// //     return this._name;
// //   }

// //   void set gpa(double gpa) {
// //     this._gpa = gpa;
// //   }

// //   void printInfo() {
// //     print("Student Name: $_name, ID: $_id, GPA: $_gpa .");
// //   }
// // }

// // class GraduateStudent extends Student {
// //   String _thesisTopic = "";

// //   GraduateStudent(String name, int id, String topic) : super(name, id) {
// //     this._thesisTopic = topic;
// //   }

// //   @override
// //   void printInfo() {
// //     super.printInfo();
// //     print("Thesis Topic: $_thesisTopic .");
// //   }
// // }

// class StudentRoster {

// }

// void main() {
//   Student s1 = new Student("Phyllis", 12345);
//   s1.printInfo();

//   GraduateStudent gs1 = new GraduateStudent(
//     "Dr. Phil",
//     54321,
//     "Artificial Intelligence",
//   );
//   gs1.printInfo();
// }
