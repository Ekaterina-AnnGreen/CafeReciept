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
  orderAdds.addAll(["Карамель", "Фундук", "Миндальное молоко"]);

  bool hasLoyaltyCard = true;

  String promotion = "";

  if ((hasLoyaltyCard) && (orderCoffee.length >= 10)) {
    promotion = "Скидка 20%";
  } else if ((hasLoyaltyCard) && (orderCoffee.length >= 5)) {
    promotion = "Скидка 10%";
  } else if (hasLoyaltyCard) {
    promotion = "Скидка 5%";
  } else {
    promotion = "нет скидки";
  }

  double discount = calculateDiscount(hasLoyaltyCard, orderCoffee.length);

  String latteSize = "M";
  String cappuccinoSize = "S";
  String americanoSize = "M";
  String raffSize = "L";

  bool hasCombo = checkSpecialPromotion(orderCoffee);
  double specialDiscount = hasCombo ? 0.95 : 1.0;

  String specialPromotion = hasCombo ? "Комбо +" : "";

  double sum =
      ((coffeeMenu['Латте']! +
              coffeeMenu['Капучино']! +
              coffeeMenu['Американо']! +
              coffeeMenu['Раф']!) *
          specialDiscount +
      sizePrice(latteSize) +
      sizePrice(americanoSize) +
      sizePrice(cappuccinoSize) +
      sizePrice(raffSize) +
      addPrice * orderAdds.length);

  printReciept(
    baristaName,
    orderCoffee.join(", "),
    ("$latteSize, $cappuccinoSize, $americanoSize, $raffSize"),
    orderAdds.join(", "),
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

double total(double sum, double discount) {
  return sum * discount;
}

void printReciept(
  baristaName,
  coffee,
  size,
  additives,
  hasLoyaltyCard,
  sum,
  promotion,
  specialPromotion,
  total,
) {
  print("========== ЧЕК: Coffee Break ==========");
  print(DateTime.now());
  print("Бариста: $baristaName");
  print("Заказ:");
  print(coffee);
  print(size);
  print("Добавки: $additives");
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
