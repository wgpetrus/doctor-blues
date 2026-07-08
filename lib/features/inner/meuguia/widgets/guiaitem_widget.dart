import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';
import '../meuguia_model.dart';

/// Item individual exibido na lista do guia (medicamento, atividade, etc.).
class DbluesGuiaitem extends StatelessWidget {
  const DbluesGuiaitem({
    super.key,
    required this.item,
    required this.is_concluido,
    required this.on_toggle,
  });

  final MeuguiaItemModel item;
  final bool is_concluido;
  final VoidCallback on_toggle;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: is_concluido ? 0.55 : 1,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s04),
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border.all(color: AppColors.borderSubtle),
        ),
        child: Row(
          children: [
            _buildTime(),
            const SizedBox(width: AppSpacing.s04),
            _buildIcon(),
            const SizedBox(width: AppSpacing.s04),
            Expanded(child: _buildBody()),
            const SizedBox(width: AppSpacing.s04),
            _buildCheck(),
          ],
        ),
      ),
    );
  }

  Widget _buildTime() {
    return SizedBox(
      width: 46,
      child: Text(
        item.horario,
        style: Get.textTheme.bodySmall?.copyWith(
          fontFamily: AppFonts.mono,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.brand70,
          decoration: is_concluido ? TextDecoration.lineThrough : null,
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.brand10,
        borderRadius: AppRadius.sm,
      ),
      child: Icon(
        _iconForKind(item.kind),
        size: 18,
        color: AppColors.brand60,
      ),
    );
  }

  IconData _iconForKind(MeuguiaKind kind) {
    switch (kind) {
      case MeuguiaKind.med:
        return CarbonIcons.pills;
      case MeuguiaKind.activity:
        return CarbonIcons.run;
      case MeuguiaKind.measure:
        return CarbonIcons.meter;
      case MeuguiaKind.habito:
        return CarbonIcons.star;
    }
  }

  Widget _buildBody() {
    final children = <Widget>[
      Text(
        item.titulo,
        style: Get.textTheme.titleSmall?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          decoration: is_concluido ? TextDecoration.lineThrough : null,
        ),
      ),
      const SizedBox(height: AppSpacing.s01),
      Text(
        item.subtitulo,
        style: Get.textTheme.labelSmall?.copyWith(fontSize: 12),
      ),
    ];

    if (item.prescrito_por != null) {
      children.addAll([
        const SizedBox(height: AppSpacing.s01),
        Text(
          'Prescrito · ${item.prescrito_por!}',
          style: Get.textTheme.labelSmall?.copyWith(
            fontSize: 10,
            color: AppColors.brand60,
            fontWeight: FontWeight.w600,
          ),
        ),
      ]);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  Widget _buildCheck() {
    return GestureDetector(
      onTap: on_toggle,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: is_concluido ? AppColors.brand60 : AppColors.layer01,
          border: Border.all(
            color: is_concluido ? AppColors.brand60 : AppColors.borderStrong,
            width: 1.5,
          ),
        ),
        child: is_concluido
            ? const Icon(
                CarbonIcons.checkmark,
                size: 14,
                color: AppColors.textOnColor,
              )
            : null,
      ),
    );
  }
}
