import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app_theme.dart';
import '../../../core/helpers/snap_scroll_physics.dart';
import '../../../core/helpers/snackbar_service.dart';
import '../../../core/widgets/branding/dblues_mark.dart';
import '../../../data/mocks/busca_mock.dart';
import '../../../data/mocks/profissionais_mock.dart';
import '../../../data/mocks/usuario_mock.dart';
import 'home_controller.dart';
import 'widgets/profissionaldestaque_widget.dart';
import 'widgets/cardbusca_widget.dart';
import 'widgets/especialidadecard_widget.dart';
import 'widgets/textodigitacao_widget.dart';

/// Tela Home (Explorar) — busca de especialidades e profissionais.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ColoredBox(
              color: AppColors.heroBg,
              child: SizedBox(height: MediaQuery.paddingOf(context).top),
            ),
          ),
          SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ColoredBox(
                  color: AppColors.heroBg,
                  child: SafeArea(
                    bottom: false,
                    child: _buildHero(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.s05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s05,
                        ),
                        child: _buildEspecialidades(),
                      ),
                      const SizedBox(height: AppSpacing.s04),
                      _buildProfissionais(),
                      const SizedBox(height: AppSpacing.s07),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    final partes = usuarioMock.nome.trim().split(RegExp(r'\s+'));
    final primeiro_nome = partes.take(2).join(' ');

    return Container(
      color: AppColors.heroBg,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s04,
        AppSpacing.s06,
        AppSpacing.s04,
        AppSpacing.s05,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: AppSpacing.s04),
            margin: const EdgeInsets.only(bottom: AppSpacing.s05),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.heroBorder)),
            ),
            child: Row(
              children: [
                const DbluesMark(size: AppSizes.markLg),
                const SizedBox(width: AppSpacing.s02),
                Text(
                  'DoctorBlues',
                  style: Get.textTheme.titleLarge?.copyWith(
                    color: AppColors.textOnColor,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Bom dia, $primeiro_nome!',
            style: Get.textTheme.titleMedium?.copyWith(
              color: AppColors.brand30,
            ),
          ),
          const SizedBox(height: AppSpacing.s02),
          Text.rich(
            TextSpan(
              style: Get.textTheme.headlineLarge?.copyWith(
                color: AppColors.textOnColor,
                fontWeight: FontWeight.w600,
              ),
              children: [
                const TextSpan(text: 'Agende sua consulta\ncom um '),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: DbluesTextodigitacao(words: especialidadesRotativasMock),
                ),
                const TextSpan(text: '\nde confiança.'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          const DbluesCardbusca(),
        ],
      ),
    );
  }

  Widget _buildEspecialidades() {
    final controller = Get.find<HomeController>();
    final especialidades = especialidadesDestaqueMock.take(7).toList();

    final tiles = <Widget>[
      ...especialidades.map(
        (item) => DbluesEspecialidadecard(
          label: item.label,
          asset: item.asset,
          onTap: () {
            controller.abrirEspecialidade(item.label);
            SnackbarService.emDesenvolvimento();
          },
        ),
      ),
      DbluesEspecialidadecardVertodas(
        onTap: () {
          controller.verTodasEspecialidades();
          SnackbarService.emDesenvolvimento();
        },
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Especialidades mais buscadas', style: Get.textTheme.displaySmall),
        const SizedBox(height: AppSpacing.s04),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _buildSpecGridRows(tiles),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSpecGridRows(List<Widget> tiles) {
    const cross_count = 4;
    const divider = ColoredBox(
      color: AppColors.borderSubtle,
      child: SizedBox(height: 1, width: double.infinity),
    );

    final rows = <Widget>[];
    for (var i = 0; i < tiles.length; i += cross_count) {
      if (i > 0) rows.add(divider);

      final chunk = tiles.sublist(i, i + cross_count);
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var j = 0; j < cross_count; j++) ...[
                if (j > 0)
                  const ColoredBox(
                    color: AppColors.borderSubtle,
                    child: SizedBox(width: 1),
                  ),
                Expanded(child: chunk[j]),
              ],
            ],
          ),
        ),
      );
    }
    return rows;
  }

  Widget _buildProfissionais() {
    final controller = Get.find<HomeController>();
    const item_extent = AppSizes.proTileWidth + AppSpacing.s04;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
          child: Text(
            'Profissionais recomendados',
            style: Get.textTheme.displaySmall,
          ),
        ),
        const SizedBox(height: AppSpacing.s04),
        SizedBox(
          height: AppSizes.proTileListHeight + AppSpacing.s03,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
            physics: const SnapScrollPhysics(itemExtent: item_extent),
            itemExtent: item_extent,
            itemCount: profissionaisRecomendadosMock.length,
            itemBuilder: (context, index) {
              final profissional = profissionaisRecomendadosMock[index];
              return Padding(
                padding: const EdgeInsets.only(right: AppSpacing.s04),
                child: DbluesProfissionaldestaque(
                  name: profissional.nome,
                  role: profissional.especialidade,
                  rating: profissional.nota,
                  reviews: profissional.total_avaliacoes,
                  photo: profissional.foto,
                  telehealth: profissional.telemedicina,
                  onTap: () => controller.abrirProfissional(profissional.id),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
