import 'drinks.dart';

enum OrderStatus { pending, completed }

abstract class handler {
  void markCompleted();
  void update(String customerName, Drinks drink);
}

class Order implements handler {
  String customerName;
  Drinks drink;
  OrderStatus status;

  Order(this.customerName, this.drink) : status = OrderStatus.pending;

  @override
  void markCompleted() {
    status = OrderStatus.completed;
  }

  @override
  void update(String customerName, Drinks drink) {
    this.customerName = customerName;
    this.drink = drink;
  }

  @override
  String toString() {
    return "${customerName} ${drink}";
  }
}
