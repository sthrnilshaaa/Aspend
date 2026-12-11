import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/const/app_dimensions.dart';
import '../core/utils/transaction_utils.dart';

/// The tinted rounded square with a category's icon, sized for list rows.
class CategoryAvatar extends StatelessWidget {
  final String category;
  final double size;

  const CategoryAvatar({super.key, required this.category, this.size = 44});

  @override
  Widget build(BuildContext context) {
    final color = TransactionUtils.getCategoryColor(category);
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.26),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: SvgPicture.asset(
        TransactionUtils.getCategorySvg(category),
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}
