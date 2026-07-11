import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';
import '../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../core/widgets/modals/dblues_bottomsheet.dart';
import '../consulta/listaconsultas/listaconsultas_controller.dart';

/// Bottom sheet de avaliação de atendimento.
class DbluesAvaliacaosheet extends StatefulWidget {
  const DbluesAvaliacaosheet({super.key});

  @override
  State<DbluesAvaliacaosheet> createState() =>
      _DbluesConsultavaluationState();
}

class _DbluesConsultavaluationState extends State<DbluesAvaliacaosheet> {
  final comentario_controller = TextEditingController();
  var _sheet_aberta = false;

  @override
  void dispose() {
    comentario_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<ListaconsultasController>()) {
      return const SizedBox.shrink();
    }

    final controller = Get.find<ListaconsultasController>();

    return Obx(() {
      final aberta = controller.avaliacao_aberta.value;
      if (aberta && !_sheet_aberta) {
        comentario_controller.clear();
      }
      _sheet_aberta = aberta;

      final consulta = controller.consulta_avaliacao.value;
      if (!aberta || consulta == null) {
        return const SizedBox.shrink();
      }

      return DbluesBottomSheet(
        esta_aberto: aberta,
        on_close: controller.fecharAvaliacao,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildCabecalho(controller, consulta.nome_medico),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s05,
                AppSpacing.s06,
                AppSpacing.s05,
                AppSpacing.s06,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildEstrelas(controller),
                  const SizedBox(height: AppSpacing.s05),
                  _buildCampoComentario(),
                  const SizedBox(height: AppSpacing.s05),
                  Obx(() => _buildBotaoEnviar(controller)),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCabecalho(ListaconsultasController controller, String medico) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Avaliar atendimento',
                  style: Get.textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                    letterSpacing: 0.88,
                  ),
                ),
                const SizedBox(height: AppSpacing.s01),
                Text(
                  medico,
                  style: Get.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: controller.fecharAvaliacao,
            child: const Icon(
              CarbonIcons.close,
              size: 24,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEstrelas(ListaconsultasController controller) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var index = 0; index < 5; index++) ...[
            if (index > 0) const SizedBox(width: AppSpacing.s03),
            GestureDetector(
              onTap: () => controller.definirNota(index + 1),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s01),
                child: Icon(
                  index + 1 <= controller.nota_avaliacao.value
                      ? CarbonIcons.star_filled
                      : CarbonIcons.star,
                  size: 34,
                  color: index + 1 <= controller.nota_avaliacao.value
                      ? AppColors.warning
                      : AppColors.borderStrong,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCampoComentario() {
    return DbluesTextField.texto(
      controlador: comentario_controller,
      sugestao: 'Deixe um comentário (opcional)',
      linhas_maximas: 3,
      comprimento_maximo: 300,
    );
  }

  Widget _buildBotaoEnviar(ListaconsultasController controller) {
    final habilitado = controller.nota_avaliacao.value > 0;

    return DbluesButton(
      label: 'Enviar avaliação',
      variant: DbluesButtonVariant.primario,
      is_disabled: !habilitado,
      on_pressed: habilitado
          ? () => controller.enviarAvaliacao(
                comentario_controller.text.trim(),
              )
          : null,
    );
  }
}
