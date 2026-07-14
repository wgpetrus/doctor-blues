import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../core/widgets/inputs/dblues_timeselector.dart';
import '../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../core/widgets/modals/dblues_bottomsheet.dart';
import '../meuguia_controller.dart';
import '../meuguia_helper.dart';
import '../meuguia_model.dart';

/// Bottom sheet para adicionar um novo item ao guia.
class DbluesAdicionarguia extends StatefulWidget {
  const DbluesAdicionarguia({super.key});

  @override
  State<DbluesAdicionarguia> createState() => _DbluesAdicionarguiaState();
}

class _DbluesAdicionarguiaState extends State<DbluesAdicionarguia> {
  final titulo_controller = TextEditingController();
  final descricao_controller = TextEditingController();

  var _sheet_aberta = false;
  var _horario = '08:00';
  var _form_versao = 0;
  var _tipo = MeuguiaTipo.atividade;
  var _dias = <int>[];
  var _titulo_valido = false;

  @override
  void initState() {
    super.initState();
    titulo_controller.addListener(_atualizarTituloValido);
  }

  @override
  void dispose() {
    titulo_controller.removeListener(_atualizarTituloValido);
    titulo_controller.dispose();
    descricao_controller.dispose();
    super.dispose();
  }

  void _atualizarTituloValido() {
    final valido = titulo_controller.text.trim().isNotEmpty;
    if (valido != _titulo_valido) {
      setState(() => _titulo_valido = valido);
    }
  }

  void _resetarFormulario() {
    titulo_controller.removeListener(_atualizarTituloValido);
    _tipo = MeuguiaTipo.atividade;
    _dias = [];
    titulo_controller.clear();
    descricao_controller.clear();
    _horario = '08:00';
    _titulo_valido = false;
    _form_versao++;
    titulo_controller.addListener(_atualizarTituloValido);
  }

  void _aoAbrirSheet() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _resetarFormulario();
      setState(() {});
    });
  }

  void _salvar() {
    if (!_titulo_valido) return;

    final controller = Get.find<MeuguiaController>();
    final descricao = descricao_controller.text.trim();
    final item = MeuguiaItemModel(
      id: 'u-${DateTime.now().millisecondsSinceEpoch}',
      horario: _horario,
      titulo: titulo_controller.text.trim(),
      subtitulo: descricao.isNotEmpty
          ? descricao
          : (_tipo == MeuguiaTipo.atividade
                ? 'Atividade física'
                : _tipo == MeuguiaTipo.medida
                ? 'Medição'
                : 'Hábito diário'),
      kind: tipo_to_kind[_tipo]!,
      dias: List<int>.from(_dias),
      origem: 'user',
    );

    controller.adicionarItem(item);
    controller.fecharSheet();
    SnackbarService.emDesenvolvimento();
  }

  void _alternarDia(int index) {
    setState(() {
      if (_dias.contains(index)) {
        _dias.remove(index);
      } else {
        _dias.add(index);
        _dias.sort();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MeuguiaController>();

    return Obx(() {
      final aberta = controller.sheet_aberto.value;
      if (aberta && !_sheet_aberta) {
        _aoAbrirSheet();
      }
      _sheet_aberta = aberta;

      return DbluesBottomSheet(
        esta_aberto: aberta,
        on_close: controller.fecharSheet,
        titulo: 'Adicionar ao guia',
        rolavel: true,
        acoes: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s05,
            0,
            AppSpacing.s05,
            AppSpacing.s06,
          ),
          child: _buildAcoes(),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s05,
            AppSpacing.s05,
            AppSpacing.s05,
            AppSpacing.s06,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCampoTipo(),
              _buildCampoTitulo(),
              _buildCampoHorario(),
              _buildCampoDescricao(),
              _buildCampoDias(),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildCampoTipo() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TIPO',
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.66,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.s03),
          Row(
            children: [
              Expanded(
                child: _buildBotaoTipo(
                  'Atividade',
                  CarbonIcons.run,
                  _tipo == MeuguiaTipo.atividade,
                  () => setState(() => _tipo = MeuguiaTipo.atividade),
                ),
              ),
              const SizedBox(width: AppSpacing.s03),
              Expanded(
                child: _buildBotaoTipo(
                  'Medida',
                  CarbonIcons.meter,
                  _tipo == MeuguiaTipo.medida,
                  () => setState(() => _tipo = MeuguiaTipo.medida),
                ),
              ),
              const SizedBox(width: AppSpacing.s03),
              Expanded(
                child: _buildBotaoTipo(
                  'Hábito',
                  CarbonIcons.star,
                  _tipo == MeuguiaTipo.habito,
                  () => setState(() => _tipo = MeuguiaTipo.habito),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBotaoTipo(
    String label,
    IconData icon,
    bool is_ativo,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s04,
          horizontal: AppSpacing.s02,
        ),
        decoration: BoxDecoration(
          color: is_ativo ? AppColors.brand60 : AppColors.layer01,
          border: Border.all(
            color: is_ativo ? AppColors.brand60 : AppColors.borderSubtle,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: is_ativo ? AppColors.textOnColor : AppColors.textSecondary,
            ),
            const SizedBox(height: AppSpacing.s02),
            Text(
              label,
              style: Get.textTheme.labelMedium?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: is_ativo
                    ? AppColors.textOnColor
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampoTitulo() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: DbluesTextField.linhaUnica(
        controlador: titulo_controller,
        rotulo: 'Título',
        sugestao: 'Ex: Caminhada, Glicemia…',
        altura_fixa: 46,
      ),
    );
  }

  Widget _buildCampoHorario() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HORÁRIO',
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.66,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.s03),
          DbluesTimeselector(
            key: ValueKey(_form_versao),
            value: _horario,
            onChanged: (valor) => setState(() => _horario = valor),
          ),
        ],
      ),
    );
  }

  Widget _buildCampoDescricao() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: DbluesTextField.linhaUnica(
        controlador: descricao_controller,
        rotulo: 'Descrição (opcional)',
        sugestao: 'Ex: 30 min · ritmo leve',
        altura_fixa: 46,
      ),
    );
  }

  Widget _buildCampoDias() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'DIAS',
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.66,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(_dias.clear),
                behavior: HitTestBehavior.opaque,
                child: Text(
                  'Todo dia',
                  style: Get.textTheme.labelSmall?.copyWith(
                    fontSize: 11,
                    color: AppColors.brand60,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s03),
          Row(
            children: List.generate(7, (index) {
              final ativo = _dias.contains(index);
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < 6 ? AppSpacing.s02 : 0,
                  ),
                  child: GestureDetector(
                    onTap: () => _alternarDia(index),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.s03,
                      ),
                      decoration: BoxDecoration(
                        color: ativo ? AppColors.brand60 : AppColors.layer02,
                        border: Border.all(
                          color: ativo
                              ? AppColors.brand60
                              : AppColors.borderSubtle,
                        ),
                      ),
                      child: Text(
                        MeuguiaHelper.rotuloDiaPorIndice(index),
                        textAlign: TextAlign.center,
                        style: Get.textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: ativo
                              ? AppColors.textOnColor
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          if (_dias.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.s03),
              child: Text(
                'Nenhum dia selecionado = aparece todo dia',
                style: Get.textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAcoes() {
    return Row(
      children: [
        Expanded(
          child: DbluesButton(
            label: 'Cancelar',
            variant: DbluesButtonVariant.fantasma,
            on_pressed: Get.find<MeuguiaController>().fecharSheet,
          ),
        ),
        const SizedBox(width: AppSpacing.s03),
        Expanded(
          flex: 2,
          child: DbluesButton(
            label: 'Salvar',
            variant: DbluesButtonVariant.primario,
            is_disabled: !_titulo_valido,
            on_pressed: _salvar,
          ),
        ),
      ],
    );
  }
}
