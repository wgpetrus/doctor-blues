import '../models/busca_model.dart';

/// Especialidades em destaque no Dashboard (com imagem). O asset aponta para
/// `lib/assets/images/especialidades/` quando portado ao Flutter.
const List<EspecialidadeDestaqueModel> especialidadesDestaqueMock = [
  EspecialidadeDestaqueModel(
    label: 'Clínica Médica',
    asset: 'clinica-medica.png',
  ),
  EspecialidadeDestaqueModel(label: 'Cardiologia', asset: 'cardiologia.png'),
  EspecialidadeDestaqueModel(label: 'Dermatologia', asset: 'dermatologia.png'),
  EspecialidadeDestaqueModel(label: 'Ginecologia', asset: 'ginecologia.png'),
  EspecialidadeDestaqueModel(label: 'Pediatria', asset: 'pediatria.png'),
  EspecialidadeDestaqueModel(label: 'Fisioterapia', asset: 'fisioterapia.png'),
  EspecialidadeDestaqueModel(label: 'Neurologia', asset: 'neurologia.png'),
  EspecialidadeDestaqueModel(
    label: 'Endocrinologia',
    asset: 'endocrinologia.png',
  ),
  EspecialidadeDestaqueModel(
    label: 'Gastroenterologia',
    asset: 'gastroenterologia.png',
  ),
  EspecialidadeDestaqueModel(label: 'Urgência', asset: 'urgencia.png'),
  EspecialidadeDestaqueModel(label: 'Nutrição', asset: 'nutricao.png'),
  EspecialidadeDestaqueModel(label: 'Pneumologia', asset: 'pneumologia.png'),
];

/// Especialidades sugeridas para a animacao de digitacao do Dashboard.
const List<String> especialidadesRotativasMock = [
  'cardiologista',
  'dermatologista',
  'psicólogo',
  'ginecologista',
  'pediatra',
  'ortopedista',
  'nutricionista',
];

/// Filtro de disponibilidade ("quando") do Dashboard.
const List<EspecialidadeModel> filtrosQuandoMock = [
  EspecialidadeModel(id: 'any', label: 'Quanto antes'),
  EspecialidadeModel(id: 'today', label: 'Hoje'),
  EspecialidadeModel(id: 'week', label: 'Esta semana'),
  EspecialidadeModel(id: 'month', label: 'Próximos 30 dias'),
];

/// Filtro de convenio do Dashboard.
const List<EspecialidadeModel> filtrosConvenioMock = [
  EspecialidadeModel(id: 'any', label: 'Qualquer convênio'),
  EspecialidadeModel(id: 'particular', label: 'Particular'),
  EspecialidadeModel(id: 'unimed', label: 'Unimed'),
  EspecialidadeModel(id: 'amil', label: 'Amil'),
  EspecialidadeModel(id: 'sulamerica', label: 'SulAmérica'),
];

/// Especialidades populares (tela Buscar).
const List<EspecialidadeModel> especialidadesPopularesMock = [
  EspecialidadeModel(id: 'clinico', label: 'Clínico Geral'),
  EspecialidadeModel(id: 'dentista', label: 'Dentista'),
  EspecialidadeModel(id: 'dermato', label: 'Dermatologista'),
  EspecialidadeModel(id: 'oftalmo', label: 'Oftalmologista'),
  EspecialidadeModel(id: 'gineco', label: 'Ginecologista'),
  EspecialidadeModel(id: 'alergista', label: 'Alergista'),
];

/// Todas as especialidades (tela Buscar).
const List<EspecialidadeModel> todasEspecialidadesMock = [
  EspecialidadeModel(id: 'cardio', label: 'Cardiologista'),
  EspecialidadeModel(id: 'endocrino', label: 'Endocrinologista'),
  EspecialidadeModel(id: 'gastro', label: 'Gastroenterologista'),
  EspecialidadeModel(id: 'neuro', label: 'Neurologista'),
  EspecialidadeModel(id: 'ortoped', label: 'Ortopedista'),
  EspecialidadeModel(id: 'pediatra', label: 'Pediatra'),
  EspecialidadeModel(id: 'psiquiatra', label: 'Psiquiatra'),
  EspecialidadeModel(id: 'psicologo', label: 'Psicólogo'),
  EspecialidadeModel(id: 'urologista', label: 'Urologista'),
  EspecialidadeModel(id: 'nutri', label: 'Nutricionista'),
  EspecialidadeModel(id: 'fisio', label: 'Fisioterapeuta'),
  EspecialidadeModel(id: 'reumato', label: 'Reumatologista'),
];

/// Sugestoes de localizacao (tela Localizacao).
const List<String> sugestoesLocalizacaoMock = [
  'Aldeota, Fortaleza – CE',
  'Meireles, Fortaleza – CE',
  'Cocó, Fortaleza – CE',
  'Centro, Fortaleza – CE',
];

/// Total exibido no cabecalho da tela de Resultados.
const int resultCountMock = 30;

/// Provedores (medicos) retornados na tela de Resultados da busca.
const List<BuscaProvedorModel> provedoresBuscaMock = [
  BuscaProvedorModel(
    id: 'p1',
    name: 'Dra. Helena Marques',
    role: 'Ortopedista',
    address: 'Av. Santos Dumont, 1500 · Aldeota, Fortaleza',
    distanceKm: 2.4,
    rating: 4.9,
    reviews: 252,
    sponsored: true,
    telehealth: false,
    highlights: [
      'Aceita novos pacientes',
      'Muito recomendado',
      'Baixo tempo de espera',
    ],
    photo: 'https://randomuser.me/api/portraits/women/68.jpg',
    availability: [
      DisponibilidadeDiaModel(label: '8 Fev', count: 0),
      DisponibilidadeDiaModel(label: '9 Fev', count: 6),
      DisponibilidadeDiaModel(label: '10–11 Fev', count: 0),
      DisponibilidadeDiaModel(label: '12 Fev', count: 2),
    ],
  ),
  BuscaProvedorModel(
    id: 'p2',
    name: 'Dr. Bruno Aragão',
    role: 'Medicina Esportiva',
    address: 'R. Barbosa de Freitas, 900 · Meireles, Fortaleza',
    distanceKm: 3.1,
    rating: 5.0,
    reviews: 112,
    telehealth: true,
    highlights: [
      'Aceita novos pacientes',
      'Atende por vídeo',
      'Muito recomendado',
    ],
    photo: 'https://randomuser.me/api/portraits/men/75.jpg',
    availability: [
      DisponibilidadeDiaModel(label: '8 Fev', count: 5),
      DisponibilidadeDiaModel(label: '9–11 Fev', count: 0),
      DisponibilidadeDiaModel(label: '12 Fev', count: 4),
      DisponibilidadeDiaModel(label: '13 Fev', count: 5),
    ],
  ),
  BuscaProvedorModel(
    id: 'p3',
    name: 'Dr. Diego Macêdo',
    role: 'Ortopedista',
    address: 'Av. Dom Luís, 300 · Aldeota, Fortaleza',
    distanceKm: 4.8,
    rating: 5.0,
    reviews: 47,
    telehealth: false,
    highlights: [
      'Aceita novos pacientes',
      'Muito recomendado',
      'Baixo tempo de espera',
    ],
    photo: 'https://randomuser.me/api/portraits/men/32.jpg',
    availability: [
      DisponibilidadeDiaModel(label: '8 Fev', count: 3),
      DisponibilidadeDiaModel(label: '9 Fev', count: 2),
      DisponibilidadeDiaModel(label: '10 Fev', count: 0),
      DisponibilidadeDiaModel(label: '11 Fev', count: 4),
    ],
  ),
  BuscaProvedorModel(
    id: 'p4',
    name: 'Dra. Camila Souza',
    role: 'Fisioterapeuta',
    address: 'R. Monsenhor Bruno, 1200 · Meireles, Fortaleza',
    distanceKm: 5.2,
    rating: 4.8,
    reviews: 189,
    telehealth: true,
    highlights: ['Aceita novos pacientes', 'Atende por vídeo'],
    photo: 'https://randomuser.me/api/portraits/women/44.jpg',
    availability: [
      DisponibilidadeDiaModel(label: '8 Fev', count: 0),
      DisponibilidadeDiaModel(label: '9 Fev', count: 8),
      DisponibilidadeDiaModel(label: '10 Fev', count: 3),
      DisponibilidadeDiaModel(label: '11 Fev', count: 0),
    ],
  ),
  BuscaProvedorModel(
    id: 'p5',
    name: 'Dr. Rafael Tavares',
    role: 'Ortopedista',
    address: 'Av. Washington Soares, 800 · Edson Queiroz, Fortaleza',
    distanceKm: 7.6,
    rating: 4.7,
    reviews: 76,
    telehealth: false,
    highlights: ['Aceita novos pacientes', 'Baixo tempo de espera'],
    photo: 'https://randomuser.me/api/portraits/men/52.jpg',
    availability: [
      DisponibilidadeDiaModel(label: '8 Fev', count: 2),
      DisponibilidadeDiaModel(label: '9 Fev', count: 0),
      DisponibilidadeDiaModel(label: '10 Fev', count: 5),
      DisponibilidadeDiaModel(label: '11 Fev', count: 1),
    ],
  ),
];
