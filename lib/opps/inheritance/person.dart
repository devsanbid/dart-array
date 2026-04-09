class Person {
  String name;
  int age;

  Person({required this.name, required this.age});

  void displayName() {
    print("Name: $name");
  }
}

class Employee extends Person {
  double salary;

  // super -> calling parent constructor
  Employee({required super.name, required  super.age, required this.salary});
    

  @override
  String toString() {
    // TODO: implement toString
    return "Name: $name, $age, $salary";
  }
}

void main() {
  Employee emp = Employee(name: "sandy", age: 21, salary: 10300);
  print(emp);
  emp.displayName();
}
