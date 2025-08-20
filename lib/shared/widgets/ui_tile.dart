import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UITile extends StatelessWidget {
  final String? iconPath;
  final Widget? icon;
  final String title;
  final String subtitle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Color? iconBackgroundColor;
  final double iconSize;
  final double iconPadding;
  final double iconBorderRadius;
  final double horizontalSpacing;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisAlignment mainAxisAlignment;
  final VoidCallback? onTap;
  final Widget? trailing;

  const UITile({
    super.key,
    this.iconPath,
    this.icon,
    required this.title,
    required this.subtitle,
    this.titleStyle,
    this.subtitleStyle,
    this.iconBackgroundColor,
    this.iconSize = 24,
    this.iconPadding = 12,
    this.iconBorderRadius = 16,
    this.horizontalSpacing = 16,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.onTap,
    this.trailing,
  }) : assert(
          iconPath != null || icon != null,
          'Either iconPath or icon must be provided',
        );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    Widget tileContent = Row(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 2), // follow design
          padding: EdgeInsets.all(iconPadding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(iconBorderRadius),
            color: iconBackgroundColor ?? const Color(0xffF2F0E9),
          ),
          child: _buildIcon(),
        ),
        SizedBox(width: horizontalSpacing),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: titleStyle ?? textTheme.bodyLarge,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                subtitle,
                style: subtitleStyle ??
                    textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          trailing!,
        ],
      ],
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        child: tileContent,
      );
    }

    return tileContent;
  }

  Widget _buildIcon() {
    if (icon != null) {
      return SizedBox(
        width: iconSize,
        height: iconSize,
        child: icon!,
      );
    }

    return SvgPicture.asset(
      iconPath!,
      width: iconSize,
      height: iconSize,
      colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
    );
  }
}