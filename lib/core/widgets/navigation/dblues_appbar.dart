import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';
import '../branding/dblues_mark.dart';

/// Estilo visual do [DbluesAppBar].
enum DbluesAppBarStyle { claro, escuro }

/// Layout do [DbluesAppBar].
enum DbluesAppBarLayout { compacto, expandido }

/// Estilo tipográfico do título no layout expandido.
enum DbluesAppBarTituloEstilo { barra, secao, perfil }

/// AppBar unificada com suporte a voltar, rótulo à esquerda e ações à direita.
class DbluesAppBar extends StatelessWidget {
  static const double _altura_barra_compacta = AppSpacing.s09 + AppSpacing.s02;

  const DbluesAppBar({
    super.key,
    required this.titulo,
    this.subtitulo,
    this.widget_subtitulo,
    this.rotulo_esquerda,
    this.on_rotulo_tap,
    this.acoes_direita,
    this.mostrar_voltar = false,
    this.on_voltar,
    this.estilo = DbluesAppBarStyle.claro,
    this.layout = DbluesAppBarLayout.compacto,
    this.estilo_titulo,
    this.mostrar_titulo = true,
    this.mostrar_borda = true,
    this.altura_fixa = true,
    this.conteudo_inferior,
    this.padding,
    this.mostrar_marca = false,
    this.marca_size = 24,
  });

  final String titulo;
  final String? subtitulo;
  final Widget? widget_subtitulo;
  final String? rotulo_esquerda;
  final VoidCallback? on_rotulo_tap;
  final List<Widget>? acoes_direita;
  final bool mostrar_voltar;
  final VoidCallback? on_voltar;
  final DbluesAppBarStyle estilo;
  final DbluesAppBarLayout layout;
  final DbluesAppBarTituloEstilo? estilo_titulo;
  final bool mostrar_titulo;
  final bool mostrar_borda;
  final bool altura_fixa;
  final Widget? conteudo_inferior;
  final EdgeInsetsGeometry? padding;

  /// Exibe [DbluesMark] + [titulo] centralizados (fluxo de autenticação).
  final bool mostrar_marca;
  final double marca_size;

  factory DbluesAppBar.padrao({
    Key? key,
    required String titulo,
    String? rotulo_esquerda,
    VoidCallback? on_rotulo_tap,
    VoidCallback? on_voltar,
    List<Widget>? acoes_direita,
    bool mostrar_voltar = true,
  }) {
    return DbluesAppBar(
      key: key,
      titulo: titulo,
      rotulo_esquerda: rotulo_esquerda,
      on_rotulo_tap: on_rotulo_tap,
      on_voltar: on_voltar,
      acoes_direita: acoes_direita,
      mostrar_voltar: mostrar_voltar,
      estilo: DbluesAppBarStyle.claro,
      layout: DbluesAppBarLayout.compacto,
    );
  }

  factory DbluesAppBar.busca({
    Key? key,
    required String titulo,
    String? rotulo_esquerda,
    VoidCallback? on_rotulo_tap,
    List<Widget>? acoes_direita,
    Widget? conteudo_inferior,
    bool mostrar_voltar = false,
    VoidCallback? on_voltar,
  }) {
    return DbluesAppBar(
      key: key,
      titulo: titulo,
      rotulo_esquerda: rotulo_esquerda,
      on_rotulo_tap: on_rotulo_tap,
      acoes_direita: acoes_direita,
      conteudo_inferior: conteudo_inferior,
      mostrar_voltar: mostrar_voltar,
      on_voltar: on_voltar,
      estilo: DbluesAppBarStyle.escuro,
      layout: DbluesAppBarLayout.compacto,
      mostrar_borda: false,
      altura_fixa: false,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s04,
        vertical: AppSpacing.s05,
      ),
    );
  }

  factory DbluesAppBar.minimo({
    Key? key,
    required String titulo,
    String? subtitulo,
    Widget? widget_subtitulo,
    List<Widget>? acoes_direita,
    DbluesAppBarTituloEstilo estilo_titulo = DbluesAppBarTituloEstilo.perfil,
  }) {
    return DbluesAppBar(
      key: key,
      titulo: titulo,
      subtitulo: subtitulo,
      widget_subtitulo: widget_subtitulo,
      acoes_direita: acoes_direita,
      estilo: DbluesAppBarStyle.claro,
      layout: DbluesAppBarLayout.expandido,
      estilo_titulo: estilo_titulo,
    );
  }

  /// AppBar de autenticação: logo + nome centralizados, voltar opcional.
  factory DbluesAppBar.marca({
    Key? key,
    String titulo = 'DoctorBlues',
    bool mostrar_voltar = false,
    VoidCallback? on_voltar,
    double marca_size = 24,
  }) {
    return DbluesAppBar(
      key: key,
      titulo: titulo,
      mostrar_voltar: mostrar_voltar,
      on_voltar: on_voltar,
      mostrar_marca: true,
      marca_size: marca_size,
      estilo: DbluesAppBarStyle.claro,
      layout: DbluesAppBarLayout.compacto,
    );
  }

  Color get _cor_fundo => switch (estilo) {
    DbluesAppBarStyle.claro => AppColors.layer01,
    DbluesAppBarStyle.escuro => AppColors.heroBg,
  };

  Color get _cor_titulo => switch (estilo) {
    DbluesAppBarStyle.claro => AppColors.textPrimary,
    DbluesAppBarStyle.escuro => AppColors.textOnColor,
  };

  Color get _cor_icone_voltar => switch (estilo) {
    DbluesAppBarStyle.claro => AppColors.iconPrimary,
    DbluesAppBarStyle.escuro => AppColors.textOnColor,
  };

  EdgeInsetsGeometry get _padding_efetivo {
    if (padding != null) return padding!;

    return switch (layout) {
      DbluesAppBarLayout.compacto => const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s03,
      ),
      DbluesAppBarLayout.expandido => const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s04,
      ),
    };
  }

  DbluesAppBarTituloEstilo get _estilo_titulo_efetivo {
    if (estilo_titulo != null) return estilo_titulo!;

    return switch (layout) {
      DbluesAppBarLayout.compacto => DbluesAppBarTituloEstilo.barra,
      DbluesAppBarLayout.expandido => DbluesAppBarTituloEstilo.secao,
    };
  }

  @override
  Widget build(BuildContext context) {
    final conteudo = switch (layout) {
      DbluesAppBarLayout.compacto => _buildLayoutCompacto(),
      DbluesAppBarLayout.expandido => _buildLayoutExpandido(),
    };

    return Container(
      width: double.infinity,
      constraints: layout == DbluesAppBarLayout.compacto
          ? BoxConstraints(
              minHeight: altura_fixa ? _altura_barra_compacta : AppSpacing.s08,
            )
          : null,
      height: altura_fixa && layout == DbluesAppBarLayout.compacto
          ? _altura_barra_compacta
          : null,
      padding: _padding_efetivo,
      decoration: BoxDecoration(
        color: _cor_fundo,
        border: mostrar_borda
            ? Border(
                bottom: BorderSide(
                  color: estilo == DbluesAppBarStyle.claro
                      ? AppColors.borderSubtle
                      : AppColors.heroBorder,
                ),
              )
            : null,
      ),
      child: conteudo,
    );
  }

  Widget _buildLayoutCompacto() {
    if (!mostrar_titulo) {
      if (conteudo_inferior != null) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildLinhaAcoes(),
            const SizedBox(height: AppSpacing.s04),
            conteudo_inferior!,
          ],
        );
      }

      return _buildLinhaAcoes();
    }

    if (conteudo_inferior != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildLinhaAcoes(),
          const SizedBox(height: AppSpacing.s04),
          conteudo_inferior!,
        ],
      );
    }

    return _buildBarraCompacta();
  }

  Widget _buildBarraCompacta() {
    final acoes = acoes_direita;
    final lado_spacer =
        !mostrar_voltar &&
        rotulo_esquerda == null &&
        (acoes == null || acoes.isEmpty);

    return Stack(
      alignment: Alignment.center,
      children: [
        IgnorePointer(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s08),
            child: mostrar_marca
                ? _buildMarcaTitulo()
                : Text(
                    titulo,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Get.textTheme.titleLarge?.copyWith(
                      color: _cor_titulo,
                    ),
                  ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            lado_spacer
                ? const SizedBox(width: 48)
                : _buildLadoEsquerdo(largura_minima: mostrar_marca ? 48 : null),
            lado_spacer
                ? const SizedBox(width: 48)
                : _buildLadoDireito(
                    acoes: acoes,
                    largura_minima: mostrar_marca ? 48 : null,
                  ),
          ],
        ),
      ],
    );
  }

  Widget _buildMarcaTitulo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DbluesMark(size: marca_size),
        const SizedBox(width: AppSpacing.s03),
        Text(
          titulo,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Get.textTheme.titleMedium?.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.16,
            color: _cor_titulo,
          ),
        ),
      ],
    );
  }

  Widget _buildLinhaAcoes() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLadoEsquerdo(),
        _buildLadoDireito(acoes: acoes_direita),
      ],
    );
  }

  Widget _buildLayoutExpandido() {
    final acoes = acoes_direita;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (mostrar_titulo) ...[
                Text(titulo, style: _estiloTitulo()),
                if (subtitulo != null || widget_subtitulo != null) ...[
                  const SizedBox(height: AppSpacing.s01),
                  if (widget_subtitulo != null)
                    widget_subtitulo!
                  else
                    Text(
                      subtitulo!,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ],
            ],
          ),
        ),
        if (acoes != null && acoes.isNotEmpty) ...acoes,
      ],
    );
  }

  TextStyle? _estiloTitulo() {
    return switch (_estilo_titulo_efetivo) {
      DbluesAppBarTituloEstilo.barra => Get.textTheme.titleLarge?.copyWith(
        color: _cor_titulo,
      ),
      DbluesAppBarTituloEstilo.secao => Get.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.16,
        color: _cor_titulo,
      ),
      DbluesAppBarTituloEstilo.perfil => Get.textTheme.displaySmall?.copyWith(
        fontSize: 22,
        letterSpacing: -0.1,
        color: _cor_titulo,
      ),
    };
  }

  Widget _buildLadoEsquerdo({double? largura_minima}) {
    if (rotulo_esquerda != null) {
      return GestureDetector(
        onTap: on_rotulo_tap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.s02),
          child: Text(
            rotulo_esquerda!,
            style: Get.textTheme.titleMedium?.copyWith(
              color: AppColors.brand60,
            ),
          ),
        ),
      );
    }

    if (mostrar_voltar) {
      return GestureDetector(
        onTap: on_voltar,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s02),
          child: Icon(
            CarbonIcons.arrow_left,
            size: 20,
            color: _cor_icone_voltar,
          ),
        ),
      );
    }

    if (largura_minima != null) {
      return SizedBox(width: largura_minima);
    }

    return const SizedBox.shrink();
  }

  Widget _buildLadoDireito({double? largura_minima, List<Widget>? acoes}) {
    if (acoes != null && acoes.isNotEmpty) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < acoes.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.s04),
            acoes[i],
          ],
        ],
      );
    }

    if (largura_minima != null) {
      return SizedBox(width: largura_minima);
    }

    return const SizedBox.shrink();
  }
}
