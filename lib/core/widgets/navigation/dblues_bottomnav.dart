import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';
import '../../../features/core/agenda/consulta/listaconsultas/listaconsultas_controller.dart';
import '../../../features/core/agenda/consulta/listaconsultas/listaconsultas_view.dart';
import '../../../features/core/home/home_view.dart';
import '../../../features/inner/config/config_controller.dart';
import '../../../features/inner/config/config_view.dart';
import '../../../features/inner/meuguia/meuguia_controller.dart';
import '../../../features/inner/meuguia/meuguia_view.dart';
import '../../../features/inner/meuguia/widgets/adicionarguia_widget.dart';
import '../../../features/inner/prescricao/prescricao_view.dart';

/// Índices das abas do [DbluesBottomNav].
abstract final class BottomNavTab {
  static const explorar = 0;
  static const consultas = 1;
  static const guia = 2;
  static const prescricoes = 3;
  static const perfil = 4;
}

/// Shell View do app — gerencia as abas da bottom navigation nativa com animações suaves.
class DbluesBottomNav extends StatefulWidget {
  const DbluesBottomNav({super.key});

  @override
  State<DbluesBottomNav> createState() => _DbluesBottomNavViewState();
}

class _DbluesBottomNavViewState extends State<DbluesBottomNav> {
  int _current_index = BottomNavTab.explorar;
  late final PageController _page_controller;

  static final _screens = [
    const HomeView(),
    const ListaconsultasView(),
    const MeuguiaView(),
    const PrescricaoView(),
    const ConfigView(),
  ];

  @override
  void initState() {
    super.initState();
    _current_index = _initialTabIndex();
    _page_controller = PageController();
    Get.put(MeuguiaController());
    Get.put(ConfigController());
    Get.put(ListaconsultasController());
  }

  int _initialTabIndex() {
    final args = Get.arguments;
    if (args is Map && args['tab'] is int) {
      final tab = args['tab'] as int;
      if (tab >= 0 && tab < _screens.length) return tab;
    }
    return BottomNavTab.explorar;
  }

  @override
  void dispose() {
    _page_controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final config_sheet =
          Get.find<ConfigController>().modal_aberto.value ==
          ConfigModal.excluirConta;
      final consultas_sheet =
          Get.find<ListaconsultasController>().avaliacao_aberta.value;
      final guia_sheet = Get.find<MeuguiaController>().sheet_aberto.value;
      final esconder_nav = config_sheet || consultas_sheet || guia_sheet;
      final status_bar = _current_index == BottomNavTab.explorar
          ? AppTheme.statusBarHero
          : AppTheme.statusBarClaro;

      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: status_bar,
        child: Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              // Slide/Fade suave entre as telas ao invés do corte seco do IndexedStack
              PageView(
                controller: _page_controller,
                physics:
                    const NeverScrollableScrollPhysics(), // Bloqueia o arrasto lateral por gesto para não conflitar com mapas/listas
                children: _screens,
              ),
              const DbluesAdicionarguia(),
            ],
          ),
          bottomNavigationBar: esconder_nav
              ? const SizedBox.shrink()
              : Container(
                  decoration: const BoxDecoration(
                    color: AppColors.layer01,
                    border: Border(
                      top: BorderSide(color: AppColors.borderSubtle, width: 1),
                    ),
                  ),
                  child: SafeArea(
                    child: SizedBox(
                      height: AppSizes.bottomNavHeight,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildNavItem(
                            BottomNavTab.explorar,
                            CarbonIcons.stethoscope,
                            'Explorar',
                          ),
                          _buildNavItem(
                            BottomNavTab.consultas,
                            CarbonIcons.calendar,
                            'Consultas',
                          ),
                          _buildNavItem(
                            BottomNavTab.guia,
                            CarbonIcons.face_satisfied,
                            'Meu Guia',
                          ),
                          _buildNavItem(
                            BottomNavTab.prescricoes,
                            CarbonIcons.document,
                            'Prescrições',
                          ),
                          _buildNavItem(
                            BottomNavTab.perfil,
                            CarbonIcons.settings,
                            'Perfil',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ),
      );
    });
  }

  /// Constrói cada aba com transições e animações implícitas de opacidade e cor
  Widget _buildNavItem(int index, IconData iconData, String label) {
    final is_selected = _current_index == index;
    final color = is_selected ? AppColors.brand60 : AppColors.textSecondary;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            _current_index = index;
          });
          // Faz a transição da tela acontecer com um deslize curto e elegante
          _page_controller.animateToPage(
            index,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
          );
        },
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            // ANIMATED CONTAINER: O indicador azul surge e desaparece com fade e escala suave
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              top: 0,
              height: 3,
              width: is_selected
                  ? 48
                  : 0, // Encolhe até sumir quando desmarcado
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.brand60,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(2),
                    bottomRight: Radius.circular(2),
                  ),
                ),
              ),
            ),
            // CONTEÚDO: Elementos internos mudam de cor gradualmente
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                const SizedBox(height: 4),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(iconData, size: 24, color: color),
                ),
                const SizedBox(height: 6),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: is_selected ? FontWeight.w600 : FontWeight.w500,
                    color: color,
                    letterSpacing: -0.2,
                  ),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
