import 'package:flutter/material.dart';
import 'package:pokedex/features/designer_system/atomics/cards/ds_card.dart';
import 'package:pokedex/features/designer_system/tokens/font_sizes.dart';
import 'package:pokedex/features/designer_system/tokens/font_weight.dart';
import 'package:pokedex/features/designer_system/tokens/typhograpy.dart';

class DsCardPokedex extends StatelessWidget {
  final String name;
  final String image;
  const DsCardPokedex({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return DsCard(
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(image),
          Text(name, style: DsTypography.title.copyWith(fontWeight: DsFontWeights.bold)),
          Text(name, style: DsTypography.title.copyWith(fontWeight: DsFontWeights.bold, fontSize: DsFontSizes.smallMedium)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.add_circle_outline)),
        ],
      ),
    );
  }
}