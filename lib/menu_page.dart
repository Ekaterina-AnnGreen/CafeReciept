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

class MenuPage extends StatefulWidget {
  final VoidCallback onOpenCart;

  const MenuPage({super.key, required this.onOpenCart});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class PromotionsPage extends StatelessWidget {
  const PromotionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Stack(
          children: [
            Image(
              image: NetworkImage(
                'https://fastly.picsum.photos/id/431/5000/3334.jpg?hmac=T2rL_gBDyJYpcr1Xm8Kv7L6bhwvmZS8nKT5w3ok58kA',
              ),
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Positioned(
              top: 10,
              left: 10,
              child: Container(
                color: Colors.black.withValues(alpha: 0.75),
                padding: const EdgeInsets.all(8),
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
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Text(
                  'Американо + Капучино + Латте',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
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
      ],
    );
  }
}

class ProductGridPage extends StatelessWidget {
  final Map<String, double> products;

  const ProductGridPage({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final productNames = products.keys.toList();

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: productNames.length,

      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),

      itemBuilder: (context, index) {
        final name = productNames[index];
        final price = products[name]!;

        return Card(
          elevation: 3,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AdditivesPage(productName: name, price: price),
                ),
              );
            },

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.coffee,
                  size: 55,
                  color: Color.fromARGB(255, 22, 85, 50),
                ),

                const SizedBox(height: 10),

                Text(
                  name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 8),

                Text(
                  '$price ₸',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class AdditivesPage extends StatefulWidget {
  final String productName;
  final double price;

  const AdditivesPage({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  State<AdditivesPage> createState() => _AdditivesPageState();
}

class _AdditivesPageState extends State<AdditivesPage> {
  final Set<String> selectedAdditives = {};

  final double addPrice = 150;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productName),
        backgroundColor: const Color.fromARGB(255, 22, 85, 50),
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Выберите добавки',
              style: const TextStyle(fontSize: 24),
            ),
          ),

          Expanded(
            child: ListView.builder(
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
          ),
        ],
      ),
    );
  }
}

class _MenuPageState extends State<MenuPage> {
  int _menuIndex = 0;

  late final List<Widget> _menuPages = [
    const PromotionsPage(),
    ProductGridPage(products: coffeeMenu),
    ProductGridPage(products: dessertMenu),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _menuPages[_menuIndex],

      floatingActionButton: SizedBox(
        width: 70,
        height: 70,
        child: FloatingActionButton(
          onPressed: widget.onOpenCart,
          backgroundColor: const Color.fromARGB(255, 22, 85, 50),
          shape: const CircleBorder(),
          child: const Icon(
            Icons.shopping_bag_rounded,
            color: Colors.white,
            size: 35,
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _menuIndex,
        onTap: (index) {
          setState(() {
            _menuIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.discount), label: 'Акции'),
          BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Напитки'),
          BottomNavigationBarItem(icon: Icon(Icons.cake), label: 'Десерты'),
        ],
      ),
    );
  }
}
