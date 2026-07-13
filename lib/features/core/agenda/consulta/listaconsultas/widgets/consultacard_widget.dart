import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/widgets/avatars/dblues_avatar.dart';
import 'package:doctorblues/core/widgets/buttons/dblues_button.dart';
import 'package:doctorblues/core/widgets/cards/dblues_card.dart';
import 'package:doctorblues/core/widgets/chips/dblues_chip.dart';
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
    return DbluesCard(
      borda_inferior: true,
      mostrar_borda: false,
      padding: EdgeInsets.zero,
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
                  DbluesAvatar(
                    nome: consulta.nome_medico,
                    foto_url: consulta.foto,
                    tamanho: DbluesAvatarSize.medio,
                    formato: DbluesAvatarShape.arredondado,
                    altura: 64,
                    alinhamento_imagem: Alignment.topCenter,
                  ),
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
            DbluesChip(
              rotulo: AgendaHelper.rotuloStatus(consulta.status),
              estilo: switch (consulta.status) {
                ConsultaStatus.aguardando => DbluesChipStyle.informacao,
                ConsultaStatus.concluida => DbluesChipStyle.sucesso,
                ConsultaStatus.cancelada => DbluesChipStyle.perigo,
              },
            ),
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
            DbluesChip(
              rotulo: '',
              icone: consulta.tipo == ConsultaTipo.online
                  ? CarbonIcons.video_chat
                  : CarbonIcons.location,
              estilo: consulta.tipo == ConsultaTipo.online
                  ? DbluesChipStyle.informacao
                  : DbluesChipStyle.presencial,
              tamanho: DbluesChipSize.pequeno,
              icone_tamanho: 14,
              largura_fixa: 26,
              altura_fixa: 22,
            ),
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
            if (showActions)
              DbluesChip(
                rotulo: AgendaHelper.formatarRelativo(consulta.inicio),
                estilo: DbluesChipStyle.informacao,
                cor_texto: AppColors.brand70,
                mostrar_borda: false,
              ),
          ],
        ),
      ],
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
}
