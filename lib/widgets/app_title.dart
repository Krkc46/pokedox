import 'package:flutter/material.dart';

class AppTitle extends StatefulWidget {
  const AppTitle({super.key});

  @override
  State<AppTitle> createState() => _AppTitleState();
}

class _AppTitleState extends State<AppTitle> {
 
 String pokeballImageUrl="images/pokeball.png";
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
       Text("pokedex"),
        Image.asset(pokeballImageUrl), 
      ],
    );
  }
}