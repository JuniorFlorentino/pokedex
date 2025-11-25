import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:pokedex/features/designer_system/modecules/modecules.dart';
import 'package:pokedex/features/designer_system/tokens/colors.dart';
import 'package:pokedex/features/home/presentation/controller/home_cubit.dart';
import 'package:pokedex/features/home/presentation/controller/home_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Modular.get<HomeCubit>().loadPokedex();
  }

  @override
  Widget build(BuildContext context) {
     
    return BlocProvider<HomeCubit>.value(
      value: Modular.get<HomeCubit>(),
      child: Scaffold(
        backgroundColor: DsColors.gray,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is HomeError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Erro: ${state.message}',
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Modular.get<HomeCubit>().loadPokedex();
                      },
                      child: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              );
            }

            if (state is HomeSuccess) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                child: DsGridView(
                  
                  crossAxisCount: 2,
                  children: state.pokemons.map((pokemon) {
                    return DsCardPokedex(
                      name: pokemon?.name ?? '-',
                      image: pokemon?.img ?? '',
                    );
                  }).toList(),
                ),
              );
            }

            return const Center(
              child: Text('Nenhum dado disponível'),
            );
          },
        ),
      ),
    );
  }
}