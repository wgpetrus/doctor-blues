/// Especialidade selecionavel na busca (populares / todas).
class EspecialidadeModel {
  final String id;
  final String label;

  const EspecialidadeModel({required this.id, required this.label});

  factory EspecialidadeModel.fromMap(Map<String, dynamic> map) {
    return EspecialidadeModel(id: map['id'] ?? '', label: map['label'] ?? '');
  }

  Map<String, dynamic> toMap() => {'id': id, 'label': label};
}

/// Especialidade em destaque no Dashboard, com imagem associada.
class EspecialidadeDestaqueModel {
  final String label;
  final String asset;

  const EspecialidadeDestaqueModel({required this.label, required this.asset});

  factory EspecialidadeDestaqueModel.fromMap(Map<String, dynamic> map) {
    return EspecialidadeDestaqueModel(
      label: map['label'] ?? '',
      asset: map['asset'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {'label': label, 'asset': asset};
}

/// Disponibilidade de um dia no card de resultado da busca.
class DisponibilidadeDiaModel {
  final String label;
  final int count;

  const DisponibilidadeDiaModel({required this.label, required this.count});

  factory DisponibilidadeDiaModel.fromMap(Map<String, dynamic> map) {
    return DisponibilidadeDiaModel(
      label: map['label'] ?? '',
      count: map['count'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {'label': label, 'count': count};
}

/// Provedor (medico) retornado na lista de resultados da busca.
class BuscaProvedorModel {
  final String id;
  final String name;
  final String role;
  final String address;
  final double distanceKm;
  final double rating;
  final int reviews;
  final bool sponsored;
  final bool telehealth;
  final List<String> highlights;
  final String photo;
  final List<DisponibilidadeDiaModel> availability;

  const BuscaProvedorModel({
    required this.id,
    required this.name,
    required this.role,
    required this.address,
    required this.distanceKm,
    required this.rating,
    required this.reviews,
    this.sponsored = false,
    this.telehealth = false,
    this.highlights = const [],
    required this.photo,
    this.availability = const [],
  });

  factory BuscaProvedorModel.fromMap(Map<String, dynamic> map) {
    return BuscaProvedorModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? '',
      address: map['address'] ?? '',
      distanceKm: (map['distanceKm'] ?? 0).toDouble(),
      rating: (map['rating'] ?? 0).toDouble(),
      reviews: map['reviews'] ?? 0,
      sponsored: map['sponsored'] ?? false,
      telehealth: map['telehealth'] ?? false,
      highlights: List<String>.from(map['highlights'] ?? const []),
      photo: map['photo'] ?? '',
      availability: (map['availability'] as List? ?? const [])
          .map((e) => DisponibilidadeDiaModel.fromMap(e))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'address': address,
      'distanceKm': distanceKm,
      'rating': rating,
      'reviews': reviews,
      'sponsored': sponsored,
      'telehealth': telehealth,
      'highlights': highlights,
      'photo': photo,
      'availability': availability.map((e) => e.toMap()).toList(),
    };
  }
}
