import 'package:flutter/material.dart';

/// A pinned, empty strip the height of the status bar. Placed first in the
/// home scroll view so that once the app bar has scrolled away, the pinned
/// search header stops below the status bar instead of underneath it.
class StatusBarSpacerDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Color color;

  StatusBarSpacerDelegate({required this.height, required this.color});

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
          BuildContext context, double shrinkOffset, bool overlapsContent) =>
      ColoredBox(color: color, child: const SizedBox.expand());

  @override
  bool shouldRebuild(StatusBarSpacerDelegate oldDelegate) =>
      height != oldDelegate.height || color != oldDelegate.color;
}

class HomeHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  HomeHeaderDelegate({
    required this.height,
    required this.child,
  });

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final theme = Theme.of(context);

    return Column(
      children: [
        /// 👇 Show blur ONLY when overlapping (scroll started)
        if (overlapsContent)
          Container(
            decoration: BoxDecoration(
              // gradient: LinearGradient(
              //   begin: Alignment.topCenter,
              //   end: Alignment.bottomCenter,
              //   colors: [
              //     theme.colorScheme.primary.withValues(alpha: 0.15),
              //     theme.colorScheme.surface.withValues(alpha: 0.15),
              //   ],
              // ),
              color: theme.colorScheme.surface.withValues(alpha: 0.15),
            ),
          ),

        /// Always show header content
        child,
      ],
    );
  }

  @override
  bool shouldRebuild(HomeHeaderDelegate oldDelegate) {
    return height != oldDelegate.height || child != oldDelegate.child;
  }
}
