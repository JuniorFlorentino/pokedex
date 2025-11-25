import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../designer_system/modecules/modecules.dart';
import '../../../designer_system/tokens/colors.dart';
import '../../../designer_system/tokens/typhograpy.dart';
import '../controller/home_controller.dart';
import 'detail_page.dart';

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
        backgroundColor: DsColors.background,
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverAppBar(
              pinned: true,
              backgroundColor: DsColors.primary,
              stretchTriggerOffset: 300.0,
              expandedHeight: 200.0,
              flexibleSpace: FlexibleSpaceBar(title: Text('Pokedex')),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Text(
                      'Explore o incrível mundo dos Pokémon.',
                      style: DsTypography.title.copyWith(
                        color: DsColors.tertiary,
                      ),
                    ),
                    const Text(
                      'Descubra informações detalhadas sobre seus personagens favoritos.',
                      style: DsTypography.h2,
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return const Center(child: CircularProgressIndicator());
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
                      padding: const EdgeInsets.all(16),
                      child: DsGridView(
                        crossAxisCount: 2,
                        physics: const NeverScrollableScrollPhysics(),
                        children: state.pokemons.map((pokemon) {
                          return DsCardPokedex(
                            name: pokemon?.name ?? '-',
                            subTitle: pokemon?.num ?? '',
                            image: pokemon?.img ?? '',
                            onTap: pokemon != null
                                ? () {
                                    showDialog<void>(
                                      context: context,
                                      builder: (context) =>
                                          DetailPage(pokemon: pokemon),
                                    );
                                  }
                                : null,
                          );
                        }).toList(),
                      ),
                    );
                  }

                  return const Center(child: Text('Nenhum dado disponível'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
