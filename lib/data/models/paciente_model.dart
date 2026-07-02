/// Paciente exibido nas listagens e telas de detalhe (visao clinica).
class PacienteModel {
  final String id;
  final String label;
  final String sub;
  final String phone;
  final String lastVisit;

  const PacienteModel({
    required this.id,
    required this.label,
    required this.sub,
    required this.phone,
    required this.lastVisit,
  });

  factory PacienteModel.fromMap(Map<String, dynamic> map) {
    return PacienteModel(
      id: map['id'] ?? '',
      label: map['label'] ?? '',
      sub: map['sub'] ?? '',
      phone: map['phone'] ?? '',
      lastVisit: map['lastVisit'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'label': label,
      'sub': sub,
      'phone': phone,
      'lastVisit': lastVisit,
    };
  }
}
