import 'package:flutter/material.dart';
import 'package:folio/theme/expressive.dart';

class NavItem {
  final String title;
  final Widget icon;
  final Widget activeIcon;

  const NavItem(
      {required this.title, required this.icon, required this.activeIcon});
}

class NavbarItem extends StatelessWidget {
  const NavbarItem({
    super.key,
    required this.item,
    required this.active,
    required this.onTap,
  });

  final NavItem item;
  final bool active;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final activeColor = colorScheme.onSecondaryContainer;
    final inactiveColor = colorScheme.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: M3Expressive.mediumDuration,
            curve: M3Expressive.spatialCurve,
            padding: active
                ? const EdgeInsets.symmetric(horizontal: 20.0, vertical: 6.0)
                : const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
            decoration: BoxDecoration(
              color:
                  active ? colorScheme.secondaryContainer : Colors.transparent,
              borderRadius: BorderRadius.circular(M3Expressive.radiusPill),
            ),
            child: AnimatedScale(
              scale: active ? 1.06 : 1.0,
              duration: M3Expressive.fastDuration,
              curve: M3Expressive.spatialCurve,
              child: IconTheme(
                data: IconThemeData(
                  color: active ? activeColor : inactiveColor,
                  size: 23.0,
                ),
                child: active ? item.activeIcon : item.icon,
              ),
            ),
          ),
          const SizedBox(height: 3.0),
          AnimatedDefaultTextStyle(
            duration: M3Expressive.fastDuration,
            curve: M3Expressive.emphasizedCurve,
            style: TextStyle(
              fontSize: 11.0,
              fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              letterSpacing: active ? 0.1 : 0.0,
              color: active ? colorScheme.onSurface : inactiveColor,
            ),
            child: Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
