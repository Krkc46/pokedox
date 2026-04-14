import 'package:flutter/material.dart';
import 'package:pokedox/model/pokemon_model.dart';
import 'package:pokedox/services/pokedox_api.dart';
import 'package:pokedox/widgets/app_title.dart';
import 'package:pokedox/widgets/pokemon_list.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppTitle(),
          Expanded(child: PokemonList()),
        ],
      ),
    );
  }
}