import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme.dart';
import '../../helpers/iniciais_helper.dart';

/// Tamanhos predefinidos do [DbluesAvatar].
enum DbluesAvatarSize {
  pequeno,
  medio,
  grande,
  extra_grande,
}

/// Formato do [DbluesAvatar].
enum DbluesAvatarShape {
  circular,
  arredondado,
}

/// Intensidade da sombra do [DbluesAvatar].
enum DbluesAvatarSombra {
  nenhuma,
  suave,
  destaque,
}

/// Avatar com foto de rede ou fallback para iniciais do nome.
class DbluesAvatar extends StatelessWidget {
  const DbluesAvatar({
    super.key,
    required this.nome,
    this.foto_url,
    this.tamanho = DbluesAvatarSize.medio,
    this.formato = DbluesAvatarShape.arredondado,
    this.cor_fundo,
    this.cor_texto,
    this.altura,
    this.alinhamento_imagem = Alignment.center,
    this.mostrar_borda = false,
    this.estilo_sombra = DbluesAvatarSombra.nenhuma,
    this.raio,
    this.estilo_iniciais,
  });

  final String nome;
  final String? foto_url;
  final DbluesAvatarSize tamanho;
  final DbluesAvatarShape formato;
  final Color? cor_fundo;
  final Color? cor_texto;
  final double? altura;
  final Alignment alinhamento_imagem;
  final bool mostrar_borda;
  final DbluesAvatarSombra estilo_sombra;
  final BorderRadius? raio;
  final TextStyle? estilo_iniciais;

  double get _largura => switch (tamanho) {
        DbluesAvatarSize.pequeno => 36,
        DbluesAvatarSize.medio => 56,
        DbluesAvatarSize.grande => AppSizes.avatarMd,
        DbluesAvatarSize.extra_grande => 96,
      };

  double get _altura => altura ?? _largura;

  BorderRadius get _raio =>
      raio ??
      switch (formato) {
        DbluesAvatarShape.circular => AppRadius.full,
        DbluesAvatarShape.arredondado => AppRadius.sm,
      };

  List<BoxShadow>? get _sombra => switch (estilo_sombra) {
        DbluesAvatarSombra.nenhuma => null,
        DbluesAvatarSombra.suave => [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        DbluesAvatarSombra.destaque => [
            BoxShadow(
              color: AppColors.textPrimary.withValues(alpha: 0.12),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
      };

  Color get _cor_fundo => cor_fundo ?? AppColors.brand10;

  Color get _cor_texto => cor_texto ?? AppColors.brand70;

  bool get _tem_foto => foto_url != null && foto_url!.isNotEmpty;

  TextStyle? get _estilo_iniciais => switch (tamanho) {
        DbluesAvatarSize.pequeno => Get.textTheme.labelMedium?.copyWith(
            color: _cor_texto,
          ),
        DbluesAvatarSize.medio => Get.textTheme.titleMedium?.copyWith(
            color: _cor_texto,
            fontWeight: FontWeight.w700,
          ),
        DbluesAvatarSize.grande => Get.textTheme.titleMedium?.copyWith(
            color: _cor_texto,
            fontWeight: FontWeight.w700,
          ),
        DbluesAvatarSize.extra_grande => Get.textTheme.titleLarge?.copyWith(
            color: _cor_texto,
            fontSize: 28,
          ),
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _largura,
      height: _altura,
      decoration: BoxDecoration(
        color: _cor_fundo,
        borderRadius: _raio,
        border: mostrar_borda
            ? Border.all(color: AppColors.borderSubtle, width: 1)
            : null,
        boxShadow: _sombra,
      ),
      clipBehavior: Clip.antiAlias,
      child: _tem_foto ? _buildFoto() : _buildIniciais(),
    );
  }

  Widget _buildFoto() {
    return ClipRRect(
      borderRadius: _raio,
      child: Image.network(
        foto_url!,
        fit: BoxFit.cover,
        alignment: alinhamento_imagem,
        errorBuilder: (_, _, _) => _buildIniciais(),
      ),
    );
  }

  Widget _buildIniciais() {
    return Center(
      child: Text(
        IniciaisHelper.extrair(nome),
        style: estilo_iniciais ?? _estilo_iniciais,
      ),
    );
  }
}
