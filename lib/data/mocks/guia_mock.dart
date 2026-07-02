import '../models/guia_model.dart';

/// Medicamentos prescritos exibidos em "Meu Guia".
const List<GuiaItemModel> guiaMedsMock = [
  GuiaItemModel(
    id: 'm1',
    time: '08:00',
    title: 'Ibuprofeno 600mg',
    sub: '1 comprimido · após o café',
    kind: GuiaKind.med,
    days: [],
    source: 'professional',
    prescribedBy: 'Dra. Helena Marques',
  ),
  GuiaItemModel(
    id: 'm2',
    time: '20:00',
    title: 'Ibuprofeno 600mg',
    sub: '1 comprimido · após o jantar',
    kind: GuiaKind.med,
    days: [],
    source: 'professional',
    prescribedBy: 'Dra. Helena Marques',
  ),
];

/// Itens de rotina adicionados pelo paciente em "Meu Guia".
const List<GuiaItemModel> guiaRotinaMock = [
  GuiaItemModel(
    id: 'r1',
    time: '07:00',
    title: 'Caminhada',
    sub: '30 min · ritmo leve',
    kind: GuiaKind.activity,
    days: [],
    source: 'user',
  ),
  GuiaItemModel(
    id: 'r2',
    time: '08:30',
    title: 'Glicemia em jejum',
    sub: 'Medir e anotar',
    kind: GuiaKind.measure,
    days: [],
    source: 'user',
  ),
  GuiaItemModel(
    id: 'r3',
    time: '12:00',
    title: 'Beber 2L de água',
    sub: 'Ao longo do dia',
    kind: GuiaKind.habito,
    days: [],
    source: 'user',
  ),
  GuiaItemModel(
    id: 'r4',
    time: '22:00',
    title: 'Alongamento',
    sub: '10 min antes de dormir',
    kind: GuiaKind.activity,
    days: [],
    source: 'user',
  ),
];

/// Conclusoes iniciais (chave "id:YYYY-MM-DD") — alguns itens ja marcados hoje.
Set<String> guiaCompletionsIniciais(String todayKey) {
  return {'m1:$todayKey', 'r1:$todayKey'};
}
