import 'package:flutter/material.dart';
import 'package:pokedex/features/designer_system/modecules/modecules.dart';
import 'package:pokedex/features/designer_system/tokens/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: DsColors.gray,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(16),
        child: DsGridView(crossAxisCount: 2, children: [
          DsCardPokedex(name: 'Pokemon 1', image: 'https://via.placeholder.com/150'),
          DsCardPokedex(name: 'Pokemon 2', image: 'https://via.placeholder.com/150'),
          DsCardPokedex(name: 'Pokemon 3', image: 'https://via.placeholder.com/150'),
          DsCardPokedex(name: 'Pokemon 4', image: 'https://via.placeholder.com/150'),
        ]),
      ),
    );
  }
}