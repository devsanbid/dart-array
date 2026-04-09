import 'package:path/path.dart';

abstract class Shape {
  double calculateArea();
  double calculatePerimeter();
  
  void printShape() {
    print(calculateArea());
    print(calculatePerimeter());
  }

  bool isLargerThan(Shape other){
    return calculateArea() > calculatePerimeter();
  }
}

class Circle extends Shape {
  final double radius;

  Circle({required this.radius});

  @override
  double calculateArea() {
    // TODO: implement calculateArea
    return 3.14 * radius * radius;
  }

  @override
  double calculatePerimeter() {
    // TODO: implement calculatePerimeter
    return 2 * 3.14 * radius;
  }
}


class Rectangle extends Shape {
  final double length;
  final double width;

  Rectangle({required this.length, required this.width});

  @override
  double calculateArea() {
    // TODO: implement calculateArea
    return length * width;
  }

  @override
  double calculatePerimeter() {
    // TODO: implement calculatePerimeter
    return 2 * (length + width);
  }
}


void main(){
  Circle circle = Circle(radius: 7);
  circle.printShape();

  Rectangle rec = Rectangle(length: 100, width: 200);
  print(rec.calculateArea());
  print(rec.calculatePerimeter());
}

