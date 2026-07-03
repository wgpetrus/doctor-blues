import 'medico_model.dart';

/// Integrações de backend da feature Médicos.
class MedicosRepository {
  Future<MedicoModel?> buscarMedico(String id) async {
    // TODO: integrar com endpoint GET /medicos/:id
    throw UnimplementedError();
  }

  Future<MedicoResumoModel?> buscarResumo(String id) async {
    // TODO: integrar com endpoint GET /medicos/:id/resumo
    throw UnimplementedError();
  }

  Future<void> favoritar(String id) async {
    // TODO: integrar com endpoint POST /medicos/:id/favorito
    throw UnimplementedError();
  }
}
