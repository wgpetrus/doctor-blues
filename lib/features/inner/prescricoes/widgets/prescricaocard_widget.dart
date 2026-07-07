import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';
import '../prescricao_model.dart';

/// Card de prescricao exibido na lista.
class DbluesPrescricaocard extends StatelessWidget {
  const DbluesPrescricaocard({super.key, required this.prescricao});

  final PrescricaoModel prescricao;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.bg, width: 8)),
      ),
      padding: const EdgeInsets.all(AppSpacing.s05),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildIcon(),
          const SizedBox(width: AppSpacing.s04),
          Expanded(child: _buildMain()),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.brand10,
        borderRadius: AppRadius.sm,
      ),
      alignment: Alignment.center,
      child: Icon(CarbonIcons.pills, size: 22, color: AppColors.brand60),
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
                prescricao.medicamento,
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
        Text(
          '${prescricao.dosagem} · ${prescricao.frequencia}',
          style: Get.textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        if (prescricao.duracao != null) ...[
          const SizedBox(height: AppSpacing.s01),
          Text(
            prescricao.duracao!,
            style: Get.textTheme.labelSmall?.copyWith(
              color: AppColors.textPlaceholder,
            ),
          ),
        ],
        if (_temProfissional) ...[
          const SizedBox(height: AppSpacing.s03),
          Text(
            _profissionalTexto,
            style: Get.textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.s01),
        _buildDatas(),
        if (prescricao.observacoes != null) ...[
          const SizedBox(height: AppSpacing.s03),
          _buildObservacoes(),
        ],
      ],
    );
  }

  bool get _temProfissional =>
      (prescricao.profissional != null || prescricao.especialidade != null);

  String get _profissionalTexto {
    final partes = <String>[];
    if (prescricao.profissional != null) partes.add(prescricao.profissional!);
    if (prescricao.especialidade != null) partes.add(prescricao.especialidade!);
    return partes.join(' · ');
  }

  Widget _buildStatusTag() {
    final (cor, fundo) = switch (prescricao.status) {
      PrescricaoStatus.ativa => (AppColors.success, AppColors.successBg),
      PrescricaoStatus.expirada => (
          AppColors.textSecondary,
          AppColors.layer02,
        ),
      PrescricaoStatus.suspensa => (
          AppColors.suspensaText,
          AppColors.warningBg,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s03,
        vertical: AppSpacing.s01,
      ),
      decoration: BoxDecoration(color: fundo),
      child: Text(
        _rotuloStatus(),
        style: Get.textTheme.labelSmall?.copyWith(
          color: cor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  String _rotuloStatus() {
    return switch (prescricao.status) {
      PrescricaoStatus.ativa => 'Ativa',
      PrescricaoStatus.expirada => 'Expirada',
      PrescricaoStatus.suspensa => 'Suspensa',
    };
  }

  Widget _buildDatas() {
    final partes = <String>[];
    partes.add('Emitida em ${_formatarData(prescricao.emitida_em)}');
    if (prescricao.expira_em != null) {
      partes.add('Válida até ${_formatarData(prescricao.expira_em!)}');
    }

    return Text(
      partes.join(' · '),
      style: Get.textTheme.labelSmall?.copyWith(
        color: AppColors.textPlaceholder,
      ),
    );
  }

  String _formatarData(String ymd) {
    final partes = ymd.split('-');
    return '${partes[2]}/${partes[1]}/${partes[0]}';
  }

  Widget _buildObservacoes() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s04,
        vertical: AppSpacing.s03,
      ),
      decoration: BoxDecoration(
        color: AppColors.layer02,
        border: const Border(
          left: BorderSide(color: AppColors.warning, width: 3),
        ),
      ),
      child: Text(
        prescricao.observacoes!,
        style: Get.textTheme.labelSmall?.copyWith(
          color: AppColors.textSecondary,
          height: 1.45,
        ),
      ),
    );
  }
}
