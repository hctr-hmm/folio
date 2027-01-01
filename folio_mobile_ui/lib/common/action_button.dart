import 'package:flutter/material.dart';
import 'package:folio/theme/expressive.dart';

class ActionButton extends StatelessWidget {
  const ActionButton(
      {super.key, required this.label, this.activeColor, this.onTap});

  final Color? activeColor;
  final void Function()? onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bgColor = activeColor != null
        ? activeColor!.withValues(alpha: 0.18)
        : colorScheme.secondaryContainer;
    final fgColor = activeColor ?? colorScheme.onSecondaryContainer;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 3.0),
      child: Material(
        color: bgColor,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: M3Expressive.fastDuration,
            curve: M3Expressive.spatialCurve,
            height: 40.0,
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18.0),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: fgColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
