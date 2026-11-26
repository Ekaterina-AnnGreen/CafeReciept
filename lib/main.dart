import 'package:flutter/material.dart';

void main() {
  String baristaName = "Яна";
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
  int addPrice = 150;

  List<String> orderCoffee = [];
  orderCoffee.add("Латте");
  orderCoffee.add("Капучино");
  orderCoffee.addAll(["Американо", "Макиато"]);

  if (coffeeMenu.containsKey("Раф")) {
    orderCoffee.remove("Макиато");
    orderCoffee.add("Раф");
  }

  List<String> orderAdds = [];
  orderAdds.addAll(["Карамель", "Фундук", "Миндальное молоко", "Попкорн"]);

  List<String> validAdds = orderAdds
      .where((add) => additivesMenu.contains(add)) // Фильтруем только те добавки, которые есть в меню с помощью анонимной функции
      .toList();

  double addsTotal = 0; //вместо того, чтобы считать вручную сумму стоимости добавок в заказе, используем цикл forEach

  validAdds.forEach((add) {
    // счтитаем стоимость добавок только для тех, которые есть в меню
    if (add.isNotEmpty) {
      addsTotal += addPrice;
    }
  });

  bool hasLoyaltyCard = true;

  String promotion = "";

  if ((hasLoyaltyCard) && (orderCoffee.length >= 10)) {
    promotion = "Скидка 20%";
  } else if ((hasLoyaltyCard) && (orderCoffee.length >= 5)) {
    promotion = "Скидка 10%";
  } else if (hasLoyaltyCard) {
    promotion = "Скидка 5%";
  } else {
    promotion = " ";
  }

  double discount = calculateDiscount(hasLoyaltyCard, orderCoffee.length);

  List<String> orderCupSizes = [
    "M",
    "S",
    "M",
    "L",
  ]; // вместо отдельноых переменных ввела список размеров кофе в заказе

  bool hasCombo = checkSpecialPromotion(orderCoffee);
  double specialDiscount = hasCombo ? 0.95 : 1.0;

  String specialPromotion = hasCombo ? "Комбо +" : "";

  double coffeeTotal = calculateCoffeeTotal(
    coffeeMenu,
    orderCoffee,
    orderCupSizes,
  );

  double sum = coffeeTotal * specialDiscount + addsTotal;

  printReciept(
    baristaName,
    coffeeMenu,
    orderCoffee,
    orderCupSizes,
    validAdds,
    addPrice,
    hasLoyaltyCard,
    sum,
    promotion,
    specialPromotion,
    total(sum, discount),
  );

  runApp(const MainApp());
}

double calculateDiscount(bool hasLoyaltyCard, int coffeeCount) {
  if (hasLoyaltyCard && coffeeCount >= 10) {
    return 0.8;
  } else if (hasLoyaltyCard && coffeeCount >= 5) {
    return 0.9;
  } else if (hasLoyaltyCard) {
    return 0.95;
  } else {
    return 1.0;
  }
}

bool checkSpecialPromotion(List<String> orderCoffee) {
  return orderCoffee.contains("Американо") &&
      orderCoffee.contains("Капучино") &&
      orderCoffee.contains("Латте");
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

void orderList(
  Map<String, double> coffeeMenu,
  List<String> orderCoffee,
  List<String> orderCupSizes,
  List<String> orderAdds,
  int addPrice,
) {
  for (var i = 0; i < orderCoffee.length; i++) {
    //используем цикл for для вывода позиций заказа из меню с ценами
    String coffee = orderCoffee[i];
    String cupSize = orderCupSizes[i];
    double price = coffeeMenu[coffee] ?? 0.0;
    int sizePriceValue = sizePrice(cupSize);
    print("$coffee $price тг");
    print("  $cupSize $sizePriceValue тг");
    if (orderAdds.length > i && orderAdds[i].isNotEmpty) {
      String adds = orderAdds[i];
      print("    $adds  $addPrice тг");
    } else {
      print("    без добавок");
    }
  }
}

double calculateCoffeeTotal(
  // вместо ручного подсчета sum ввела функцию
  Map<String, double> coffeeMenu,
  List<String> orderCoffee,
  List<String> orderCupSizes,
) {
  double result = 0;
  int i = 0;

  while (i < orderCoffee.length) {
    String coffee = orderCoffee[i];
    String cupSize = orderCupSizes[i];

    double price = coffeeMenu[coffee] ?? 0.0;
    int extra = sizePrice(cupSize);

    result += price + extra;

    i++;
  }

  return result;
}

double total(double sum, double discount) {
  return sum * discount;
}

void printReciept(
  String baristaName,
  Map<String, double> coffeeMenu,
  List<String> orderCoffee,
  List<String> orderCupSizes,
  List<String> orderAdds,
  int addPrice,
  bool hasLoyaltyCard,
  double sum,
  String promotion,
  String specialPromotion,
  double total,
) {
  print("========== ЧЕК: Coffee Break ==========");
  print(DateTime.now());
  print("Бариста: $baristaName");
  print("Заказ:");
  orderList(coffeeMenu, orderCoffee, orderCupSizes, orderAdds, addPrice);
  print("Карта лояльности: $hasLoyaltyCard");
  print("Сумма: $sum тг");
  print("Акции: $specialPromotion $promotion");
  print("Итого: $total тг");
  print("Спасибо за покупку!");
  print("========================================");
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
