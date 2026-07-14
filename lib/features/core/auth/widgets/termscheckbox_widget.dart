import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';

/// Checkbox de aceite de termos e política de privacidade (fluxo de cadastro).
class DbluesTermsCheckbox extends StatelessWidget {
  const DbluesTermsCheckbox({
    super.key,
    required this.value,
    required this.on_changed,
    required this.on_terms_tap,
    required this.on_privacy_tap,
  });

  final bool value;
  final VoidCallback on_changed;
  final VoidCallback on_terms_tap;
  final VoidCallback on_privacy_tap;

  @override
  Widget build(BuildContext context) {
    final base = Get.textTheme.bodyMedium?.copyWith(
      fontSize: 14,
      height: 1.29,
      color: AppColors.textPrimary,
    );
    final link = base?.copyWith(
      color: AppColors.brand60,
      fontWeight: FontWeight.w500,
    );

    return GestureDetector(
      onTap: on_changed,
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CheckboxBox(value: value),
          const SizedBox(width: AppSpacing.s03),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: base,
                children: [
                  const TextSpan(text: 'Li e aceito os '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: GestureDetector(
                      onTap: on_terms_tap,
                      child: Text('Termos de uso', style: link),
                    ),
                  ),
                  const TextSpan(text: ' e a '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: GestureDetector(
                      onTap: on_privacy_tap,
                      child: Text('Política de privacidade', style: link),
                    ),
                  ),
                  const TextSpan(text: ' do DoctorBlues.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckboxBox extends StatelessWidget {
  const _CheckboxBox({required this.value});

  final bool value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      margin: const EdgeInsets.only(top: 2),
      decoration: BoxDecoration(
        color: value ? AppColors.iconPrimary : AppColors.layer01,
        border: Border.all(color: AppColors.iconPrimary),
        borderRadius: BorderRadius.circular(1),
      ),
      child: value
          ? const Icon(
              CarbonIcons.checkmark,
              size: 14,
              color: AppColors.textOnColor,
            )
          : null,
    );
  }
}
