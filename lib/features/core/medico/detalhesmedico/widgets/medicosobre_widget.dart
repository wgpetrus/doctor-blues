import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';
import 'medicosection_widget.dart';
import '../../medico_model.dart';

/// Seção "Sobre" do médico (formação, consultório, etc).
class DbluesMedicosobre extends StatelessWidget {
  const DbluesMedicosobre({super.key, required this.perfil});

  final MedicoModel perfil;

  @override
  Widget build(BuildContext context) {
    return DbluesMedicosection(
      title: 'Sobre',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            perfil.bio,
            style: Get.textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
          const SizedBox(height: AppSpacing.s06),
          _buildAboutBlock(
            title: 'Formação',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: perfil.formacao
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s02),
                      child: Text(
                        '• $item',
                        style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          _buildAboutBlock(
            title: 'Nome do consultório',
            child: Text(
              perfil.nomes_clinica.join(', '),
              style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
          if (perfil.afiliacoes.isNotEmpty)
            _buildAboutBlock(
              title: 'Hospitais afiliados',
              child: Text(
                perfil.afiliacoes.join(', '),
                style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
            ),
          _buildAboutBlock(
            title: 'Certificações',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: perfil.certificacoes
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s02),
                      child: Text(
                        '• $item',
                        style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          _buildAboutBlock(
            title: 'Idiomas falados',
            child: Text(
              perfil.idiomas.join(', '),
              style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutBlock({required String title, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Get.textTheme.titleLarge?.copyWith(
              color: AppColors.textSecondary,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: AppSpacing.s03),
          child,
        ],
      ),
    );
  }
}
