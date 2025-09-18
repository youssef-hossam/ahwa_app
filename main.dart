import 'dart:io';
import 'models/drinks.dart';
import 'models/order.dart';
import 'order_manager.dart';
import 'report_generator.dart';

void main() {
  final manager = OrderManager();

  manager.addOrder(Order("Ahmed", Drinks("Shai", "Extra mint")));
  manager.addOrder(Order("Sara", Drinks("Turkish Coffee", "No sugar")));
  manager.addOrder(Order("Omar", Drinks("Hibiscus Tea", "Cold")));
  runMenu(manager);
}

void printMenu() {
  print('\n=== Smart Ahwa Manager ===');
  print('1. Add Order');
  print('2. Complete Order');
  print('3. Edit Order');
  print('4. View Pending Orders');
  print('5. View All Orders');
  print('6. Generate Reports');
  print('0. Exit');
  print('========================');
}

void runMenu(OrderManager manager) {
  final reportGenerator = ReportGenerator();

  while (true) {
    printMenu();
    stdout.write('Enter choice: ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        _addOrder(manager);
        break;
      case '2':
        _completeOrder(manager);
        break;
      case '3':
        _editOrder(manager);
        break;
      case '4':
        _viewPending(manager);
        break;
      case '5':
        _viewAll(manager);
        break;
      case '6':
        _generateReports(manager, reportGenerator);
        break;
      case '0':
        print("See you soon");
        return;
      default:
        print('Invalid choice, try again.');
    }
  }
}

void _addOrder(OrderManager manager) {
  print('\n--- Add New Order ---');
  stdout.write('Customer name: ');
  final customerName = stdin.readLineSync() ?? '';

  stdout.write('Drink name: ');
  final drinkName = stdin.readLineSync() ?? '';

  stdout.write('Special instructions: ');
  final instructions = stdin.readLineSync() ?? '';

  if (customerName.isNotEmpty && drinkName.isNotEmpty) {
    final order = Order(customerName, Drinks(drinkName, instructions));
    manager.addOrder(order);
    print('Order added successfully');
  } else {
    print('Invalid input');
  }
}

void _completeOrder(OrderManager manager) {
  print('\n--- Complete Order ---');
  final pendingOrders = manager.orderPending;

  if (pendingOrders.isEmpty) {
    print('No pending orders to complete');
    return;
  }

  print('Pending Orders:');
  for (int i = 0; i < pendingOrders.length; i++) {
    print('${i + 1}. ${pendingOrders[i]}');
  }

  stdout.write('Enter order number to complete (1-${pendingOrders.length}): ');
  final input = stdin.readLineSync();
  final orderNum = int.tryParse(input ?? '');
  if (orderNum != null) {
    final orderToComplete = pendingOrders[orderNum - 1];
    final actualIndex = manager.allOrders.indexOf(orderToComplete);

    if (actualIndex != -1) {
      manager.markOrderAsCompleted(actualIndex);
      print('Order completed successfully!');
      print(
        'Order "${orderToComplete.customerName} - ${orderToComplete.drink.name}" has been marked as completed.',
      );
      final remainingPending = manager.orderPending.length;
      final totalCompleted = manager.orderCompleted.length;
      print(
        '📊 Pending orders: $remainingPending | Completed orders: $totalCompleted',
      );
    }
  }
}

void _editOrder(OrderManager manager) {
  print('\n--- Edit Order ---');
  final allOrders = manager.allOrders;

  if (allOrders.isEmpty) {
    print('No orders to edit.');
    return;
  }

  print('All Orders:');
  for (int i = 0; i < allOrders.length; i++) {
    final status = allOrders[i].status == OrderStatus.pending
        ? 'Pending'
        : 'Completed';
    print('${i + 1}. ${allOrders[i]} - Status: $status');
  }

  stdout.write('Enter order number to edit (1-${allOrders.length}): ');
  final input = stdin.readLineSync();
  final orderNum = int.tryParse(input ?? '');

  if (orderNum != null && orderNum >= 1 && orderNum <= allOrders.length) {
    final orderIndex = orderNum - 1;
    final currentOrder = allOrders[orderIndex];

    print('Current order: ${currentOrder}');

    stdout.write('New customer name (current: ${currentOrder.customerName}): ');
    final newCustomerName = stdin.readLineSync() ?? currentOrder.customerName;

    stdout.write('New drink name (current: ${currentOrder.drink.name}): ');
    final newDrinkName = stdin.readLineSync() ?? currentOrder.drink.name;

    stdout.write(
      'New instructions (current: ${currentOrder.drink.specialInstructions}): ',
    );
    final newInstructions =
        stdin.readLineSync() ?? currentOrder.drink.specialInstructions;

    final newDrink = Drinks(newDrinkName, newInstructions);
    manager.updateOrder(orderIndex, newCustomerName, newDrink);
    print('Order updated successfully!');
  } else {
    print('Invalid order number');
  }
}

void _viewPending(OrderManager manager) {
  print('\n--- Pending Orders ---');
  final pendingOrders = manager.orderPending;

  if (pendingOrders.isEmpty) {
    print('No pending orders');
  } else {
    for (int i = 0; i < pendingOrders.length; i++) {
      print('${i + 1}. ${pendingOrders[i]}');
    }
  }
}

void _viewAll(OrderManager manager) {
  print('\n--- All Orders ---');
  final allOrders = manager.allOrders;

  if (allOrders.isEmpty) {
    print('No orders found');
  }

  print('\nPending Orders:');
  final pendingOrders = manager.orderPending;
  if (pendingOrders.isEmpty) {
    print('  None');
  } else {
    for (int i = 0; i < pendingOrders.length; i++) {
      print('  ${i + 1}. ${pendingOrders[i]}');
    }
  }
  print('\nTotal Orders: ${allOrders.length}');
}

void _generateReports(OrderManager manager, ReportGenerator reportGenerator) {
  print('\n--- Generating Reports ---');
  reportGenerator.generateDailyReport(manager.allOrders);
}
