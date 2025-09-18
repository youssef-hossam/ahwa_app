import 'models/order.dart';

class ReportGenerator {
  void generateDailyReport(List<Order> orders) {
    final totalOrders = orders.length;
    final completedOrders = orders
        .where((order) => order.status == OrderStatus.completed)
        .length;
    final pendingOrders = orders
        .where((order) => order.status == OrderStatus.pending)
        .length;

    final drinkCounts = <String, int>{};
    final completedDrinkCounts = <String, int>{};

    for (var order in orders) {
      final drinkName = order.drink.name;
      drinkCounts[drinkName] = (drinkCounts[drinkName] ?? 0) + 1;

      if (order.status == OrderStatus.completed) {
        completedDrinkCounts[drinkName] =
            (completedDrinkCounts[drinkName] ?? 0) + 1;
      }
    }

    print("=== Daily Report ===");
    print("Total Orders: $totalOrders");
    print("Completed Orders: $completedOrders");
    print("Pending Orders: $pendingOrders");

    print("\nAll Drinks Ordered:");
    final sortedDrinks = drinkCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    for (var entry in sortedDrinks) {
      print("  ${entry.key}: ${entry.value} orders");
    }

    if (completedDrinkCounts.isNotEmpty) {
      print("\nCompleted Drinks Only:");
      final sortedCompletedDrinks = completedDrinkCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      for (var entry in sortedCompletedDrinks) {
        print("  ${entry.key}: ${entry.value} completed");
      }
    }
  }
}
