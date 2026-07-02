/// Profissional cadastrado (dados clinicos: CRM, contato).
class ProfissionalModel {
  final String id;
  final String name;
  final String specialty;
  final String phone;
  final String email;
  final String crm;

  const ProfissionalModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.phone,
    required this.email,
    required this.crm,
  });

  factory ProfissionalModel.fromMap(Map<String, dynamic> map) {
    return ProfissionalModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      specialty: map['specialty'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      crm: map['crm'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'phone': phone,
      'email': email,
      'crm': crm,
    };
  }
}

/// Profissional recomendado exibido no Dashboard (Explorar).
class ProfissionalRecomendadoModel {
  final String id;
  final String name;
  final String role;
  final double rating;
  final int reviews;
  final bool telehealth;
  final String photo;

  const ProfissionalRecomendadoModel({
    required this.id,
    required this.name,
    required this.role,
    required this.rating,
    required this.reviews,
    required this.telehealth,
    required this.photo,
  });

  factory ProfissionalRecomendadoModel.fromMap(Map<String, dynamic> map) {
    return ProfissionalRecomendadoModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      reviews: map['reviews'] ?? 0,
      telehealth: map['telehealth'] ?? false,
      photo: map['photo'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'rating': rating,
      'reviews': reviews,
      'telehealth': telehealth,
      'photo': photo,
    };
  }
}
