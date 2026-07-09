import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';
import 'medicoavaliacao_widget.dart';
import 'medicosection_widget.dart';
import 'medicoratingsummary_widget.dart';
import '../detalhesmedico_controller.dart';
import '../../medico_model.dart';

/// Seção de avaliações do médico.
class DbluesMedicoavaliacoes extends StatelessWidget {
  const DbluesMedicoavaliacoes({
    super.key,
    required this.controller,
    required this.perfil,
  });

  final DetalhesmedicoController controller;
  final MedicoModel perfil;

  @override
  Widget build(BuildContext context) {
    return DbluesMedicosection(
      title: 'O que os pacientes dizem',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DbluesMedicoratingsummary(controller: controller, perfil: perfil),
          const SizedBox(height: AppSpacing.s06),
          Obx(
            () {
              final avaliacoes = controller.avaliacoes_visiveis;
              return Column(
                children: avaliacoes
                    .map(
                      (review) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.s04),
                        child: DbluesMedicoavaliacao(
                          author: review.autor,
                          date: review.data,
                          rating: review.nota,
                          comment: review.comentario,
                          verified: review.verificada,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
          Obx(() {
            if (controller.avaliacoes_abertas.value ||
                perfil.avaliacoes.length <= 3) {
              return const SizedBox.shrink();
            }

            return GestureDetector(
              onTap: controller.expandirAvaliacoes,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.s04),
                decoration: BoxDecoration(
                  color: AppColors.layer01,
                  border: Border.all(color: AppColors.borderStrong),
                ),
                child: Text(
                  'Ver todas as ${controller.total_avaliacoes.value} avaliações',
                  textAlign: TextAlign.center,
                  style: Get.textTheme.labelLarge,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
