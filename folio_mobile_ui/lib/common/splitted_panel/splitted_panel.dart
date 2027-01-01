import 'package:folio/models/settings.dart';
import 'package:folio/theme/expressive.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplittedPanel extends StatelessWidget {
  const SplittedPanel({
    super.key,
    this.children,
    this.title,
    this.padding,
    this.cardPadding,
    this.hasShadow = true,
    this.isSeparated = false,
    this.spacing = M3Expressive.segmentedGap,
    this.isTransparent = false,
    this.hasBorder = false,
  });

  final List<Widget>? children;
  final Widget? title;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? cardPadding;
  final bool hasShadow;
  final bool isSeparated;
  final double spacing;
  final bool isTransparent;
  final bool hasBorder;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final double sp = isSeparated ? 8.0 : spacing;

    final List<Widget> segmentedItems = [];

    if (children != null) {
      final total = children!.length;
      for (var i = 0; i < total; i++) {
        final radius = isSeparated
            ? BorderRadius.circular(M3Expressive.radiusLarge)
            : M3Expressive.segmentedRadius(i, total);
        segmentedItems.add(
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: i == 0 ? 0.0 : sp),
            decoration: BoxDecoration(
              color: isTransparent
                  ? Colors.transparent
                  : colorScheme.surfaceContainerLow,
              borderRadius: radius,
              border: hasBorder
                  ? Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                      width: 1.0,
                    )
                  : null,
            ),
            clipBehavior: isTransparent ? Clip.none : Clip.antiAlias,
            padding: cardPadding ?? EdgeInsets.zero,
            child: children![i],
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          SplittedPanelTitle(
            title: title!,
            leftPadding: (padding?.horizontal ?? 48.0) / 2,
          ),
        if (children != null)
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              boxShadow: [
                if (hasShadow &&
                    Provider.of<SettingsProvider>(context, listen: false)
                        .shadowEffect)
                  BoxShadow(
                    offset: const Offset(0, 10),
                    blurRadius: 20.0,
                    color: Theme.of(context).shadowColor.withValues(alpha: 0.2),
                  )
              ],
            ),
            padding: padding ??
                const EdgeInsets.only(bottom: 20.0, left: 20.0, right: 20.0),
            child: Column(children: segmentedItems),
          ),
      ],
    );
  }
}

class SplittedPanelTitle extends StatelessWidget {
  const SplittedPanelTitle(
      {super.key, required this.title, this.leftPadding = 20.0});

  final Widget title;
  final double leftPadding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.only(left: 16.0 + leftPadding, bottom: 10.0),
      child: DefaultTextStyle(
        style: Theme.of(context).textTheme.titleSmall!.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 13.5,
              letterSpacing: 0.2,
              color: colorScheme.primary,
            ),
        child: title,
      ),
    );
  }
}
