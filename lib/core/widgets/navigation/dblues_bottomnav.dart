import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';
import '../../../features/core/home/home_view.dart';
import '../../../features/core/agenda/consulta/listaconsultas/listaconsultas_view.dart';
import '../../../features/inner/meuguia/meuguia_controller.dart';
import '../../../features/inner/meuguia/meuguia_view.dart';
import '../../../features/inner/meuguia/widgets/adicionarguia_widget.dart';
import '../../../features/inner/config/config_controller.dart';
import '../../../features/inner/config/config_view.dart';
import '../../../features/inner/prescricao/prescricao_view.dart';

/// Indices das abas do [DbluesBottomNav].
abstract final class BottomNavTab {
  static const explorar = 0;
  static const consultas = 1;
  static const guia = 2;
  static const prescricoes = 3;
  static const perfil = 4;
}

/// Bottom Navigation Bar padrao do DoctorBlues (style 3).
/// Referencia: `docs/docs-dev/doctorblues-ui/src/components/layout/BottomNav.tsx`
class DbluesBottomNav extends StatefulWidget {
  const DbluesBottomNav({super.key});

  @override
  State<DbluesBottomNav> createState() => _DbluesBottomNavViewState();
}

class _DbluesBottomNavViewState extends State<DbluesBottomNav> {
  late final PersistentTabController _tabController;

  static final _screens = [
    const HomeView(),
    const ListaconsultasView(),
    const MeuguiaView(),
    const PrescricaoView(),
    const ConfigView(),
  ];

  static final _items = [
    PersistentBottomNavBarItem(
      icon: const Icon(CarbonIcons.stethoscope, size: 20),
      title: 'Explorar',
      activeColorPrimary: AppColors.brand60,
      inactiveColorPrimary: AppColors.textSecondary,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(CarbonIcons.calendar, size: 20),
      title: 'Consultas',
      activeColorPrimary: AppColors.brand60,
      inactiveColorPrimary: AppColors.textSecondary,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(CarbonIcons.face_satisfied, size: 20),
      title: 'Meu Guia',
      activeColorPrimary: AppColors.brand60,
      inactiveColorPrimary: AppColors.textSecondary,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(CarbonIcons.document, size: 20),
      title: 'Prescrições',
      activeColorPrimary: AppColors.brand60,
      inactiveColorPrimary: AppColors.textSecondary,
    ),
    PersistentBottomNavBarItem(
      icon: const Icon(CarbonIcons.settings, size: 20),
      title: 'Perfil',
      activeColorPrimary: AppColors.brand60,
      inactiveColorPrimary: AppColors.textSecondary,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = PersistentTabController(initialIndex: _initialTabIndex());
    Get.put(MeuguiaController());
    Get.put(ConfigController());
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
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final esconderNav = Get.find<ConfigController>().sheetAberto;

      return Stack(
        fit: StackFit.expand,
        children: [
          PersistentTabView(
            context,
            controller: _tabController,
            screens: _screens,
            items: _items,
            navBarStyle: NavBarStyle.style3,
            navBarHeight: AppSizes.bottomNavHeight,
            backgroundColor: AppColors.layer01,
            confineToSafeArea: true,
            isVisible: !esconderNav,
            popBehaviorOnSelectedNavBarItemPress: PopBehavior.all,
            handleAndroidBackButtonPress: true,
            resizeToAvoidBottomInset: true,
            hideNavigationBarWhenKeyboardAppears: true,
            stateManagement: true,
          ),
          const DbluesAdicionarguia(),
        ],
      );
    });
  }
}
