import 'package:folio/theme/colors/colors.dart';
import 'package:flutter/material.dart';

class BottomCard extends StatelessWidget {
  const BottomCard({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(28.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36.0,
            height: 4.0,
            margin: const EdgeInsets.only(top: 12.0, bottom: 8.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999.0),
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
            ),
          ),
          if (child != null) child!,
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8.0),
        ],
      ),
    );
  }
}

Future<void> showBottomCard({
  required BuildContext context,
  Widget? child,
  bool rootNavigator = true,
}) async =>
    await showModalBottomSheet(
        backgroundColor: const Color(0x00000000),
        useRootNavigator: rootNavigator,
        elevation: 0,
        isDismissible: true,
        isScrollControlled: true,
        context: context,
        builder: (context) => BottomCard(child: child));
