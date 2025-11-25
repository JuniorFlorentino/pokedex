import 'package:flutter/material.dart';
import 'package:pokedex/features/designer_system/tokens/colors.dart';

class DsCard extends StatelessWidget {
  final Widget? content;
  final double height;
  final double width;
  const DsCard({super.key, this.content, this.height = 182, this.width = 144});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: DsColors.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: content,
    );
  }
}