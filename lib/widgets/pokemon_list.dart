import 'package:flutter/material.dart';
import 'package:pokedox/model/pokemon_model.dart';
import 'package:pokedox/services/pokedox_api.dart';

class PokemonList extends StatefulWidget {
  const PokemonList({super.key});

  @override
  State<PokemonList> createState() => _PokemonListState();
}

class _PokemonListState extends State<PokemonList> {
  late Future<List<PokemonModel>> _pokemonListFuture;
  @override
  void initState() {
    
    super.initState();
   _pokemonListFuture = PokeApi.getPokemonData();
  }
  
  
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<PokemonModel>>(
        future: _pokemonListFuture,
        builder: (context, snapshot) {
          if (snapshot.hasData){
              List<PokemonModel> listem = snapshot.data!;
               return ListView.builder(itemBuilder: (context, index) { 
                var  oankiPokemon = listem[index];
                return ListTile(
                  title: Text(oankiPokemon.name.toString()),
                  subtitle: Text(oankiPokemon.type.toString()),
                  
                );
                 }, 
                  itemCount: listem.length,  
               );
          }else if(snapshot.hasError){
            return Center(child: Text("hata çıktı"),);
          }else {
            return Center(child: CircularProgressIndicator(),);
            
          }

        } ,
        
      );
  }
}