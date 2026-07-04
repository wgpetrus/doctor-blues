import 'package:get/get.dart';

import '../../../core/helpers/logger.dart';
import 'guia_model.dart';

/// Integração com backend para a feature Meu Guia.
class GuiaRepository extends GetxService {
  // TODO: integrar GET /guia/dia/{date}
  Future<List<GuiaItemModel>> carregarItensDoDia(DateTime dia) async {
    Logger.aviso('[GuiaRepository] carregarItensDoDia ainda não implementado');
    return [];
  }

  // TODO: integrar POST /guia/item
  Future<GuiaItemModel> adicionarItem(GuiaItemModel item) async {
    Logger.aviso('[GuiaRepository] adicionarItem ainda não implementado');
    return item;
  }

  // TODO: integrar DELETE /guia/item/{id}
  Future<void> removerItem(String item_id) async {
    Logger.aviso('[GuiaRepository] removerItem ainda não implementado');
  }

  // TODO: integrar PATCH /guia/item/{id}/complet
  Future<void> alternarComplet(
    String item_id,
    DateTime dia,
    bool is_concluido,
  ) async {
    Logger.aviso('[GuiaRepository] alternarComplet ainda não implementado');
  }

  // TODO: integrar GET /guia/dia/{date}/completions
  Future<Set<String>> carregarCompletionsDoDia(DateTime dia) async {
    Logger.aviso(
      '[GuiaRepository] carregarCompletionsDoDia ainda não implementado',
    );
    return {};
  }
}
