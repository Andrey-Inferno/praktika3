class Student {
  String firstName;
  String lastName;
  String group;
  double averageMark;

  Student(this.firstName, this.lastName, this.group, this.averageMark);

  double getScholarship() {
    if (averageMark == 5) {
      return 2000;
    } else {
      return 1900;
    }
  }
}

class Aspirant extends Student {
  String scientificWork;

  Aspirant(
    String firstName,
    String lastName,
    String group,
    double averageMark,
    this.scientificWork,
  ) : super(firstName, lastName, group, averageMark);

  @override
  double getScholarship() {
    if (averageMark == 5) {
      return 2500;
    } else {
      return 2200;
    }
  }
}

void main() {
  List<Student> students = [
    Student("Алексей", "Иванов", "П-101", 5),
    Student("Мария", "Петрова", "П-102", 4.5),
    Aspirant("Иван", "Сидоров", "А-201", 5, "Искусственный интеллект"),
    Aspirant("Ольга", "Кузнецова", "А-202", 4.3, "Мобильная разработка"),
  ];

  for (int i = 0; i < students.length; i++) {
    print(
      "${students[i].firstName} ${students[i].lastName}: ${students[i].getScholarship()} руб.",
    );
  }
}
