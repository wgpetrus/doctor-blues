import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';

/// Rótulo padronizado para campos e grupos de formulário.
class DbluesCampoRotulo extends StatelessWidget {
  const DbluesCampoRotulo({
    super.key,
    required this.rotulo,
    this.obrigatorio = false,
    this.uppercase = false,
  });

  final String rotulo;
  final bool obrigatorio;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    final texto = uppercase ? rotulo.toUpperCase() : rotulo;
    return Text(
      obrigatorio ? '$texto *' : texto,
      style: Get.textTheme.labelSmall?.copyWith(
        fontSize: uppercase ? 11 : 12,
        fontWeight: uppercase ? FontWeight.w700 : FontWeight.w400,
        letterSpacing: uppercase ? 0.66 : 0,
        height: 1.33,
        color: AppColors.textSecondary,
      ),
    );
  }
}

/// Estilo visual do campo de texto.
enum DbluesTextFieldStyle { padrao, busca, contorno }

/// Campo de texto no estilo Carbon (fundo `layer02`, borda inferior).
class DbluesTextField extends StatelessWidget {
  const DbluesTextField({
    super.key,
    required this.controlador,
    this.rotulo,
    this.sugestao,
    this.linhas_maximas,
    this.comprimento_maximo,
    this.icone_inicio,
    this.icone_fim,
    this.suffix_widget,
    this.obrigatorio = false,
    this.onChanged,
    this.onSubmitted,
    this.onTapOutside,
    this.altura_fixa,
    this.agrupado = false,
    this.tipo_teclado = TextInputType.text,
    this.estilo = DbluesTextFieldStyle.padrao,
    this.autofocus = false,
    this.onClear,
    this.mensagem_erro,
    this.esta_invalido = false,
    this.obscure_text = false,
    this.enabled = true,
    this.focus_node,
    this.text_input_action,
    this.input_formatters,
    this.autocorrect = true,
    this.enable_suggestions = true,
    this.rotulo_uppercase = false,
    this.cor_fundo,
  });

  final TextEditingController controlador;

  final String? rotulo;
  final String? sugestao;

  final int? linhas_maximas;
  final int? comprimento_maximo;
  final IconData? icone_inicio;
  final IconData? icone_fim;

  /// Widget à direita do campo (ex.: toggle de senha). Tem prioridade sobre [icone_fim].
  final Widget? suffix_widget;
  final bool obrigatorio;
  final Function(String)? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TapRegionCallback? onTapOutside;
  final double? altura_fixa;
  final bool agrupado;
  final TextInputType tipo_teclado;
  final DbluesTextFieldStyle estilo;
  final bool autofocus;
  final VoidCallback? onClear;

  /// Mensagem de erro exibida abaixo do campo.
  final String? mensagem_erro;

  /// Força estado inválido (borda vermelha). Se omitido, deriva de [mensagem_erro].
  final bool esta_invalido;
  final bool obscure_text;
  final bool enabled;
  final FocusNode? focus_node;
  final TextInputAction? text_input_action;
  final List<TextInputFormatter>? input_formatters;
  final bool autocorrect;
  final bool enable_suggestions;
  final bool rotulo_uppercase;

  /// Cor de fundo do campo. Padrão: [AppColors.layer02] (carbon) ou [AppColors.layer01] (contorno).
  final Color? cor_fundo;

  Color get _cor_fundo_efetiva {
    if (cor_fundo != null) return cor_fundo!;
    return switch (estilo) {
      DbluesTextFieldStyle.contorno => AppColors.layer01,
      _ => AppColors.layer02,
    };
  }

  double get _espaco_rotulo =>
      estilo == DbluesTextFieldStyle.contorno ? AppSpacing.s03 : AppSpacing.s02;

  bool get _mostrar_erro =>
      esta_invalido || (mensagem_erro != null && mensagem_erro!.isNotEmpty);

  factory DbluesTextField.linhaUnica({
    Key? key,
    required TextEditingController controlador,
    String? rotulo,
    String? sugestao,
    IconData? icone_inicio,
    IconData? icone_fim,
    Widget? suffix_widget,
    bool obrigatorio = false,
    Function(String)? onChanged,
    ValueChanged<String>? onSubmitted,
    double? altura_fixa = 48,
    bool agrupado = false,
    TextInputType tipo_teclado = TextInputType.text,
    String? mensagem_erro,
    bool esta_invalido = false,
    bool obscure_text = false,
    bool enabled = true,
    FocusNode? focus_node,
    TextInputAction? text_input_action,
    List<TextInputFormatter>? input_formatters,
    bool rotulo_uppercase = false,
    bool autofocus = false,
    bool autocorrect = true,
    bool enable_suggestions = true,
    Color? cor_fundo,
    DbluesTextFieldStyle estilo = DbluesTextFieldStyle.padrao,
  }) {
    return DbluesTextField(
      key: key,
      controlador: controlador,
      rotulo: rotulo,
      sugestao: sugestao,
      linhas_maximas: 1,
      icone_inicio: icone_inicio,
      icone_fim: icone_fim,
      suffix_widget: suffix_widget,
      obrigatorio: obrigatorio,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      altura_fixa: altura_fixa,
      agrupado: agrupado,
      tipo_teclado: tipo_teclado,
      mensagem_erro: mensagem_erro,
      esta_invalido: esta_invalido,
      obscure_text: obscure_text,
      enabled: enabled,
      focus_node: focus_node,
      text_input_action: text_input_action,
      input_formatters: input_formatters,
      rotulo_uppercase: rotulo_uppercase,
      autofocus: autofocus,
      autocorrect: autocorrect,
      enable_suggestions: enable_suggestions,
      cor_fundo: cor_fundo,
      estilo: estilo,
    );
  }

  /// Factory constructor para campo de busca (topo de telas de pesquisa)
  factory DbluesTextField.busca({
    Key? key,
    required TextEditingController controlador,
    String? sugestao,
    IconData? icone_inicio,
    Function(String)? onChanged,
    VoidCallback? onClear,
    bool autofocus = false,
    double altura = 56,
  }) {
    return DbluesTextField(
      key: key,
      controlador: controlador,
      sugestao: sugestao,
      linhas_maximas: 1,
      icone_inicio: icone_inicio ?? CarbonIcons.search,
      onChanged: onChanged,
      onClear: onClear,
      altura_fixa: altura,
      autofocus: autofocus,
      estilo: DbluesTextFieldStyle.busca,
    );
  }

  /// Factory constructor para área de texto (multiline)
  factory DbluesTextField.texto({
    Key? key,
    required TextEditingController controlador,
    String? rotulo,
    String? sugestao,
    int linhas_maximas = 3,
    int? comprimento_maximo,
    bool obrigatorio = false,
    Function(String)? onChanged,
    String? mensagem_erro,
    bool esta_invalido = false,
    bool rotulo_uppercase = false,
  }) {
    return DbluesTextField(
      key: key,
      controlador: controlador,
      rotulo: rotulo,
      sugestao: sugestao,
      linhas_maximas: linhas_maximas,
      comprimento_maximo: comprimento_maximo,
      obrigatorio: obrigatorio,
      onChanged: onChanged,
      mensagem_erro: mensagem_erro,
      esta_invalido: esta_invalido,
      rotulo_uppercase: rotulo_uppercase,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (estilo == DbluesTextFieldStyle.busca) {
      return _buildBuscaField();
    }

    if (estilo == DbluesTextFieldStyle.contorno) {
      return _buildContornoWrapper();
    }

    if (agrupado && rotulo == null) {
      return _buildPadraoField();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (rotulo != null) ...[
          _buildLabel(),
          SizedBox(height: _espaco_rotulo),
        ],
        _buildPadraoField(),
        if (_mostrar_erro && mensagem_erro != null) ...[
          const SizedBox(height: AppSpacing.s02),
          _buildErro(),
        ],
      ],
    );
  }

  Widget _buildErro() {
    return Text(
      mensagem_erro!,
      style: Get.textTheme.labelSmall?.copyWith(
        fontSize: 12,
        height: 1.33,
        color: AppColors.danger,
      ),
    );
  }

  Widget _buildContornoWrapper() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (rotulo != null) ...[
          _buildLabel(),
          SizedBox(height: _espaco_rotulo),
        ],
        _buildContornoField(),
        if (_mostrar_erro && mensagem_erro != null) ...[
          const SizedBox(height: AppSpacing.s02),
          _buildErro(),
        ],
      ],
    );
  }

  Widget _buildLabel() {
    return DbluesCampoRotulo(
      rotulo: rotulo!,
      obrigatorio: obrigatorio,
      uppercase: rotulo_uppercase,
    );
  }

  Widget _buildBuscaField() {
    return Container(
      height: altura_fixa ?? 56,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderStrong)),
      ),
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: controlador,
        builder: (context, value, _) {
          return Row(
            children: [
              if (icone_inicio != null)
                Icon(icone_inicio, size: 20, color: AppColors.textSecondary),
              if (icone_inicio != null) const SizedBox(width: AppSpacing.s03),
              Expanded(
                child: TextField(
                  controller: controlador,
                  autofocus: autofocus,
                  keyboardType: tipo_teclado,
                  maxLines: 1,
                  textAlignVertical: TextAlignVertical.center,
                  onChanged: onChanged,
                  style: Get.textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: sugestao,
                    hintStyle: Get.textTheme.bodyLarge?.copyWith(
                      color: AppColors.textPlaceholder,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    isDense: true,
                  ),
                ),
              ),
              if (value.text.isNotEmpty) ...[
                const SizedBox(width: AppSpacing.s03),
                GestureDetector(
                  onTap: _limparBusca,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: AppColors.borderSubtle,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      CarbonIcons.close,
                      size: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  void _limparBusca() {
    controlador.clear();
    onChanged?.call('');
    onClear?.call();
  }

  Widget _buildPadraoField() {
    final is_multiline = linhas_maximas != null && linhas_maximas! > 1;
    final field_height = is_multiline ? null : (altura_fixa ?? 48.0);
    final is_linha_unica_fixa = !is_multiline && field_height != null;
    final can_expand = is_linha_unica_fixa && !obscure_text;
    final border_color = _mostrar_erro
        ? AppColors.danger
        : AppColors.borderStrong;

    final field = TextField(
      key: ObjectKey(controlador),
      controller: controlador,
      focusNode: focus_node,
      enabled: enabled,
      autofocus: autofocus,
      keyboardType: tipo_teclado,
      textInputAction: text_input_action,
      inputFormatters: input_formatters,
      obscureText: obscure_text,
      autocorrect: autocorrect,
      enableSuggestions: enable_suggestions,
      maxLines: can_expand ? null : (is_multiline ? linhas_maximas : 1),
      expands: can_expand,
      maxLength: comprimento_maximo,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTapOutside:
          onTapOutside ??
          (_) => FocusManager.instance.primaryFocus?.unfocus(),
      style: Get.textTheme.bodyMedium?.copyWith(
        fontSize: 14,
        color: AppColors.textPrimary,
      ),
      cursorColor: AppColors.focus,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: sugestao,
        hintStyle: Get.textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: AppColors.textPlaceholder,
        ),
        filled: true,
        fillColor: _cor_fundo_efetiva,
        isDense: can_expand,
        counterText: comprimento_maximo == null ? '' : null,
        counterStyle: comprimento_maximo != null
            ? Get.textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondary,
              )
            : null,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.s05,
          vertical: is_multiline ? AppSpacing.s04 : 0,
        ),
        prefixIcon: icone_inicio != null
            ? Icon(icone_inicio, color: AppColors.iconSecondary, size: 20)
            : null,
        suffixIcon: _buildSuffix(),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
      ),
    );

    Widget buildContainer({required bool is_focused}) {
      return AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.easing,
        height: field_height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _cor_fundo_efetiva,
          border: Border(bottom: BorderSide(color: border_color)),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            field,
            if (is_focused)
              IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.focus, width: 2),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    if (focus_node != null) {
      return ListenableBuilder(
        listenable: focus_node!,
        builder: (context, _) =>
            buildContainer(is_focused: focus_node!.hasFocus),
      );
    }

    return buildContainer(is_focused: false);
  }

  Widget _buildContornoField() {
    final field_height = altura_fixa ?? 48.0;
    final can_expand = !obscure_text;
    final border_color = _mostrar_erro
        ? AppColors.danger
        : AppColors.borderStrong;
    final font_size = 15.0;

    final field = TextField(
      key: ObjectKey(controlador),
      controller: controlador,
      focusNode: focus_node,
      enabled: enabled,
      autofocus: autofocus,
      keyboardType: tipo_teclado,
      textInputAction: text_input_action,
      inputFormatters: input_formatters,
      obscureText: obscure_text,
      autocorrect: autocorrect,
      enableSuggestions: enable_suggestions,
      maxLines: can_expand ? null : 1,
      expands: can_expand,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTapOutside:
          onTapOutside ??
          (_) => FocusManager.instance.primaryFocus?.unfocus(),
      style: Get.textTheme.bodyMedium?.copyWith(
        fontSize: font_size,
        color: AppColors.textPrimary,
      ),
      cursorColor: AppColors.focus,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: sugestao,
        hintStyle: Get.textTheme.bodyMedium?.copyWith(
          fontSize: font_size,
          color: AppColors.textPlaceholder,
        ),
        filled: true,
        fillColor: _cor_fundo_efetiva,
        isDense: can_expand,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s04,
        ),
        prefixIcon: icone_inicio != null
            ? Icon(icone_inicio, color: AppColors.iconSecondary, size: 20)
            : null,
        suffixIcon: _buildSuffix(),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
      ),
    );

    Widget buildContainer({required bool is_focused}) {
      return AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.easing,
        height: field_height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: _cor_fundo_efetiva,
          border: Border.all(color: border_color),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            field,
            if (is_focused)
              IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.focus, width: 2),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    if (focus_node != null) {
      return ListenableBuilder(
        listenable: focus_node!,
        builder: (context, _) =>
            buildContainer(is_focused: focus_node!.hasFocus),
      );
    }

    return buildContainer(is_focused: false);
  }

  Widget? _buildSuffix() {
    if (suffix_widget != null) return suffix_widget;
    if (icone_fim != null) {
      return Icon(icone_fim, color: AppColors.iconSecondary, size: 20);
    }
    return null;
  }
}
