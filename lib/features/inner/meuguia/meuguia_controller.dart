import 'package:get/get.dart';

import '../../../data/mocks/guia_mock.dart';
import 'meuguia_helper.dart';
import 'meuguia_model.dart';

/// Gerencia estado e fluxo da tela Meu Guia.
class MeuguiaController extends GetxController {
  final semana = <DateTime>[].obs;
  final indice_selecionado = 0.obs;
  final conclusoes = <String>{}.obs;
  final itens_rotina = <MeuguiaItemModel>[].obs;
  final sheet_aberto = false.obs;
  late int indice_hoje;

  @override
  void onInit() {
    super.onInit();
    semana.assignAll(_montarSemana());
    indice_hoje = _indiceHoje();
    indice_selecionado.value = indice_hoje;
    conclusoes.addAll(guiaCompletionsIniciais(MeuguiaHelper.chaveData(DateTime.now())));
    itens_rotina.assignAll(guiaRotinaMock);
  }

  DateTime get dia_selecionado => semana[indice_selecionado.value];

  int get js_day => dia_selecionado.weekday % 7;

  String get subtitulo_head => MeuguiaHelper.formatarSubtitulo(
        dia_selecionado,
        js_day,
        indice_selecionado.value == indice_hoje,
      );

  List<MeuguiaItemModel> get meds_do_dia => _filtrarPorDia(guiaMedsMock);

  List<MeuguiaItemModel> get rotina_do_dia => _filtrarPorDia(itens_rotina);

  int get total_itens => meds_do_dia.length + rotina_do_dia.length;

  int get meds_concluidos =>
      meds_do_dia.where((item) => estaConcluido(item.id)).length;

  int get rotina_concluidos =>
      rotina_do_dia.where((item) => estaConcluido(item.id)).length;

  void selecionarDia(int indice) {
    indice_selecionado.value = indice;
    // TODO: carregar conclusoes do dia via repository
  }

  bool estaConcluido(String id) =>
      conclusoes.contains('$id:${MeuguiaHelper.chaveData(dia_selecionado)}');

  // TODO: chamar repository.alternarComplet()
  void alternarComplet(String id) {
    final key = '$id:${MeuguiaHelper.chaveData(dia_selecionado)}';
    if (conclusoes.contains(key)) {
      conclusoes.remove(key);
    } else {
      conclusoes.add(key);
    }
  }

  void abrirSheet() => sheet_aberto.value = true;

  void fecharSheet() => sheet_aberto.value = false;

  // TODO: chamar MeuguiaRepository.adicionarItem()
  Future<void> adicionarItem(MeuguiaItemModel item) async {
    itens_rotina.add(item);
  }

  // TODO: chamar repository.removerItem()
  Future<void> removerItem(String item_id) async {
    // TODO: implementar remoção de item
  }

  // TODO: chamar repository.carregarItensDoDia()
  Future<void> carregarItens() async {
    // TODO: implementar carregamento dos itens
  }

  List<MeuguiaItemModel> _filtrarPorDia(List<MeuguiaItemModel> itens) {
    return itens
        .where((item) => item.dias.isEmpty || item.dias.contains(js_day))
        .toList()
      ..sort((a, b) => a.horario.compareTo(b.horario));
  }

  List<DateTime> _montarSemana() {
    final hoje = DateTime.now();
    final domingo = hoje.subtract(Duration(days: hoje.weekday % 7));
    return List.generate(
      7,
      (i) => DateTime(domingo.year, domingo.month, domingo.day + i),
    );
  }

  int _indiceHoje() {
    final hoje = DateTime.now();
    final indice = semana.indexWhere(
      (dia) =>
          dia.day == hoje.day &&
          dia.month == hoje.month &&
          dia.year == hoje.year,
    );
    return indice < 0 ? 0 : indice;
  }
}
