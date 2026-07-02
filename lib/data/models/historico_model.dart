/// Item de historico de atendimento (paciente ou profissional).
class HistoricoItemModel {
  final String date;
  final String time;
  final String person;
  final String type;
  final String status;
  final String statusLabel;

  const HistoricoItemModel({
    required this.date,
    required this.time,
    required this.person,
    required this.type,
    required this.status,
    required this.statusLabel,
  });

  factory HistoricoItemModel.fromMap(Map<String, dynamic> map) {
    return HistoricoItemModel(
      date: map['date'] ?? '',
      time: map['time'] ?? '',
      person: map['person'] ?? '',
      type: map['type'] ?? '',
      status: map['status'] ?? '',
      statusLabel: map['statusLabel'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'time': time,
      'person': person,
      'type': type,
      'status': status,
      'statusLabel': statusLabel,
    };
  }
}

/// Observacao clinica registrada sobre um paciente.
class ObservacaoModel {
  final String author;
  final String date;
  final String body;

  const ObservacaoModel({
    required this.author,
    required this.date,
    required this.body,
  });

  factory ObservacaoModel.fromMap(Map<String, dynamic> map) {
    return ObservacaoModel(
      author: map['author'] ?? '',
      date: map['date'] ?? '',
      body: map['body'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'author': author, 'date': date, 'body': body};
  }
}
