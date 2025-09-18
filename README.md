
---

# Smart Ahwa Manager 

## 🎯 Project Overview

This project is a **Dart-based console system** that simulates the daily operations of a traditional Cairo coffee shop.
The goal of the application is to provide the owner with a practical tool to:

* Record customer orders, including the client’s name, the type of drink requested, and any custom notes or instructions.
* Manage the lifecycle of orders by marking them as *Pending* or *Completed*.
* Access a central dashboard that lists all current and past orders.
* Generate a structured daily report summarizing sales totals and highlighting the top-selling beverages.

By focusing on the essentials, the project demonstrates how even a simple console app can reflect real-world business processes while applying clean design principles.

---

## 🔑 Object-Oriented Design & SOLID Principles in Action

* **Object-Oriented Concepts**:

  * **Encapsulation**: Core entities such as `Order` and `Drink` are responsible for managing their own data and operations, preventing external components from tampering with their state directly.
  * **Abstraction**: High-level tasks are isolated in dedicated classes like `OrderManager` (for handling customer orders) and `ReportGenerator` (for producing reports). This separation hides complexity and makes the system easier to extend.
  * **Inheritance & Polymorphism**: The design makes it possible to create specialized versions of `Drink` in the future (e.g., `HotDrink`, `ColdDrink`) without breaking existing functionality.

* **SOLID Principles**:

  * **Single Responsibility Principle (SRP)**:

    * The `Order` class deals solely with the details of an order.
    * The `OrderManager` is dedicated to processing and managing orders.
    * The `ReportGenerator` is exclusively focused on report creation.
  * **Open/Closed Principle (OCP)**:
    The architecture allows for adding new features (such as new types of reports or drinks) without the need to modify already tested and working code.
  * **Liskov Substitution Principle (LSP)**:
    Any derived class of `Drink` can replace the base `Drink` type without causing unexpected behavior, ensuring flexibility and reliability.

This structure ensures modularity, maintainability, and a clear separation of concerns, aligning well with the philosophy described in *The Object-Oriented Thought Process*.

---

## 📂 Suggested Project Structure

```
 ├── models/
 │    ├── drinks.dart
 │    └── order.dart
 ├── order_manager.dart
 ├── report_generator.dart
 └── main.dart
```

