import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';

/// Bottom sheet base com scrim, painel inferior e suporte a rolagem.
class DbluesBottomSheet extends StatelessWidget {
  const DbluesBottomSheet({
    super.key,
    required this.esta_aberto,
    required this.on_close,
    required this.child,
    this.titulo,
    this.acoes,
    this.rolavel = false,
    this.altura_maxima = 0.88,
  });

  /// Controla a renderização do sheet.
  final bool esta_aberto;

  /// Callback para fechar via scrim ou botão do cabeçalho.
  final VoidCallback on_close;

  /// Título opcional exibido no cabeçalho com botão de fechar.
  final String? titulo;

  /// Conteúdo principal do sheet.
  final Widget child;

  /// Rodapé opcional com botões de ação.
  final Widget? acoes;

  /// Envolve o conteúdo em [SingleChildScrollView] quando true.
  final bool rolavel;

  /// Proporção máxima da altura da tela (0 a 1).
  final double altura_maxima;

  @override
  Widget build(BuildContext context) {
    if (!esta_aberto) {
      return const SizedBox.shrink();
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: on_close,
            child: const ColoredBox(color: AppColors.scrim),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: AppColors.layer01,
            elevation: 16,
            shadowColor: AppColors.shadowDark,
            child: SafeArea(
              top: false,
              child: _buildPainel(context),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPainel(BuildContext context) {
    final conteudo = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (titulo != null) _buildCabecalho(),
        if (rolavel)
          Flexible(child: SingleChildScrollView(child: child))
        else
          child,
        ?acoes,
      ],
    );

    if (!rolavel) return conteudo;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * altura_maxima,
      ),
      child: conteudo,
    );
  }

  Widget _buildCabecalho() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              titulo!,
              style: Get.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 17,
                height: 1.3,
              ),
            ),
          ),
          GestureDetector(
            onTap: on_close,
            child: const Icon(
              CarbonIcons.close,
              size: 24,
              color: AppColors.iconSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
