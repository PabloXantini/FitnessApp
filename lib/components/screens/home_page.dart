import 'package:fitness_app/components/cart_footer.dart';
import 'package:fitness_app/components/tabs/category_tab.dart';
import 'package:fitness_app/components/upper_tab.dart';
import 'package:fitness_app/models/product.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //BASE DE DATOS LOCAL XD
  //Proteins
  final List<Product> products1 = [
    Product(name: 'Proteina1', price: '80', provider: 'Tienda1', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Proteina2', price: '100', provider: 'Tienda2', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Proteina3', price: '80', provider: 'Tienda1', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Proteina5', price: '245', provider: 'Tienda3', imagePath: 'lib/res/images/p1.png'),
  ];
  //Creatines
  final List<Product> products2 = [
    Product(name: 'Creatina1', price: '200', provider: 'Tienda12', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Creatina2', price: '245', provider: 'Tienda21', imagePath: 'lib/res/images/p1.png'),
  ];
  //Wears
  final List<Product> products3 = [
    Product(name: 'Camisa Sport', price: '210', provider: 'Optima', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Shorts', price: '135', provider: 'Calvin Klein', imagePath: 'lib/res/images/p1.png'),
  ];
  //Dumbells
  final List<Product> products4 = [
    Product(name: 'Pesa 50 kg', price: '500', provider: 'Tienda12', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Pesa 20 kg', price: '545', provider: 'Tienda21', imagePath: 'lib/res/images/p1.png'),
  ];
  //Tech
  final List<Product> products5 = [
    Product(name: 'Smart Watch', price: '600', provider: 'Tienda12', imagePath: 'lib/res/images/p1.png'),
    Product(name: 'Smart Watch2', price: '895', provider: 'Tienda21', imagePath: 'lib/res/images/p1.png'),
  ];

  List<Widget> tabs = [
    const UpperTab(iconName: 'Proteinas', iconPath: 'lib/res/icons/protein.png'),
    const UpperTab(iconName: 'Creatinas', iconPath: 'lib/res/icons/creatine.png'),
    const UpperTab(iconName: 'Ropa', iconPath: 'lib/res/icons/gymwear.png'),
    const UpperTab(iconName: 'Mancuernas', iconPath: 'lib/res/icons/dumbbell.png'),
    const UpperTab(iconName: 'Tecnología', iconPath: 'lib/res/icons/tech.png'),
  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length, 
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: Icon(
            Icons.home, 
            color: Colors.white,
          ),
          actions: [],
        ),
        body: Column(
          children: [
            //TabBar
            TabBar(tabs: tabs),
            //Content
            Expanded(
              child: TabBarView(
                children: [
                  CategoryTab(cardColor: Colors.blueAccent, products: products1),
                  CategoryTab(cardColor: Colors.blueAccent, products: products2),
                  CategoryTab(cardColor: Colors.blueAccent, products: products3),
                  CategoryTab(cardColor: Colors.blueAccent, products: products4),
                  CategoryTab(cardColor: Colors.blueAccent, products: products5),
                ]
              )
            ),
            //Cart
            CartFooter()
          ],
        ),
      )
    );
  }
}