import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme.dart';

/// Estilo visual do [DbluesChip].
enum DbluesChipStyle {
  padrao,
  sucesso,
  perigo,
  alerta,
  informacao,
  presencial,
  neutro,
  destaque,
  desabilitado,
}

/// Tamanho do [DbluesChip].
enum DbluesChipSize {
  pequeno,
  medio,
}

/// Disposição do conteúdo do [DbluesChip].
enum DbluesChipLayout {
  linha,
  coluna,
}

/// Chip/tag reutilizável com estilos semânticos.
class DbluesChip extends StatelessWidget {
  const DbluesChip({
    super.key,
    required this.rotulo,
    this.icone,
    this.estilo = DbluesChipStyle.padrao,
    this.tamanho = DbluesChipSize.medio,
    this.icone_tamanho,
    this.subtitulo,
    this.layout = DbluesChipLayout.linha,
    this.mostrar_borda = true,
    this.cor_texto,
    this.cor_fundo,
    this.cor_borda,
    this.largura_fixa,
    this.altura_fixa,
    this.on_tap,
  });

  final String rotulo;
  final IconData? icone;
  final DbluesChipStyle estilo;
  final DbluesChipSize tamanho;
  final double? icone_tamanho;
  final String? subtitulo;
  final DbluesChipLayout layout;
  final bool mostrar_borda;
  final Color? cor_texto;
  final Color? cor_fundo;
  final Color? cor_borda;
  final double? largura_fixa;
  final double? altura_fixa;
  final VoidCallback? on_tap;

  bool get _apenas_icone => rotulo.isEmpty && icone != null;

  (Color texto, Color fundo, Color borda) get _cores_estilo =>
      switch (estilo) {
        DbluesChipStyle.padrao => (
            AppColors.textSecondary,
            AppColors.layer02,
            AppColors.borderSubtle,
          ),
        DbluesChipStyle.sucesso => (
            AppColors.success,
            AppColors.successBg,
            AppColors.successBorder,
          ),
        DbluesChipStyle.perigo => (
            AppColors.danger,
            AppColors.dangerBg,
            AppColors.dangerBorderSoft,
          ),
        DbluesChipStyle.alerta => (
            AppColors.suspensaText,
            AppColors.warningBg,
            AppColors.warningBg,
          ),
        DbluesChipStyle.informacao => (
            AppColors.brand60,
            AppColors.brand10,
            AppColors.brand40,
          ),
        DbluesChipStyle.presencial => (
            AppColors.presencialIcon,
            AppColors.presencialBg,
            AppColors.presencialBorder,
          ),
        DbluesChipStyle.neutro => (
            AppColors.textSecondary,
            AppColors.layer02,
            AppColors.layer02,
          ),
        DbluesChipStyle.destaque => (
            AppColors.textOnColor,
            AppColors.brand60,
            AppColors.brand60,
          ),
        DbluesChipStyle.desabilitado => (
            AppColors.textPlaceholder,
            AppColors.layer02,
            AppColors.layer02,
          ),
      };

  EdgeInsets get _padding => switch (layout) {
        DbluesChipLayout.coluna => const EdgeInsets.symmetric(
            horizontal: AppSpacing.s02,
            vertical: AppSpacing.s03,
          ),
        DbluesChipLayout.linha => const EdgeInsets.symmetric(
            horizontal: AppSpacing.s03,
            vertical: AppSpacing.s01,
          ),
      };

  double get _icone_size => icone_tamanho ?? (tamanho == DbluesChipSize.pequeno ? 14 : 16);

  TextStyle? get _estilo_rotulo => switch (layout) {
        DbluesChipLayout.coluna => Get.textTheme.labelLarge?.copyWith(
            color: cor_texto ?? _cores_estilo.$1,
          ),
        DbluesChipLayout.linha => Get.textTheme.labelSmall?.copyWith(
            color: cor_texto ?? _cores_estilo.$1,
            fontWeight: FontWeight.w600,
          ),
      };

  TextStyle? get _estilo_subtitulo => Get.textTheme.labelSmall?.copyWith(
        color: cor_texto ?? _cores_estilo.$1,
      );

  Widget _buildConteudo() {
    if (_apenas_icone) {
      return Icon(
        icone,
        size: _icone_size,
        color: cor_texto ?? _cores_estilo.$1,
      );
    }

    if (layout == DbluesChipLayout.coluna) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(rotulo, style: _estilo_rotulo),
          if (subtitulo != null) ...[
            const SizedBox(height: AppSpacing.s01),
            Text(subtitulo!, style: _estilo_subtitulo),
          ],
        ],
      );
    }

    final children = <Widget>[];

    if (icone != null) {
      children.add(
        Icon(
          icone,
          size: _icone_size,
          color: cor_texto ?? _cores_estilo.$1,
        ),
      );
      children.add(const SizedBox(width: AppSpacing.s02));
    }

    children.add(Text(rotulo, style: _estilo_rotulo));

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cores = _cores_estilo;
    final fundo = cor_fundo ?? cores.$2;
    final borda = cor_borda ?? cores.$3;

    final chip = Container(
      width: largura_fixa,
      height: altura_fixa,
      alignment: _apenas_icone ? Alignment.center : null,
      padding: _apenas_icone ? null : _padding,
      decoration: BoxDecoration(
        color: fundo,
        border: mostrar_borda ? Border.all(color: borda) : null,
      ),
      child: _buildConteudo(),
    );

    if (on_tap == null) return chip;

    return GestureDetector(
      onTap: on_tap,
      child: chip,
    );
  }
}
