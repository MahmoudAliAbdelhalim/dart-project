import 'dart:io';

// declare Student class
class Student{
  String name ;
  int ID ;
  double grade;

  // constructor
  Student(this.name,this.ID,this.grade);

  // declare a method to display Sudent info
  void displayInfo()
  {
    print("ID: $ID\t Name: $name\t Grade: $grade" );
  }
}

main() {
    // declare a list of Student class
    List<Student> students = [];

    // Infinite loop to make application always runs till user exit it
    while(true)
    {
      // Display system options
    print("--------- Student Management System---------");
    print("Please choose option from:");
    print("1. Add student");
    print("2. Display all students");
    print("3. Find a student by ID");
    print("4. Exit system!");
    print("-------------------------------------+-------");
    stdout.write("\nEnter your option: ");

    // store input user to switch upon it
    String? option = stdin.readLineSync();

    switch (option) {
      // Choose 1 to add student to the list
      case '1':
        addStudent(students);
      // Choose to display all students at the list
      case '2':
        displayAllStudents(students);
      // Choose 3 to search into the list by student id
      case '3':
        findStudentByID(students);
      // Choose 4 to exit the system
      case '4':
        print("Exiting System..");
        return;
      // If user input out of range 1->4
      default :
        print("Invalid option!\n");
    }
  }
}

  // function to add student into Students list by user
  void addStudent(List<Student> students)
  {
    // ask user for student name
    stdout.write("\nEnter student name: ");
    String? name = stdin.readLineSync().toString();

    // ask user for student id
    stdout.write("Enter student id: ");
    int id = int.parse(stdin.readLineSync().toString());

    // ask user for student grade
    stdout.write("Enter student grade: ");
    double? grade = double.parse(stdin.readLineSync().toString());11

    // add student to Students list after define its attributes by constructor Student
    students.add(Student(name,id,grade));
    print("Student added successfully!");
  }

// function to display all students into the list
  void displayAllStudents(List<Student> students)
  {
    if(students.isNotEmpty)
    {
      print("\n---- All students ----");
      for (Student student in students) {
        student.displayInfo();
      }
      print("");
    }
    else
      print("\nThere is no students.");
    return;

  }


// function to search for a student in list of students
  void findStudentByID(List<Student> Students)
  {
    // print a sentence ask user to input an ID for search
    stdout.write("\nplease enter ID to find the student: ");
    int inputID = int.parse(stdin.readLineSync()!);

    // loop over all students list and compare their ID with input ID
    for(Student student in Students)
    {
      // Display student Info if it exists in Students List. break loop and end function
      if(student.ID == inputID){
        print("Student is found: ");
        student.displayInfo();
        return;
      }
    }
    // if input ID does not exist into Student List
    print("Student is not found!");
  }

