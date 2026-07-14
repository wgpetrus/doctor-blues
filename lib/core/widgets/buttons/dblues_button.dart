import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme.dart';

/// Posição do ícone opcional no [DbluesButton].
enum DbluesIconPosition { start, end }

/// Alinhamento do label e ícone dentro do botão.
enum DbluesButtonContentAlignment { centro, inicio, entre }

/// Variante visual do botão.
enum DbluesButtonVariant {
  primario,
  secundario,
  outline,
  perigo,
  fantasma,
  outline_perigo,
}

/// Largura do botão.
enum DbluesButtonWidth { completo, automatico, fixo }

/// Botão de ação do app, com variantes e estados.
class DbluesButton extends StatelessWidget {
  const DbluesButton({
    super.key,
    required this.label,
    required this.on_pressed,
    this.icon,
    this.trailing_widget,
    this.icon_color,
    this.icon_size = 20,
    this.icon_gap,
    this.icon_position = DbluesIconPosition.end,
    this.content_alignment = DbluesButtonContentAlignment.centro,
    this.height = 48,
    this.variant = DbluesButtonVariant.primario,
    this.width = DbluesButtonWidth.completo,
    this.fixed_width,
    this.is_disabled = false,
    this.is_loading = false,
  });

  final String label;
  final VoidCallback? on_pressed;
  final IconData? icon;

  /// Ícone custom (ex.: logomarca). Tem prioridade sobre [icon].
  final Widget? trailing_widget;
  final Color? icon_color;
  final double icon_size;
  final double? icon_gap;
  final DbluesIconPosition icon_position;
  final DbluesButtonContentAlignment content_alignment;
  final double height;
  final DbluesButtonVariant variant;
  final DbluesButtonWidth width;
  final double? fixed_width;
  final bool is_disabled;
  final bool is_loading;

  @override
  Widget build(BuildContext context) {
    final effective_width = switch (width) {
      DbluesButtonWidth.completo => double.infinity,
      DbluesButtonWidth.automatico => null,
      DbluesButtonWidth.fixo => fixed_width,
    };

    final effective_on_pressed = (is_disabled || on_pressed == null)
        ? null
        : on_pressed;

    return SizedBox(
      width: effective_width,
      height: height,
      child: ElevatedButton(
        onPressed: effective_on_pressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _backgroundColor(),
          foregroundColor: _textColor(),
          elevation: 0,
          shape: RoundedRectangleBorder(
            side: _borderSide(),
            borderRadius: AppRadius.none,
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
          disabledBackgroundColor: _disabledBackgroundColor(),
        ),
        child: is_loading
            ? const Center(child: CircularProgressIndicator())
            : _buildContent(),
      ),
    );
  }

  TextStyle? _labelStyle() {
    final base = Get.textTheme.titleMedium;
    final color = _textColor();

    final weight = switch (variant) {
      DbluesButtonVariant.primario ||
      DbluesButtonVariant.secundario ||
      DbluesButtonVariant.perigo => FontWeight.w600,
      _ => FontWeight.w400,
    };

    return base?.copyWith(color: color, fontWeight: weight);
  }

  Widget _buildContent() {
    final labelWidget = Text(label, style: _labelStyle());

    final trailing =
        trailing_widget ??
        (icon != null
            ? Icon(icon, size: icon_size, color: icon_color ?? _textColor())
            : null);

    if (trailing == null) {
      return Align(alignment: _contentAlignment(), child: labelWidget);
    }

    final gap = icon_gap ?? AppSpacing.s03;

    final children = icon_position == DbluesIconPosition.start
        ? [trailing, SizedBox(width: gap), labelWidget]
        : [labelWidget, SizedBox(width: gap), trailing];

    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: _mainAxisAlignment(),
        mainAxisSize: MainAxisSize.max,
        children: children,
      ),
    );
  }

  MainAxisAlignment _mainAxisAlignment() {
    return switch (content_alignment) {
      DbluesButtonContentAlignment.centro => MainAxisAlignment.center,
      DbluesButtonContentAlignment.inicio => MainAxisAlignment.start,
      DbluesButtonContentAlignment.entre => MainAxisAlignment.spaceBetween,
    };
  }

  Alignment _contentAlignment() {
    return switch (content_alignment) {
      DbluesButtonContentAlignment.centro => Alignment.center,
      DbluesButtonContentAlignment.inicio => Alignment.centerLeft,
      DbluesButtonContentAlignment.entre => Alignment.centerLeft,
    };
  }

  Color _backgroundColor() {
    if (is_disabled) return _disabledBackgroundColor();

    return switch (variant) {
      DbluesButtonVariant.primario => AppColors.brand60,
      DbluesButtonVariant.secundario => AppColors.textPrimary,
      DbluesButtonVariant.outline => AppColors.layer01,
      DbluesButtonVariant.perigo => AppColors.danger,
      DbluesButtonVariant.fantasma => AppColors.layer01,
      DbluesButtonVariant.outline_perigo => AppColors.layer01,
    };
  }

  Color _textColor() {
    if (is_disabled) return AppColors.textPlaceholder;

    return switch (variant) {
      DbluesButtonVariant.primario => AppColors.textOnColor,
      DbluesButtonVariant.secundario => AppColors.textOnColor,
      DbluesButtonVariant.outline => AppColors.brand60,
      DbluesButtonVariant.perigo => AppColors.textOnColor,
      DbluesButtonVariant.fantasma => AppColors.textPrimary,
      DbluesButtonVariant.outline_perigo => AppColors.dangerText,
    };
  }

  Color _disabledBackgroundColor() {
    return switch (variant) {
      DbluesButtonVariant.primario => AppColors.layerHover,
      DbluesButtonVariant.secundario => AppColors.layerHover,
      DbluesButtonVariant.outline => AppColors.layer01,
      DbluesButtonVariant.perigo => AppColors.layerHover,
      DbluesButtonVariant.fantasma => AppColors.layer01,
      DbluesButtonVariant.outline_perigo => AppColors.layer01,
    };
  }

  BorderSide _borderSide() {
    return switch (variant) {
      DbluesButtonVariant.outline => BorderSide(color: AppColors.brand60),
      DbluesButtonVariant.fantasma => BorderSide(color: AppColors.borderStrong),
      DbluesButtonVariant.outline_perigo => BorderSide(
        color: AppColors.dangerBorder,
      ),
      _ => BorderSide.none,
    };
  }
}
