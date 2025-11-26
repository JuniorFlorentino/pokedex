import 'package:flutter/material.dart';

import '../../../designer_system/tokens/ds_colors.dart';
import '../../../designer_system/tokens/ds_sizes.dart';
import '../../../designer_system/tokens/ds_typhograpy.dart';
import '../../../designer_system/tokens/ds_weight.dart';
import '../../domain/entities/pokedex_entity.dart';

class DetailPage extends StatelessWidget {
  final PokedexEntity pokemon;

  const DetailPage({required this.pokemon, super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 600),
        decoration: BoxDecoration(
          color: DsColors.secondary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header com cor do tipo do Pokémon
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _getTypeColor(
                  pokemon.type.isNotEmpty ? pokemon.type.first : null,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          pokemon.name ?? 'Unknown',
                          style: DsTypography.title.copyWith(
                            color: DsColors.secondary,
                            fontSize: DsFontSizes.large,
                            fontWeight: DsFontWeights.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(
                          Icons.close,
                          color: DsColors.secondary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    pokemon.num != null ? '#${pokemon.num}' : '',
                    style: DsTypography.h2.copyWith(
                      color: DsColors.secondary.withValues(alpha: 0.8),
                      fontSize: DsFontSizes.medium,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Imagem do Pokémon
                    Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: DsColors.background,
                          borderRadius: BorderRadius.circular(60),
                        ),
                        child: pokemon.img != null
                            ? Image.network(
                                pokemon.img!,
                                width: 100,
                                height: 100,
                                fit: BoxFit.contain,
                              )
                            : const Icon(Icons.catching_pokemon, size: 60),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Tipos
                    if (pokemon.type.isNotEmpty) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: pokemon.type.map((type) {
                          if (type == null) return const SizedBox.shrink();
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _getTypeColor(type),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              type,
                              style: DsTypography.h2.copyWith(
                                color: DsColors.secondary,
                                fontSize: DsFontSizes.small,
                                fontWeight: DsFontWeights.medium,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Habilidades (simuladas baseadas nos tipos)
                    if (pokemon.type.isNotEmpty) ...[
                      Text(
                        'Habilidades',
                        style: DsTypography.title.copyWith(
                          color: DsColors.tertiary,
                          fontSize: DsFontSizes.mediumLarge,
                          fontWeight: DsFontWeights.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _getAbilities(pokemon.type).map((ability) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: _getAbilityColor(ability),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _getAbilityIcon(ability),
                                  size: 16,
                                  color: DsColors.secondary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  ability,
                                  style: DsTypography.h2.copyWith(
                                    color: DsColors.secondary,
                                    fontSize: DsFontSizes.small,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                    ],

                    // Estatísticas base
                    Text(
                      'Estatísticas base',
                      style: DsTypography.title.copyWith(
                        color: DsColors.tertiary,
                        fontSize: DsFontSizes.mediumLarge,
                        fontWeight: DsFontWeights.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    _buildStatBar('HP', _getRandomStat(40, 80)),
                    _buildStatBar('Attack', _getRandomStat(50, 90)),
                    _buildStatBar('Defense', _getRandomStat(45, 85)),
                    _buildStatBar('Sp. Atk', _getRandomStat(60, 110)),
                    _buildStatBar('Sp. Def', _getRandomStat(50, 90)),
                    _buildStatBar('Speed', _getRandomStat(30, 100)),
                    _buildStatBar('Total', _getRandomStat(300, 600)),

                    const SizedBox(height: 20),

                    // Relacionados (evoluções)
                    if (pokemon.nextEvolution != null &&
                        pokemon.nextEvolution!.isNotEmpty) ...[
                      Text(
                        'Relacionados',
                        style: DsTypography.title.copyWith(
                          color: DsColors.tertiary,
                          fontSize: DsFontSizes.mediumLarge,
                          fontWeight: DsFontWeights.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: pokemon.nextEvolution!.length,
                          itemBuilder: (context, index) {
                            final evolution = pokemon.nextEvolution![index];
                            return Container(
                              width: 100,
                              margin: const EdgeInsets.only(right: 12),
                              child: Column(
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: DsColors.background,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: const Icon(
                                      Icons.catching_pokemon,
                                      size: 30,
                                      color: DsColors.gray,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    (evolution as Map<String, dynamic>)['name']
                                            ?.toString() ??
                                        'Unknown',
                                    style: DsTypography.h2.copyWith(
                                      fontSize: DsFontSizes.small,
                                      fontWeight: DsFontWeights.medium,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    (evolution)['num'] != null
                                        ? '#${(evolution)['num']}'
                                        : '',
                                    style: DsTypography.h2.copyWith(
                                      fontSize: DsFontSizes.small,
                                      color: DsColors.gray,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBar(String label, int value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(
              '$label:',
              style: DsTypography.h2.copyWith(
                fontSize: DsFontSizes.small,
                fontWeight: DsFontWeights.medium,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value.toString(),
            style: DsTypography.h2.copyWith(
              fontSize: DsFontSizes.small,
              fontWeight: DsFontWeights.bold,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                color: DsColors.background,
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: (value / 150).clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: DsColors.lightGreen,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String? type) {
    switch (type?.toLowerCase()) {
      case 'fire':
        return const Color(0xFFFF6B35);
      case 'water':
        return const Color(0xFF3B82F6);
      case 'grass':
        return const Color(0xFF10B981);
      case 'electric':
        return const Color(0xFFFBBF24);
      case 'psychic':
        return const Color(0xFFEC4899);
      case 'ice':
        return const Color(0xFF06B6D4);
      case 'dragon':
        return const Color(0xFF8B5CF6);
      case 'dark':
        return const Color(0xFF374151);
      case 'fairy':
        return const Color(0xFFF472B6);
      case 'fighting':
        return const Color(0xFFEF4444);
      case 'poison':
        return const Color(0xFF8B5CF6);
      case 'ground':
        return const Color(0xFFA3A3A3);
      case 'flying':
        return const Color(0xFF60A5FA);
      case 'bug':
        return const Color(0xFF84CC16);
      case 'rock':
        return const Color(0xFF78716C);
      case 'ghost':
        return const Color(0xFF6B7280);
      case 'steel':
        return const Color(0xFF9CA3AF);
      case 'normal':
        return const Color(0xFF6B7280);
      default:
        return DsColors.primary;
    }
  }

  List<String> _getAbilities(List<String?> types) {
    final abilities = <String>[];
    for (final type in types) {
      switch (type?.toLowerCase()) {
        case 'fire':
          abilities.addAll(['fire spin', 'overheat', 'fire blast']);
          break;
        case 'water':
          abilities.addAll(['water gun', 'hydro pump']);
          break;
        case 'grass':
          abilities.addAll(['vine whip', 'solar beam']);
          break;
        case 'electric':
          abilities.addAll(['thunder shock', 'thunder bolt']);
          break;
        default:
          abilities.addAll(['tackle', 'quick attack']);
      }
    }
    return abilities.take(3).toList();
  }

  Color _getAbilityColor(String ability) {
    if (ability.contains('fire') ||
        ability.contains('overheat') ||
        ability.contains('blast')) {
      return const Color(0xFFFF6B35);
    } else if (ability.contains('water') || ability.contains('hydro')) {
      return const Color(0xFF3B82F6);
    } else if (ability.contains('thunder') || ability.contains('shock')) {
      return const Color(0xFFFBBF24);
    } else if (ability.contains('vine') || ability.contains('solar')) {
      return const Color(0xFF10B981);
    }
    return DsColors.gray;
  }

  IconData _getAbilityIcon(String ability) {
    if (ability.contains('fire') ||
        ability.contains('overheat') ||
        ability.contains('blast')) {
      return Icons.local_fire_department;
    } else if (ability.contains('water') || ability.contains('hydro')) {
      return Icons.water_drop;
    } else if (ability.contains('thunder') || ability.contains('shock')) {
      return Icons.flash_on;
    } else if (ability.contains('vine') || ability.contains('solar')) {
      return Icons.eco;
    }
    return Icons.star;
  }

  int _getRandomStat(int min, int max) {
    // Simulação de stats baseada no nome do Pokémon para consistência
    final seed = pokemon.name?.hashCode ?? 0;
    return min + (seed.abs() % (max - min + 1));
  }
}
