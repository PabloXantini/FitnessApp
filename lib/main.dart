import 'package:fitness_app/components/screens/home_page.dart';
import 'package:fitness_app/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartController())
      ],
      child: MaterialApp(
        title: 'FitApp',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.grey),
        ),
        debugShowCheckedModeBanner: false,
        home: const HomePage(),
      ),
    );
  }
}