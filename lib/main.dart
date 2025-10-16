//HECHO POR ALBERTO LARIOS

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_act14/infrastructure/models/pokemon.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokemon App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PokemonScreen(),
    );
  }
}

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  Pokemon? pokemon;
  int pokemonId = 0;

  @override
  void initState() {
    super.initState();
    getPokemon();
  }

  Future<void> getPokemon() async {
    pokemonId++;
    final response = await Dio().get(
      'https://pokeapi.co/api/v2/pokemon/$pokemonId',
    );
    pokemon = Pokemon.fromJson(response.data);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Petición HTTP')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(pokemon?.name ?? 'No data'),
            if (pokemon != null) Image.network(pokemon!.sprites.frontDefault),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: getPokemon,
        child: const Icon(Icons.navigate_next),
      ),
    );
  }
}