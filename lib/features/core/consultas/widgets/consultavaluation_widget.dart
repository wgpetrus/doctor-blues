import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';
import '../listaconsultas/listaconsultas_controller.dart';

/// Bottom sheet de avaliação de atendimento.
class DbluesConsultavaluation extends StatefulWidget {
  const DbluesConsultavaluation({super.key});

  @override
  State<DbluesConsultavaluation> createState() =>
      _DbluesConsultavaluationState();
}

class _DbluesConsultavaluationState extends State<DbluesConsultavaluation> {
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

      if (!aberta) {
        return const SizedBox.shrink();
      }

      final consulta = controller.consulta_avaliacao.value;
      if (consulta == null) return const SizedBox.shrink();

      return Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: controller.fecharAvaliacao,
              child: const ColoredBox(color: AppColors.scrim),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Material(
              color: AppColors.layer01,
              elevation: 16,
              shadowColor: const Color(0x2E000000),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHead(controller, consulta.nome_medico),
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
                          _buildStars(controller),
                          const SizedBox(height: AppSpacing.s05),
                          _buildCommentField(),
                          const SizedBox(height: AppSpacing.s05),
                          Obx(() => _buildSubmitButton(controller)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildHead(ListaconsultasController controller, String medico) {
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

  Widget _buildStars(ListaconsultasController controller) {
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

  Widget _buildCommentField() {
    return TextField(
      controller: comentario_controller,
      maxLines: 3,
      maxLength: 300,
      style: Get.textTheme.bodyMedium,
      decoration: InputDecoration(
        hintText: 'Deixe um comentário (opcional)',
        hintStyle: Get.textTheme.bodyMedium?.copyWith(
          color: AppColors.textPlaceholder,
        ),
        counterStyle: Get.textTheme.labelSmall?.copyWith(
          color: AppColors.textSecondary,
        ),
        contentPadding: const EdgeInsets.all(AppSpacing.s04),
        filled: true,
        fillColor: AppColors.layer01,
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppRadius.none,
          borderSide: BorderSide(color: AppColors.borderStrong),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppRadius.none,
          borderSide: BorderSide(color: AppColors.brand60, width: 2),
        ),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.none,
          borderSide: BorderSide(color: AppColors.borderStrong),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(ListaconsultasController controller) {
    final habilitado = controller.nota_avaliacao.value > 0;

    return Opacity(
      opacity: habilitado ? 1 : 0.55,
      child: GestureDetector(
        onTap: habilitado
            ? () => controller.enviarAvaliacao(
                  comentario_controller.text.trim(),
                )
            : null,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          alignment: Alignment.center,
          color: AppColors.brand60,
          child: Text(
            'Enviar avaliação',
            style: Get.textTheme.labelLarge?.copyWith(
              color: AppColors.textOnColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
