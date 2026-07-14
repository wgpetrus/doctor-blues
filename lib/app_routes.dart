import 'package:get/get.dart';

import 'core/widgets/navigation/dblues_bottomnav.dart';
import 'features/core/auth/authenticate/login/login_view.dart';

/// Rotas nomeadas do app — apenas checkpoints principais.
///
/// Regras em `llms/navegacao-llms.txt`:
/// - Checkpoints → `Get.toNamed` / `Get.offNamed` / `Get.offAllNamed`
/// - Demais telas → `Get.to` / `Get.off` / `Get.back` (sem rota nomeada)
abstract final class AppRoutes {
  static const wrapper = '/';
  static const auth = '/auth';
  static const home = '/home';

  /// Ponto de entrada atual durante desenvolvimento de UI de autenticação.
  /// Trocar para [wrapper] quando a SplashView existir.
  static const initial = auth;

  static List<GetPage<dynamic>> get pages => [
    // TODO: registrar WrapperView em [wrapper] quando feature wrapper existir
    // GetPage(name: wrapper, page: () => const WrapperView()),
    GetPage(name: auth, page: () => const LoginView()),
    GetPage(name: home, page: () => const DbluesBottomNav()),
  ];
}
