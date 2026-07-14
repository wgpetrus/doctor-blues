import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';

typedef PasswordRuleTest = bool Function(String value);

/// Regra individual exibida no checklist de senha.
class PasswordRule {
  const PasswordRule({required this.label, required this.test});

  final String label;
  final PasswordRuleTest test;
}

bool _hasMinLength(String value) => RegExp(r'^\S{8,}$').hasMatch(value);

bool _hasLetter(String value) => RegExp(r'[a-zA-Z]').hasMatch(value);

bool _hasDigit(String value) => RegExp(r'\d').hasMatch(value);

bool _hasSpecialChar(String value) => RegExp(r'[^a-zA-Z0-9]').hasMatch(value);

/// Checklist visual de requisitos de senha (fluxo de cadastro).
class DbluesPasswordRules extends StatelessWidget {
  const DbluesPasswordRules({super.key, required this.password});

  final String password;

  static final rules = <PasswordRule>[
    const PasswordRule(
      label: 'Ao menos 8 caracteres (sem espaços)',
      test: _hasMinLength,
    ),
    const PasswordRule(
      label: 'Ao menos 1 letra (a–z)',
      test: _hasLetter,
    ),
    const PasswordRule(
      label: 'Ao menos 1 número (0–9)',
      test: _hasDigit,
    ),
    const PasswordRule(
      label: 'Ao menos 1 caractere especial (*#@!)',
      test: _hasSpecialChar,
    ),
  ];

  /// Retorna `true` quando [password] atende todas as regras.
  static bool meetsAll(String password) =>
      rules.every((rule) => rule.test(password));

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final rule in rules) ...[
          _RuleItem(
            label: rule.label,
            is_met: rule.test(password),
          ),
          if (rule != rules.last) const SizedBox(height: AppSpacing.s02),
        ],
      ],
    );
  }
}

class _RuleItem extends StatelessWidget {
  const _RuleItem({required this.label, required this.is_met});

  final String label;
  final bool is_met;

  @override
  Widget build(BuildContext context) {
    final color = is_met ? AppColors.success : AppColors.textPlaceholder;

    return Row(
      children: [
        Icon(
          is_met ? CarbonIcons.checkmark : CarbonIcons.circle_dash,
          size: 16,
          color: color,
        ),
        const SizedBox(width: AppSpacing.s03),
        Expanded(
          child: Text(
            label,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: 12,
              height: 1.33,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
