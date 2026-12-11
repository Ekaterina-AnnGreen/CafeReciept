import 'package:flutter/material.dart';

const Map<String, double> coffeeMenu = {
  "Эспрессо": 600.0,
  "Американо": 800.0,
  "Капучино": 1050.5,
  "Латте": 1250.8,
  "Раф": 1650.0,
  "Макиато": 1390.9,
  "Горячий шоколад": 1090.5,
};

const Map<String, double> dessertMenu = {
  "Чизкейк": 1200.5,
  "Медовик": 1100.85,
  "Тирамису": 1300.0,
  "Пирожное 'Картошка'": 800.9,
  "Пирожное 'Эклер'": 900.0,
};

const List<String> additivesMenu = [
  "Ваниль",
  "Карамель",
  "Соленая карамель",
  "Фундук",
  "Кокосовое молоко",
  "Миндальное молоко",
];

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
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'CoffeeBoom',
            style: TextStyle(color: Colors.white),
          ),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 22, 85, 50),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 16),
            Icon(Icons.more_vert, color: Colors.white),
            SizedBox(width: 16),
          ],
          centerTitle: true,
          // elevation: 4.0,
        ),

        floatingActionButton: SizedBox(
          width: 70,
          height: 70,
          child: FloatingActionButton(
            onPressed: () {
              print('Открыть корзину');
            },
            backgroundColor: Color.fromARGB(255, 22, 85, 50),
            shape: CircleBorder(),
            child: Icon(
              Icons.shopping_bag_rounded,
              color: Colors.white,
              size: 35,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10),

              Text(
                'Меню',
                style: TextStyle(
                  fontSize: 40,
                  fontFamily: 'Roboto',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 2, 12, 5),
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.coffee_sharp,
                    size: 40,
                    color: Color.fromARGB(255, 51, 30, 16),
                  ),
                  Text(
                    'Напитки',
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Roboto',
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                      color: Color.fromARGB(255, 2, 12, 5),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              SizedBox(height: 20),

              Stack(
                children: [
                  Image(
                    image: NetworkImage(
                      'https://fastly.picsum.photos/id/431/5000/3334.jpg?hmac=T2rL_gBDyJYpcr1Xm8Kv7L6bhwvmZS8nKT5w3ok58kA',
                    ),
                    width: 400,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.75),
                      padding: const EdgeInsets.all(8.0),
                      child: const Text(
                        'Комбо скидка 10%',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: Container(
                      // color: Colors.black.withValues(alpha: 0.75),
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(28.0),
                      ),
                      child: const Text(
                        'Американо + Каппучино + Латте',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              ...coffeeMenu.entries.map((coffee) {
                return Column(
                  children: [
                    ListTile(
                      title: Text(coffee.key, style: TextStyle(fontSize: 24)),
                      subtitle: Text('Цена: ${coffee.value} тг'),
                      leading: Icon(Icons.add),
                      onTap: () {
                        print('Добавить в корзину $coffee');
                      },
                    ),
                    Divider(),
                  ],
                );
              }),

              SizedBox(height: 50),

              Text(
                'Добавки к напиткам',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'Roboto',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 2, 12, 5),
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                'Цена: 150 тг',
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Roboto',
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w400,
                  color: Color.fromARGB(255, 2, 12, 5),
                ),
                textAlign: TextAlign.center,
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: additivesMenu.length,
                itemBuilder: (context, index) {
                  final additive = additivesMenu[index];

                  return ListTile(
                    title: Text(additive, style: TextStyle(fontSize: 24)),

                    leading: Icon(Icons.add_box_rounded),
                    onTap: () {
                      print('Добавить в корзину $additive');
                    },
                  );
                },
              ),

              SizedBox(height: 50),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bakery_dining_sharp,
                    size: 40,
                    color: Color.fromARGB(255, 51, 30, 16),
                  ),
                  Text(
                    'Дессерты',
                    style: TextStyle(
                      fontSize: 24,
                      fontFamily: 'Roboto',
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w400,
                      color: Color.fromARGB(255, 2, 12, 5),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),

              SizedBox(height: 20),

              Stack(
                children: [
                  Image(
                    image: NetworkImage(
                      'https://fastly.picsum.photos/id/835/5000/3333.jpg?hmac=uT8669j2o1azdh0D3_aLr1k0HE8qILr4WRNEtZYgZLc',
                    ),
                    width: 400,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.75),
                      padding: const EdgeInsets.all(8.0),
                      child: const Text(
                        'При покупке от 3 дессертов',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Container(
                      // color: Colors.black.withValues(alpha: 0.75),
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(28.0),
                      ),
                      child: const Text(
                        'Скидка 5%',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              ...dessertMenu.entries.map((dessert) {
                return Column(
                  children: [
                    ListTile(
                      title: Text(dessert.key, style: TextStyle(fontSize: 24)),
                      subtitle: Text('Цена: ${dessert.value} тг'),
                      leading: Icon(Icons.add),
                      onTap: () {
                        print('Добавить в корзину $dessert');
                      },
                    ),
                    Divider(),
                  ],
                );
              }),

              SizedBox(height: 50),

              ElevatedButton(
                onPressed: () {
                  return print("Карта лояльности добавлена");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 22, 85, 50),
                  foregroundColor: Colors.white,
                  iconSize: 50,
                ),
                child: Text(
                  "Добавить карту лояльности",
                  style: TextStyle(fontSize: 24),
                ),
              ),

              SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }
}
