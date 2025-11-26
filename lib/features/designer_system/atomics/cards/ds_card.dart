import 'package:flutter/material.dart';

import '../../tokens/ds_colors.dart';

class DsCard extends StatelessWidget {
  final Widget? content;
  final double height;
  final double width;
  final Color? borderColor;
  const DsCard({
    super.key,
    this.content,
    this.height = 182,
    this.width = 144,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: DsColors.secondary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor ?? Colors.transparent),
      ),
      child: content,
    );
  }
}
