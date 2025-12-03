import 'package:flutter/material.dart';
import 'package:movio/core/constants/colors.dart';

class MoviePropertyContainer extends StatelessWidget {
  const MoviePropertyContainer({
    super.key,
    required this.child,
  });

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: greyColor900,
        borderRadius: BorderRadius.circular(30),
      ),
      child: child,
    );
  }
}
