import 'package:flutter/rendering.dart';
import 'package:pokedex/features/designer_system/tokens/colors.dart';
import 'package:pokedex/features/designer_system/tokens/font_sizes.dart';
import 'package:pokedex/features/designer_system/tokens/font_weight.dart';

class DsTypography {
  static const TextStyle title = TextStyle(
    fontSize: DsFontSizes.xxxLarge,
    fontWeight: DsFontWeights.regular,
    color: DsColors.secondary,
  );

  static const TextStyle h1 = TextStyle(
    fontSize: DsFontSizes.xLarge,
    fontWeight: DsFontWeights.regular,
    color: DsColors.tertiary,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: DsFontSizes.medium,
    fontWeight: DsFontWeights.regular,
    color: DsColors.tertiary,
  );

  static const TextStyle bigNumber = TextStyle(
    fontSize: DsFontSizes.xxxxxLarge,
    fontWeight: DsFontWeights.regular,
    color: DsColors.primary,
  );

  static const TextStyle label = TextStyle(
    fontSize: DsFontSizes.medium,
    fontWeight: DsFontWeights.regular,
    color: DsColors.primary,
  );

}