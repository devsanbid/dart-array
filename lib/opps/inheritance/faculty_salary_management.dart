class Faculty {
  String name;
  int age;
  String address;

  Faculty({required this.name, required this.age, required this.address});

  String displayDetails() {
    return "$name, $age, $address";
  }
}

class FullTimeFaculty extends Faculty {
  double monthlySalary;

  FullTimeFaculty({
    required super.name,
    required super.age,
    required super.address,
    required this.monthlySalary,
  });

  double calculateYearlySalary() {
    return monthlySalary * 12;
  }
}

class PartTimeFaculty extends Faculty {
  double hourlySalary;
  int hoursWorkedPerWeek;

  PartTimeFaculty({
    required super.name,
    required super.age,
    required super.address,
    required this.hourlySalary,
    required this.hoursWorkedPerWeek,
  });

  double calculateWeeklySalary() {
    return hourlySalary * hoursWorkedPerWeek;
  }

  double calculateYearlySalary() {
    return hoursWorkedPerWeek * 52;
  }
}

void main() {
  FullTimeFaculty ft = FullTimeFaculty(
    name: "sandesh",
    age: 21,
    address: "hattiban",
    monthlySalary: 13222,
  );
  print(ft.calculateYearlySalary());

  PartTimeFaculty pt = PartTimeFaculty(
    name: "sandy",
    age: 24,
    address: "no idea",
    hourlySalary: 200,
    hoursWorkedPerWeek: 1000,
  );
  print(pt.displayDetails());
  print(pt.calculateWeeklySalary());
  print(pt.calculateYearlySalary());
}
