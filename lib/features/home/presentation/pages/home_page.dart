import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../designer_system/modecules/modecules.dart';
import '../../../designer_system/tokens/ds_colors.dart';
import '../../../designer_system/tokens/ds_imgs.dart';
import '../../../designer_system/tokens/ds_typhograpy.dart';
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
            SliverAppBar(
              pinned: true,
              stretchTriggerOffset: 300.0,
              expandedHeight: 500.0,
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: const EdgeInsets.symmetric(horizontal: 16),
                title: Stack(
                  children: [
                    SizedBox(
                      height: 500,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text('Pokedex', style: DsTypography.title),
                          Image.asset(DsImgs.logo, width: 50),

                          Column(
                            children: [
                              Text(
                                'Explore o incrível mundo dos Pokémon.',
                                style: DsTypography.title.copyWith(
                                  color: DsColors.tertiary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      child: Image.asset(DsImgs.koraidon, height: 200),
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Descubra informações detalhadas sobre seus personagens favoritos.',
                  style: DsTypography.h2,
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
