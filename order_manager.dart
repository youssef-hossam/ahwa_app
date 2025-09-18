import 'models/drinks.dart';
import 'models/order.dart';

class OrderManager {
  List<Order> _ordersList = [];

  void addOrder(Order order) {
    _ordersList.add(order);
  }

  List<Order> get orderPending => _ordersList
      .where((element) => element.status == OrderStatus.pending)
      .toList();

  List<Order> get orderCompleted => _ordersList
      .where((element) => element.status == OrderStatus.completed)
      .toList();

  void markOrderAsCompleted(int index) {
    if (index >= 0 && index < _ordersList.length) {
      _ordersList[index].markCompleted();
    }
  }

  void updateOrder(int index, String customerName, Drinks newDrink) {
    if (index >= 0 && index < _ordersList.length) {
      final order = _ordersList[index];
      order.update(customerName, newDrink);
    }
  }

  List<Order> get allOrders => _ordersList;
}
