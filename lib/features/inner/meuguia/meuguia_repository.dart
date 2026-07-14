import 'package:get/get.dart';

import '../../../core/helpers/logger.dart';
import 'meuguia_model.dart';

/// Integração com backend para a feature Meu Guia.
class MeuguiaRepository extends GetxService {
  // TODO: integrar GET /guia/dia/{date}
  Future<List<MeuguiaItemModel>> carregarItensDoDia(DateTime dia) async {
    Logger.aviso(
      '[MeuguiaRepository] carregarItensDoDia ainda não implementado',
    );
    return [];
  }

  // TODO: integrar POST /guia/item
  Future<MeuguiaItemModel> adicionarItem(MeuguiaItemModel item) async {
    Logger.aviso('[MeuguiaRepository] adicionarItem ainda não implementado');
    return item;
  }

  // TODO: integrar DELETE /guia/item/{id}
  Future<void> removerItem(String item_id) async {
    Logger.aviso('[MeuguiaRepository] removerItem ainda não implementado');
  }

  // TODO: integrar PATCH /guia/item/{id}/complet
  Future<void> alternarComplet(
    String item_id,
    DateTime dia,
    bool is_concluido,
  ) async {
    Logger.aviso('[MeuguiaRepository] alternarComplet ainda não implementado');
  }

  // TODO: integrar GET /guia/dia/{date}/completions
  Future<Set<String>> carregarCompletionsDoDia(DateTime dia) async {
    Logger.aviso(
      '[MeuguiaRepository] carregarCompletionsDoDia ainda não implementado',
    );
    return {};
  }
}
