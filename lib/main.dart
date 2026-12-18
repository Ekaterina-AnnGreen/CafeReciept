import 'package:chek/home_page.dart';
import 'package:chek/menu_page.dart';
import 'package:flutter/material.dart';

void main() {
  Map<String, double> coffeeMenu = {
    "Эспрессо": 600.0,
    "Американо": 800.0,
    "Капучино": 1050.5,
    "Латте": 1250.8,
    "Раф": 1650.0,
    "Макиато": 1390.9,
    "Горячий шоколад": 1090.5,
  };
  List<String> additivesMenu = [
    "Ваниль",
    "Карамель",
    "Соленая карамель",
    "Фундук",
    "Кокосовое молоко",
    "Миндальное молоко",
  ];

  Map<String, double> dessertMenu = {
    "Чизкейк": 1200.5,
    "Медовик": 1100.85,
    "Тирамису": 1300.0,
    "Пирожное 'Картошка'": 800.9,
    "Пирожное 'Эклер'": 900.0,
  };

  var customer = LoyalCustomer(name: "Анна", phoneNumber: "+7 705 123 45 67");

  var drink1 = Drink(
    name: "Латте",
    price: coffeeMenu["Латте"]!,
    cupSize: "M",
    additives: ["Кокосовое молоко", "Карамель"],
  );

  var drink2 = Drink(
    name: "Американо",
    price: coffeeMenu["Американо"]!,
    cupSize: "S",
  );

  var drink3 = Drink(
    name: "Капучино",
    price: coffeeMenu["Капучино"]!,
    cupSize: "L",
    additives: ["Ваниль"],
  );

  var dessert1 = Dessert(
    name: "Тирамису",
    price: dessertMenu["Тирамису"]!,
    count: 2,
  );

  var dessert2 = Dessert(
    name: "Пирожное 'Картошка'",
    price: dessertMenu["Пирожное 'Картошка'"]!,
    count: 1,
  );

  var order = Order(customer: customer);
  order.addProduct(drink1);
  order.addProduct(drink2);
  order.addProduct(drink3);
  order.addProduct(dessert1);
  order.addProduct(dessert2);

  var cash1 = CashPayment(cash: 10000, order: order);

  order.payment = cash1;

  order.printReceipt();

  runApp(const MainApp());
}

class Product {
  String name;
  double price;

  Product({required this.name, required this.price});

  void printOrder() {
    print("$name $price тг");
  }

  double calculatePrice() {
    return price;
  }
}

class Drink extends Product {
  String cupSize;
  List<String>? additives;

  Drink({
    required super.name,
    required super.price,
    this.cupSize = "S",
    this.additives,
  });

  @override
  double calculatePrice() {
    double totalPrice = price;

    totalPrice += sizePrice(cupSize);

    if (additives != null) {
      totalPrice += additives!.length * 150;
    }
    return totalPrice;
  }

  int sizePrice(String cupSize) {
    switch (cupSize) {
      case "S":
        return 0;
      case "M":
        return 100;
      case 'L':
        return 200;
      default:
        return 0;
    }
  }

  void printOrder() {
    print(" $name $price тг");
    print("   $cupSize ${sizePrice(cupSize)} тг");
    if (additives != null && additives!.isNotEmpty) {
      for (var add in additives!) {
        print("     $add  150 тг");
      }
    } else {
      print("     без добавок");
    }
  }
}

class Dessert extends Product {
  int count;

  Dessert({required super.name, required super.price, required this.count});

  @override
  double calculatePrice() {
    return price * count;
  }

  void printOrder() {
    print(" $name $price тг");
    print("  Количество: $count");
  }
}

class Order {
  List<Product> _products = [];
  String baristaName = "Яна";
  LoyalCustomer? customer;
  Payment? payment;

  Order({this.customer, this.payment});

  void addProduct(Product product) {
    _products.add(product);
  }

  double calculateTotal() {
    double total = 0;

    for (var product in _products) {
      total += product.calculatePrice();
    }

    return total;
  }

  String get promotion => customer != null ? "Скидка 5%" : "нет скидки";

  double get discount => customer != null ? 0.95 : 1;

  void printReceipt() {
    double finalTotal = calculateTotal() * discount;

    print("=========== ЧЕК: Coffee Break ===========");
    print(DateTime.now());
    print("Бариста: $baristaName");
    print("-----------------------------------------");
    print("Заказ:");

    for (var product in _products) {
      product.printOrder();
    }

    print("-----------------------------------------");
    print("Сумма: ${calculateTotal().toStringAsFixed(2)} тг");
    print("Скидка: ${promotion}");
    print("Итого: ${finalTotal.toStringAsFixed(2)} тг");
    payment?.pay(finalTotal);
    print("==========================================");
  }
}

class Payment {
  Order order;

  Payment({required this.order});

  void pay(double amount) {
    print("Оплата: ${order.calculateTotal()} тг");
  }
}

class CashPayment extends Payment {
  int cash;

  CashPayment({required super.order, required this.cash});

  @override
  void pay(double amount) {
    print("Оплата наличными: $cash тг");
    if (cash > order.calculateTotal()) {
      print("Сдача: ${cash - order.calculateTotal()} тг");
    } else if (cash < order!.calculateTotal()) {
      print("Сдача: 0 тг");
    }
  }
}

class CardPayment extends Payment {
  CardPayment({required super.order});

  @override
  void pay(double amount) {
    print("Оплата картой: ${order.calculateTotal()} тг");
    print("Сдача: 0 тг");
  }
}

class LoyalCustomer {
  String name;
  String phoneNumber;

  LoyalCustomer({required this.name, required this.phoneNumber});
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}
