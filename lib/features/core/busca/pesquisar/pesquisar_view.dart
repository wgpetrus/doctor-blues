import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../data/mocks/busca_mock.dart';
import '../../../../data/models/busca_model.dart';
import '../widgets/searchfield_widget.dart';
import '../widgets/searchoption_widget.dart';
import '../widgets/sectionlabel_widget.dart';
import '../widgets/topbar_widget.dart';
import 'pesquisar_controller.dart';

/// Tela de busca de especialidades.
class PesquisarView extends StatelessWidget {
  const PesquisarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PesquisarController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            DbluesTopbar(
              title: 'Buscar',
              leftLabel: 'Cancelar',
              onLeftTap: controller.cancelar,
            ),
            Obx(
              () => DbluesSearchfield(
                query: controller.query.value,
                placeholder: 'Busque por especialidade, sintoma ou médico',
                onChanged: controller.atualizarQuery,
                onClear: controller.limparQuery,
              ),
            ),
            Expanded(child: Obx(() => _buildContent(controller))),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(PesquisarController controller) {
    final query = controller.query.value.trim();

    if (query.isEmpty) {
      return _buildDefaultList(controller);
    }

    final results = controller.resultadosFiltrados;

    if (results.isEmpty) {
      return _buildEmptyState(query);
    }

    return _buildFilteredResults(results, controller);
  }

  Widget _buildDefaultList(PesquisarController controller) {
    return ListView(
      children: [
        const DbluesSectionlabel(label: 'ESPECIALIDADES POPULARES'),
        ...especialidadesPopularesMock.map(
          (item) => DbluesSearchoption(
            label: item.label,
            onTap: () => controller.selecionarEspecialidade(item.label),
          ),
        ),
        const DbluesSectionlabel(label: 'TODAS AS ESPECIALIDADES'),
        ...todasEspecialidadesMock.map(
          (item) => DbluesSearchoption(
            label: item.label,
            onTap: () => controller.selecionarEspecialidade(item.label),
          ),
        ),
      ],
    );
  }

  Widget _buildFilteredResults(
    List<EspecialidadeModel> results,
    PesquisarController controller,
  ) {
    return ListView(
      children: results
          .map(
            (item) => DbluesSearchoption(
              label: item.label,
              icon: const Icon(CarbonIcons.search),
              onTap: () => controller.selecionarEspecialidade(item.label),
            ),
          )
          .toList(),
    );
  }

  Widget _buildEmptyState(String query) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s07),
        child: Text(
          'Nenhuma especialidade encontrada para "$query".',
          textAlign: TextAlign.center,
          style: Get.textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
