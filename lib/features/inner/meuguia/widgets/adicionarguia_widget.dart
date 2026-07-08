import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../../../../core/widgets/inputs/dblues_timeselector.dart';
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
      source: 'user',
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

      if (!aberta) return const SizedBox.shrink();

      return Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: controller.fecharSheet,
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
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.sizeOf(context).height * 0.88,
                  ),
                  child: SingleChildScrollView(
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
                        Text(
                          'Adicionar ao guia',
                          style: Get.textTheme.titleLarge?.copyWith(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s05),
                        _buildTipoField(),
                        _buildTituloField(),
                        _buildHorarioField(),
                        _buildDescricaoField(),
                        _buildDiasField(),
                        const SizedBox(height: AppSpacing.s06),
                        _buildActions(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildTipoField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel('Tipo'),
          const SizedBox(height: AppSpacing.s03),
          Row(
            children: [
              Expanded(
                child: _buildTipoBtn(
                  'Atividade',
                  CarbonIcons.run,
                  _tipo == MeuguiaTipo.atividade,
                  () => setState(() => _tipo = MeuguiaTipo.atividade),
                ),
              ),
              const SizedBox(width: AppSpacing.s03),
              Expanded(
                child: _buildTipoBtn(
                  'Medida',
                  CarbonIcons.meter,
                  _tipo == MeuguiaTipo.medida,
                  () => setState(() => _tipo = MeuguiaTipo.medida),
                ),
              ),
              const SizedBox(width: AppSpacing.s03),
              Expanded(
                child: _buildTipoBtn(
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

  Widget _buildTipoBtn(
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
              color:
                  is_ativo ? AppColors.textOnColor : AppColors.textSecondary,
            ),
            const SizedBox(height: AppSpacing.s02),
            Text(
              label,
              style: Get.textTheme.labelMedium?.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color:
                    is_ativo ? AppColors.textOnColor : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTituloField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel('Título'),
          const SizedBox(height: AppSpacing.s03),
          _buildCampo(titulo_controller, 'Ex: Caminhada, Glicemia…'),
        ],
      ),
    );
  }

  Widget _buildHorarioField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel('Horário'),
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

  Widget _buildDescricaoField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel('Descrição (opcional)'),
          const SizedBox(height: AppSpacing.s03),
          _buildCampo(descricao_controller, 'Ex: 30 min · ritmo leve'),
        ],
      ),
    );
  }

  Widget _buildCampo(TextEditingController controller, String hint) {
    return SizedBox(
      height: 46,
      child: TextField(
        controller: controller,
        style: Get.textTheme.bodyMedium?.copyWith(fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: Get.textTheme.bodyMedium?.copyWith(
            color: AppColors.textPlaceholder,
          ),
          filled: true,
          fillColor: AppColors.layer01,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
          border: const OutlineInputBorder(
            borderRadius: AppRadius.none,
            borderSide: BorderSide(color: AppColors.borderStrong),
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: AppRadius.none,
            borderSide: BorderSide(color: AppColors.borderStrong),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: AppRadius.none,
            borderSide: BorderSide(color: AppColors.focus, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildDiasField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _fieldLabel('Dias'),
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
                  padding:
                      EdgeInsets.only(right: index < 6 ? AppSpacing.s02 : 0),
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

  Widget _buildActions() {
    final controller = Get.find<MeuguiaController>();

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: controller.fecharSheet,
            behavior: HitTestBehavior.opaque,
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.layer01,
                border: Border.all(color: AppColors.borderStrong),
              ),
              child: Text(
                'Cancelar',
                style: Get.textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.s03),
        Expanded(
          flex: 2,
          child: GestureDetector(
            onTap: _titulo_valido ? _salvar : null,
            behavior: HitTestBehavior.opaque,
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              alignment: Alignment.center,
              color: _titulo_valido
                  ? AppColors.brand60
                  : AppColors.layerHover,
              child: Text(
                'Salvar',
                style: Get.textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _titulo_valido
                      ? AppColors.textOnColor
                      : AppColors.textPlaceholder,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text.toUpperCase(),
      style: Get.textTheme.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.66,
        color: AppColors.textSecondary,
      ),
    );
  }
}
