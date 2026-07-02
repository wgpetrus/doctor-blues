/// Natureza do item do guia (usada para o icone).
enum GuiaKind { med, activity, measure, habito }

/// Tipo escolhido pelo usuario ao adicionar um item ao guia.
enum GuiaTipo { atividade, medida, habito }

/// Item da rotina/medicacao exibido em "Meu Guia".
class GuiaItemModel {
  final String id;
  final String time;
  final String title;
  final String sub;
  final GuiaKind kind;
  final List<int> days;
  final String? prescribedBy;
  final String source;

  const GuiaItemModel({
    required this.id,
    required this.time,
    required this.title,
    required this.sub,
    required this.kind,
    this.days = const [],
    this.prescribedBy,
    required this.source,
  });

  factory GuiaItemModel.fromMap(Map<String, dynamic> map) {
    return GuiaItemModel(
      id: map['id'] ?? '',
      time: map['time'] ?? '',
      title: map['title'] ?? '',
      sub: map['sub'] ?? '',
      kind: GuiaKind.values.byName(map['kind'] ?? 'habito'),
      days: List<int>.from(map['days'] ?? const []),
      prescribedBy: map['prescribedBy'],
      source: map['source'] ?? 'user',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'time': time,
      'title': title,
      'sub': sub,
      'kind': kind.name,
      'days': days,
      'prescribedBy': prescribedBy,
      'source': source,
    };
  }
}

/// Mapeia o tipo escolhido pelo usuario para a natureza (kind) do item.
const Map<GuiaTipo, GuiaKind> tipoToKind = {
  GuiaTipo.atividade: GuiaKind.activity,
  GuiaTipo.medida: GuiaKind.measure,
  GuiaTipo.habito: GuiaKind.habito,
};
