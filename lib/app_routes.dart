import 'package:get/get.dart';

import 'core/widgets/navigation/dblues_bottomnav.dart';

/// Rotas nomeadas do app — apenas checkpoints principais.
///
/// Regras em `llms/navegacao-llms.txt`:
/// - Checkpoints → `Get.toNamed` / `Get.offNamed` / `Get.offAllNamed`
/// - Demais telas → `Get.to` / `Get.off` / `Get.back` (sem rota nomeada)
abstract final class AppRoutes {
  static const wrapper = '/';
  static const auth = '/auth';
  static const home = '/home';

  /// Ponto de entrada atual durante desenvolvimento de UI.
  /// Trocar para [wrapper] quando a SplashView existir.
  static const initial = home;

  static List<GetPage<dynamic>> get pages => [
    // TODO: registrar WrapperView em [wrapper] quando feature wrapper existir
    // GetPage(name: wrapper, page: () => const WrapperView()),
    // TODO: registrar fluxo de auth em [auth] quando feature auth existir
    // GetPage(name: auth, page: () => const AuthView()),
    GetPage(name: home, page: () => const DbluesBottomNav()),
  ];
}
