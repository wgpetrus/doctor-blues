import 'package:flutter/material.dart';
import 'package:iconsx_plus/iconsx_plus.dart';

import '../../../../core/widgets/buttons/dblues_button.dart';

/// Provedor social exibido no botão de autenticação.
enum SocialProvider { google, microsoft }

/// Botão terciário de entrada social (Google / Microsoft).
class DbluesSocialButton extends StatelessWidget {
  const DbluesSocialButton({
    super.key,
    required this.provider,
    required this.on_pressed,
    this.is_disabled = false,
  });

  final SocialProvider provider;
  final VoidCallback? on_pressed;
  final bool is_disabled;

  String get _label => switch (provider) {
    SocialProvider.google => 'Entrar com Google',
    SocialProvider.microsoft => 'Entrar com Microsoft',
  };

  Widget get _brand_icon => switch (provider) {
    SocialProvider.google => Brand(Brands.google, size: 18),
    SocialProvider.microsoft => Brand(Brands.microsoft, size: 18),
  };

  @override
  Widget build(BuildContext context) {
    return DbluesButton(
      label: _label,
      variant: DbluesButtonVariant.outline,
      content_alignment: DbluesButtonContentAlignment.entre,
      icon_position: DbluesIconPosition.end,
      trailing_widget: _brand_icon,
      is_disabled: is_disabled,
      on_pressed: on_pressed,
    );
  }
}
