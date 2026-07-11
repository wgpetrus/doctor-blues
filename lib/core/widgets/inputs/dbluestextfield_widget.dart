import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';

/// Rótulo uppercase padronizado para campos e grupos de formulário.
class DbluesCampoRotulo extends StatelessWidget {
  const DbluesCampoRotulo({
    super.key,
    required this.rotulo,
    this.obrigatorio = false,
  });

  final String rotulo;
  final bool obrigatorio;

  @override
  Widget build(BuildContext context) {
    return Text(
      obrigatorio ? '${rotulo.toUpperCase()} *' : rotulo.toUpperCase(),
      style: Get.textTheme.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.66,
        color: AppColors.textSecondary,
      ),
    );
  }
}

/// Estilo visual do campo de texto.
enum DbluesTextFieldStyle { padrao, busca }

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
    this.obrigatorio = false,
    this.onChanged,
    this.altura_fixa,
    this.agrupado = false,
    this.tipo_teclado = TextInputType.text,
    this.estilo = DbluesTextFieldStyle.padrao,
    this.autofocus = false,
    this.onClear,
  });

  final TextEditingController controlador;
  
  final String? rotulo;
  final String? sugestao;
  
  final int? linhas_maximas;
  final int? comprimento_maximo;
  final IconData? icone_inicio;
  final IconData? icone_fim;
  final bool obrigatorio;
  final Function(String)? onChanged;
  final double? altura_fixa;
  final bool agrupado;
  final TextInputType tipo_teclado;
  final DbluesTextFieldStyle estilo;
  final bool autofocus;
  final VoidCallback? onClear;

  factory DbluesTextField.linhaUnica({
    Key? key,
    required TextEditingController controlador,
    String? rotulo,
    String? sugestao,
    IconData? icone_inicio,
    IconData? icone_fim,
    bool obrigatorio = false,
    Function(String)? onChanged,
    double? altura_fixa = 48,
    bool agrupado = false,
    TextInputType tipo_teclado = TextInputType.text,
  }) {
    return DbluesTextField(
      key: key,
      controlador: controlador,
      rotulo: rotulo,
      sugestao: sugestao,
      linhas_maximas: 1,
      icone_inicio: icone_inicio,
      icone_fim: icone_fim,
      obrigatorio: obrigatorio,
      onChanged: onChanged,
      altura_fixa: altura_fixa,
      agrupado: agrupado,
      tipo_teclado: tipo_teclado,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    if (estilo == DbluesTextFieldStyle.busca) {
      return _buildBuscaField();
    }

    if (agrupado && rotulo == null) {
      return _buildTextField();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (rotulo != null) ...[
          _buildLabel(),
          const SizedBox(height: AppSpacing.s03),
        ],
        _buildTextField(),
      ],
    );
  }

  Widget _buildLabel() {
    return DbluesCampoRotulo(
      rotulo: rotulo!,
      obrigatorio: obrigatorio,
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
                Icon(
                  icone_inicio,
                  size: 20,
                  color: AppColors.textSecondary,
                ),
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

  Widget _buildTextField() {
    final agrupadoLinhaUnica = agrupado && linhas_maximas == 1;

    return TextField(
      controller: controlador,
      keyboardType: tipo_teclado,
      maxLines: agrupadoLinhaUnica ? null : linhas_maximas,
      minLines: null,
      expands: agrupadoLinhaUnica,
      textAlignVertical: TextAlignVertical.center,
      maxLength: comprimento_maximo,
      onChanged: onChanged,
      style: Get.textTheme.bodyMedium?.copyWith(fontSize: 15),
      decoration: _buildInputDecoration(),
    );
  }

  InputDecoration _buildInputDecoration() {
    return InputDecoration(
      hintText: sugestao,
      hintStyle: Get.textTheme.bodyMedium?.copyWith(
        color: AppColors.textPlaceholder,
      ),
      prefixIcon: icone_inicio != null
          ? Icon(icone_inicio, color: AppColors.iconSecondary)
          : null,
      suffixIcon: icone_fim != null
          ? Icon(icone_fim, color: AppColors.iconSecondary)
          : null,
      counterStyle: comprimento_maximo != null
          ? Get.textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
            )
          : null,
      filled: true,
      fillColor: AppColors.layer01,
      contentPadding: _getContentPadding(),
      border: _getBorder(),
      enabledBorder: _getBorder(),
      focusedBorder: agrupado ? InputBorder.none : _getFocusedBorder(),
    );
  }

  EdgeInsets _getContentPadding() {
    // Para campos multiline, usar padding all
    if (linhas_maximas != null && linhas_maximas! > 1) {
      return const EdgeInsets.all(AppSpacing.s04);
    }
    // Para single line, usar padding horizontal
    return const EdgeInsets.symmetric(horizontal: AppSpacing.s04);
  }

  InputBorder _getBorder() {
    if (agrupado) {
      return InputBorder.none;
    }
    return const OutlineInputBorder(
      borderRadius: AppRadius.none,
      borderSide: BorderSide(color: AppColors.borderStrong),
    );
  }

  InputBorder _getFocusedBorder() {
    return const OutlineInputBorder(
      borderRadius: AppRadius.none,
      borderSide: BorderSide(color: AppColors.focus, width: 2),
    );
  }
}