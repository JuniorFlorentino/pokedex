import 'package:flutter/material.dart';

class DsGridView extends StatelessWidget {
  final int crossAxisCount;
  final List<Widget> children;
  final ScrollPhysics? physics;
  const DsGridView({
    required this.crossAxisCount,
    required this.children,
    this.physics,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: physics,
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        return children[index];
      },
      itemCount: children.length,
    );
  }
}
