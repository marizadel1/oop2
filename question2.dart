class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() {
    return '$name($address)';
  }
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address) : super(name, address);

  @override
  String toString() {
    return 'Student: $name($address)';
  }

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    for (int i = 0; i < courses.length; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }

  double getAverageGrades() {
    if (numCourses == 0) {
      return 0;
    }
    int sum = 0;
    for (int i = 0; i < grades.length; i++) {
      sum = sum + grades[i];
    }
    return sum / numCourses;
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address) : super(name, address);

  @override
  String toString() {
    return 'Teacher: $name($address)';
  }

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false; // course already exists
    }
    courses.add(course);
    numCourses++;
    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false; // course doesn't exist
    }
    courses.remove(course);
    numCourses--;
    return true;
  }
}
