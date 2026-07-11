import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/widgets/buttons/dblues_button.dart';
import 'package:doctorblues/features/core/agenda/consulta/consulta_model.dart';
import '../../../helpers/agenda_helper.dart';

/// Card de consulta exibido na lista.
class DbluesConsultacard extends StatelessWidget {
  const DbluesConsultacard({
    super.key,
    required this.consulta,
    required this.showActions,
    required this.onOpen,
    this.onCancel,
    this.onReschedule,
    this.onReview,
  });

  final ConsultaModel consulta;
  final bool showActions;
  final VoidCallback onOpen;
  final VoidCallback? onCancel;
  final VoidCallback? onReschedule;
  final VoidCallback? onReview;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.bg, width: 8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: onOpen,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.s05),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAvatar(),
                  const SizedBox(width: AppSpacing.s04),
                  Expanded(child: _buildMain()),
                ],
              ),
            ),
          ),
          if (showActions) ...[
            const Divider(height: 1, color: AppColors.borderSubtle),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s05,
                vertical: AppSpacing.s04,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: DbluesButton(
                      label: 'Cancelar',
                      variant: DbluesButtonVariant.outline,
                      height: 42,
                      on_pressed: onCancel,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s04),
                  Expanded(
                    child: DbluesButton(
                      label: 'Remarcar',
                      variant: DbluesButtonVariant.primario,
                      height: 42,
                      on_pressed: onReschedule,
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (!showActions &&
              consulta.status == ConsultaStatus.concluida &&
              !consulta.tem_avaliacao &&
              onReview != null) ...[
            const Divider(height: 1, color: AppColors.borderSubtle),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s05,
                vertical: AppSpacing.s04,
              ),
              child: DbluesButton(
                label: 'Avaliar atendimento',
                variant: DbluesButtonVariant.outline,
                height: 40,
                icon: CarbonIcons.star_filled,
                icon_position: DbluesIconPosition.start,
                icon_color: AppColors.warning,
                icon_size: 14,
                icon_gap: AppSpacing.s02,
                on_pressed: onReview,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    final foto = consulta.foto;
    return Container(
      width: 56,
      height: 64,
      decoration: BoxDecoration(
        color: AppColors.brand10,
        borderRadius: AppRadius.sm,
      ),
      clipBehavior: Clip.antiAlias,
      child: foto != null && foto.isNotEmpty
          ? Image.network(
              foto,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => _buildInitials(),
            )
          : _buildInitials(),
    );
  }

  Widget _buildInitials() {
    return Center(
      child: Text(
        AgendaHelper.iniciais(consulta.nome_medico),
        style: Get.textTheme.titleMedium?.copyWith(
          color: AppColors.brand70,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildMain() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                consulta.nome_medico,
                style: Get.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s03),
            _buildStatusTag(),
          ],
        ),
        const SizedBox(height: AppSpacing.s02),
        Row(
          children: [
            Flexible(
              fit: FlexFit.loose,
              child: Text(
                consulta.servico,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s03),
            _buildKindBadge(),
          ],
        ),
        const SizedBox(height: AppSpacing.s04),
        Wrap(
          spacing: AppSpacing.s04,
          runSpacing: AppSpacing.s02,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _buildMetaItem(
              CarbonIcons.calendar,
              AgendaHelper.formatarData(consulta.inicio),
            ),
            _buildMetaItem(
              CarbonIcons.time,
              AgendaHelper.formatarHora(consulta.inicio),
            ),
            if (showActions) _buildRelativeBadge(),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusTag() {
    final (color, border, background) = switch (consulta.status) {
      ConsultaStatus.aguardando => (
          AppColors.brand60,
          AppColors.brand40,
          AppColors.brand10,
        ),
      ConsultaStatus.concluida => (
          AppColors.success,
          AppColors.successBorder,
          AppColors.successBg,
        ),
      ConsultaStatus.cancelada => (
          AppColors.danger,
          AppColors.dangerBorderSoft,
          AppColors.dangerBg,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s03,
        vertical: AppSpacing.s01,
      ),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(color: border),
      ),
      child: Text(
        AgendaHelper.rotuloStatus(consulta.status),
        style: Get.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildKindBadge() {
    final isOnline = consulta.tipo == ConsultaTipo.online;

    return Container(
      width: 26,
      height: 22,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isOnline ? AppColors.brand10 : AppColors.presencialBg,
        border: Border.all(
          color: isOnline ? AppColors.brand40 : AppColors.presencialBorder,
        ),
      ),
      child: Icon(
        isOnline ? CarbonIcons.video_chat : CarbonIcons.location,
        size: 14,
        color: isOnline ? AppColors.brand60 : AppColors.presencialIcon,
      ),
    );
  }

  Widget _buildMetaItem(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.iconSecondary),
        const SizedBox(width: AppSpacing.s02),
        Text(
          label,
          style: Get.textTheme.bodySmall?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildRelativeBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s03,
        vertical: AppSpacing.s01,
      ),
      color: AppColors.brand10,
      child: Text(
        AgendaHelper.formatarRelativo(consulta.inicio),
        style: Get.textTheme.labelSmall?.copyWith(
          color: AppColors.brand70,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
