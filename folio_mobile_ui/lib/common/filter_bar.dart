import 'dart:math';

import 'package:folio/theme/colors/colors.dart';
import 'package:flutter/material.dart';

class FilterBar extends StatefulWidget implements PreferredSizeWidget {
  const FilterBar({
    super.key,
    required this.items,
    required this.controller,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 24.0),
    this.disableFading = false,
    this.scrollable = true,
    this.censored = false,
    this.tabAlignment = TabAlignment.start,
    this.pillStyle = false,
  }) : assert(items.length == controller.length);

  final List<Widget> items;
  final TabController controller;
  final EdgeInsetsGeometry padding;
  final Function(int)? onTap;
  final bool disableFading;
  final bool scrollable;
  final bool censored;
  final TabAlignment tabAlignment;
  final bool pillStyle;

  @override
  Size get preferredSize => Size.fromHeight(pillStyle ? 48.0 : 42.0);

  @override
  State<FilterBar> createState() => _FilterBarState();
}

class _FilterBarState extends State<FilterBar> {
  List<double> censoredItemsWidth = [];
  @override
  void initState() {
    super.initState();

    censoredItemsWidth = List.generate(
            widget.items.length, (index) => 25 + Random().nextDouble() * 50)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tabbar = TabBar(
      controller: widget.controller,
      isScrollable: widget.scrollable,
      physics: const BouncingScrollPhysics(),
      // M3 Expressive kapszula fülstílus
      labelStyle: Theme.of(context).textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 14.0,
          ),
      unselectedLabelStyle: Theme.of(context).textTheme.labelLarge!.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 14.0,
          ),
      labelPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      labelColor: colorScheme.onSecondaryContainer,
      unselectedLabelColor: colorScheme.onSurfaceVariant,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(999.0),
      ),
      indicatorPadding:
          const EdgeInsets.symmetric(horizontal: 2.0, vertical: 6.0),
      dividerColor: Colors.transparent,
      splashBorderRadius: BorderRadius.circular(999.0),
      overlayColor: WidgetStateProperty.all(
          colorScheme.secondaryContainer.withValues(alpha: 0.3)),
      // tabs
      padding: EdgeInsets.zero,
      tabs: widget.censored
          ? censoredItemsWidth
              .map(
                (e) => Tab(
                  child: Container(
                    width: e,
                    height: 15,
                    decoration: BoxDecoration(
                      color: AppColors.of(context).text.withValues(alpha: .45),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              )
              .toList()
          : widget.items,
      onTap: widget.onTap,
      tabAlignment: widget.tabAlignment,
    );

    return Container(
      width: MediaQuery.of(context).size.width,
      height: widget.pillStyle ? 48.0 : 48.0,
      padding: widget.padding,
      child: widget.disableFading
          ? tabbar
          : AnimatedBuilder(
              animation: widget.controller.animation!,
              builder: (ctx, child) {
                // avoid fading over selected tab
                return ShaderMask(
                    shaderCallback: (Rect bounds) {
                      final Color bg =
                          Theme.of(context).scaffoldBackgroundColor;
                      final double index = widget.controller.animation!.value;
                      return LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            index < 0.2 ? Colors.transparent : bg,
                            Colors.transparent,
                            Colors.transparent,
                            index > widget.controller.length - 1.2
                                ? Colors.transparent
                                : bg
                          ],
                          stops: const [
                            0,
                            0.1,
                            0.9,
                            1
                          ]).createShader(bounds);
                    },
                    blendMode: BlendMode.dstOut,
                    child: child);
              },
              child: tabbar,
            ),
    );
  }
}
