import '../../features/inner/meuguia/meuguia_model.dart';

/// Medicamentos prescritos exibidos em "Meu Guia".
const List<MeuguiaItemModel> guiaMedsMock = [
  MeuguiaItemModel(
    id: 'm1',
    horario: '08:00',
    titulo: 'Ibuprofeno 600mg',
    subtitulo: '1 comprimido · após o café',
    kind: MeuguiaKind.med,
    dias: [],
    source: 'professional',
    prescrito_por: 'Dra. Helena Marques',
  ),
  MeuguiaItemModel(
    id: 'm2',
    horario: '20:00',
    titulo: 'Ibuprofeno 600mg',
    subtitulo: '1 comprimido · após o jantar',
    kind: MeuguiaKind.med,
    dias: [],
    source: 'professional',
    prescrito_por: 'Dra. Helena Marques',
  ),
];

/// Itens de rotina adicionados pelo paciente em "Meu Guia".
const List<MeuguiaItemModel> guiaRotinaMock = [
  MeuguiaItemModel(
    id: 'r1',
    horario: '07:00',
    titulo: 'Caminhada',
    subtitulo: '30 min · ritmo leve',
    kind: MeuguiaKind.activity,
    dias: [],
    source: 'user',
  ),
  MeuguiaItemModel(
    id: 'r2',
    horario: '08:30',
    titulo: 'Glicemia em jejum',
    subtitulo: 'Medir e anotar',
    kind: MeuguiaKind.measure,
    dias: [],
    source: 'user',
  ),
  MeuguiaItemModel(
    id: 'r3',
    horario: '12:00',
    titulo: 'Beber 2L de água',
    subtitulo: 'Ao longo do dia',
    kind: MeuguiaKind.habito,
    dias: [],
    source: 'user',
  ),
  MeuguiaItemModel(
    id: 'r4',
    horario: '22:00',
    titulo: 'Alongamento',
    subtitulo: '10 min antes de dormir',
    kind: MeuguiaKind.activity,
    dias: [],
    source: 'user',
  ),
];

/// Conclusoes iniciais (chave "id:YYYY-MM-DD") — alguns itens ja marcados hoje.
Set<String> guiaCompletionsIniciais(String today_key) {
  return {'m1:$today_key', 'r1:$today_key'};
}
