import 'package:flutter/material.dart';
import 'package:pokedex/features/designer_system/atomics/cards/ds_card.dart';
import 'package:pokedex/features/designer_system/tokens/colors.dart';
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.network(image, width: 80),
          Text(name, style: DsTypography.title.copyWith(fontWeight: DsFontWeights.bold, color: DsColors.tertiary, fontSize: DsFontSizes.mediumLarge)),
          Text(name, style: DsTypography.title.copyWith(color: DsColors.gray, fontSize: DsFontSizes.smallMedium)),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(onPressed: () {}, icon: const Icon(Icons.add_circle_outline)),
          )
        ],
      ),
    );
  }
}