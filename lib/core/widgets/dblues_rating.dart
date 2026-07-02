import 'package:flutter/material.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../app_theme.dart';

/// Exibe uma nota em estrelas (0.0 a 5.0), com preenchimento parcial.
class DbluesRating extends StatelessWidget {
  const DbluesRating({super.key, required this.value, this.size = 12});

  final double value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final icon = value >= index + 1
            ? CarbonIcons.star_filled
            : value >= index + 0.5
                ? CarbonIcons.star_half
                : CarbonIcons.star;
        return Icon(icon, size: size, color: AppColors.warning);
      }),
    );
  }
}
