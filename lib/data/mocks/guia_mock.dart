import '../../features/inner/meuguia/guia_model.dart';

/// Medicamentos prescritos exibidos em "Meu Guia".
const List<GuiaItemModel> guiaMedsMock = [
  GuiaItemModel(
    id: 'm1',
    horario: '08:00',
    titulo: 'Ibuprofeno 600mg',
    subtitulo: '1 comprimido · após o café',
    kind: GuiaKind.med,
    dias: [],
    source: 'professional',
    prescrito_por: 'Dra. Helena Marques',
  ),
  GuiaItemModel(
    id: 'm2',
    horario: '20:00',
    titulo: 'Ibuprofeno 600mg',
    subtitulo: '1 comprimido · após o jantar',
    kind: GuiaKind.med,
    dias: [],
    source: 'professional',
    prescrito_por: 'Dra. Helena Marques',
  ),
];

/// Itens de rotina adicionados pelo paciente em "Meu Guia".
const List<GuiaItemModel> guiaRotinaMock = [
  GuiaItemModel(
    id: 'r1',
    horario: '07:00',
    titulo: 'Caminhada',
    subtitulo: '30 min · ritmo leve',
    kind: GuiaKind.activity,
    dias: [],
    source: 'user',
  ),
  GuiaItemModel(
    id: 'r2',
    horario: '08:30',
    titulo: 'Glicemia em jejum',
    subtitulo: 'Medir e anotar',
    kind: GuiaKind.measure,
    dias: [],
    source: 'user',
  ),
  GuiaItemModel(
    id: 'r3',
    horario: '12:00',
    titulo: 'Beber 2L de água',
    subtitulo: 'Ao longo do dia',
    kind: GuiaKind.habito,
    dias: [],
    source: 'user',
  ),
  GuiaItemModel(
    id: 'r4',
    horario: '22:00',
    titulo: 'Alongamento',
    subtitulo: '10 min antes de dormir',
    kind: GuiaKind.activity,
    dias: [],
    source: 'user',
  ),
];

/// Conclusoes iniciais (chave "id:YYYY-MM-DD") — alguns itens ja marcados hoje.
Set<String> guiaCompletionsIniciais(String today_key) {
  return {'m1:$today_key', 'r1:$today_key'};
}
