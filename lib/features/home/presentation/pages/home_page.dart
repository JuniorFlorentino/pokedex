import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../../designer_system/modecules/modecules.dart';
import '../../../designer_system/tokens/ds_colors.dart';
import '../../../designer_system/tokens/ds_imgs.dart';
import '../../../services/analytics/analytics_channel.dart';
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
              expandedHeight: 400.0,
              backgroundColor: DsColors.primary,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFD30A40), Color(0xFFB8083A)],
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Conteúdo do header
                      Positioned(
                        top: 60,
                        left: 16,
                        right: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset(DsImgs.logo, width: 30, height: 30),
                                const SizedBox(width: 8),
                                const Text(
                                  'Pokédex',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Explore o incrível\nmundo dos Pokémon.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Descubra informações detalhadas sobre\nseus personagens favoritos.',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white60,
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Row(
                              children: [
                                Text(
                                  '+1000K',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Pokemons',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Koraidon posicionado por cima
                      Positioned(
                        right: -20,
                        top: 40,
                        child: Image.asset(
                          DsImgs.koraidon,
                          height: 280,
                          width: 280,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Barra de pesquisa
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Nome ou código do Pokemon',
                          hintStyle: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey[500],
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Botões de filtro
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: DsColors.tertiary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.sort_by_alpha,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'alfabética (A-Z)',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.tag,
                                  color: Colors.grey[600],
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'código (crescente)',
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
                                ? () async {
                                    await AnalyticsChannel.logEvent(
                                      'logEvent',
                                      parameters: {
                                        'pokemon_name': pokemon.name,
                                        'pokemon_num': pokemon.num,
                                      },
                                    );
                                    if (context.mounted) {
                                      showDialog<void>(
                                        context: context,
                                        builder: (context) =>
                                            DetailPage(pokemon: pokemon),
                                      );
                                    }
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
