import 'package:flutter/material.dart';
import 'package:pokedox/services/pokedox_api.dart';
import 'package:pokedox/pages/home_page.dart';
import 'package:pokedox/widgets/pokemon_list.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
   
    return MaterialApp(
debugShowCheckedModeBanner: false,
      title: 'Pokedex',
      theme: ThemeData(
      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  HomePage()
    );
  }
}

