import 'package:flutter/material.dart';

import '../../atomics/cards/ds_card.dart';
import '../../tokens/ds_colors.dart';
import '../../tokens/ds_sizes.dart';
import '../../tokens/ds_typhograpy.dart';
import '../../tokens/ds_weight.dart';

class DsCardPokedex extends StatelessWidget {
  final String name;
  final String image;
  final String subTitle;
  final void Function()? onTap;

  const DsCardPokedex({
    required this.name,
    required this.image,
    required this.subTitle,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DsCard(
        borderColor: DsColors.tertiary.withValues(alpha: 0.15),
        content: Column(
          children: [
            Image.network(image, width: 80),
            Text(
              name,
              style: DsTypography.title.copyWith(
                fontWeight: DsFontWeights.bold,
                color: DsColors.tertiary,
                fontSize: DsFontSizes.mediumLarge,
              ),
            ),
            Text(
              name,
              style: DsTypography.title.copyWith(
                color: DsColors.gray,
                fontSize: DsFontSizes.smallMedium,
              ),
            ),
            Text(
              '#$subTitle',
              style: DsTypography.title.copyWith(
                color: DsColors.gray,
                fontSize: DsFontSizes.smallMedium,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: onTap,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
