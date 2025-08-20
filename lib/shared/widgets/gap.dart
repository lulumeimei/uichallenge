import 'package:flutter/material.dart';

/// A widget that creates consistent spacing between elements.
/// Provides predefined gap sizes for maintaining design consistency.
class Gap extends StatelessWidget {
  final double size;

  const Gap(this.size, {super.key});

  /// Extra small gap - 4px
  const Gap.xs({super.key}) : size = 4;

  /// Small gap - 8px
  const Gap.small({super.key}) : size = 8;

  /// Medium gap - 16px
  const Gap.medium({super.key}) : size = 16;

  /// Large gap - 24px
  const Gap.large({super.key}) : size = 24;

  /// Extra large gap - 32px
  const Gap.xl({super.key}) : size = 32;

  /// Extra extra large gap - 48px
  const Gap.xxl({super.key}) : size = 48;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: size, width: size);
  }
}

/// Horizontal gap widget for row layouts
class GapH extends StatelessWidget {
  final double width;

  const GapH(this.width, {super.key});

  /// Extra small horizontal gap - 4px
  const GapH.xs({super.key}) : width = 4;

  /// Small horizontal gap - 8px
  const GapH.small({super.key}) : width = 8;

  /// Medium horizontal gap - 16px
  const GapH.medium({super.key}) : width = 16;

  /// Large horizontal gap - 24px
  const GapH.large({super.key}) : width = 24;

  /// Extra large horizontal gap - 32px
  const GapH.xl({super.key}) : width = 32;

  /// Extra extra large horizontal gap - 48px
  const GapH.xxl({super.key}) : width = 48;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}

/// Vertical gap widget for column layouts
class GapV extends StatelessWidget {
  final double height;

  const GapV(this.height, {super.key});

  /// Extra small vertical gap - 4px
  const GapV.xs({super.key}) : height = 4;

  /// Small vertical gap - 8px
  const GapV.small({super.key}) : height = 8;

  /// Medium vertical gap - 16px
  const GapV.medium({super.key}) : height = 16;

  /// Large vertical gap - 24px
  const GapV.large({super.key}) : height = 24;

  /// Extra large vertical gap - 32px
  const GapV.xl({super.key}) : height = 32;

  /// Extra extra large vertical gap - 48px
  const GapV.xxl({super.key}) : height = 48;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}