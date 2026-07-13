import 'package:flutter/material.dart';

import '../../../app_theme.dart';

/// Card base reutilizável com borda, padding e sombra configuráveis.
class DbluesCard extends StatelessWidget {
  const DbluesCard({
    super.key,
    required this.child,
    this.on_tap,
    this.mostrar_borda = true,
    this.borda_inferior = false,
    this.borda_completa = false,
    this.padding,
    this.sombra = false,
    this.cor_fundo,
    this.margin,
  });

  final Widget child;
  final VoidCallback? on_tap;
  final bool mostrar_borda;
  final bool borda_inferior;
  final bool borda_completa;
  final EdgeInsets? padding;
  final bool sombra;
  final Color? cor_fundo;
  final EdgeInsets? margin;

  Border? get _borda {
    if (borda_inferior) {
      return const Border(
        bottom: BorderSide(color: AppColors.bg, width: 8),
      );
    }
    if (!mostrar_borda) return null;
    if (borda_completa) {
      return Border.all(color: AppColors.borderSubtle);
    }
    return const Border(
      bottom: BorderSide(color: AppColors.borderSubtle),
    );
  }

  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: cor_fundo ?? AppColors.layer01,
        border: _borda,
        boxShadow: sombra ? AppShadows.dropdown : null,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSpacing.s05),
        child: child,
      ),
    );

    if (on_tap == null) return card;

    return GestureDetector(
      onTap: on_tap,
      behavior: HitTestBehavior.opaque,
      child: card,
    );
  }
}
