import '../../features/core/busca/helpers/busca_model.dart';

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

/// Profissionais retornados na tela de Resultados da busca.
const List<ResultadoBuscaModel> provedoresBuscaMock = [
  ResultadoBuscaModel(
    id: 'p1',
    nome: 'Dra. Helena Marques',
    especialidade: 'Ortopedista',
    endereco: 'Av. Santos Dumont, 1500 · Aldeota, Fortaleza',
    distancia_km: 2.4,
    nota: 4.9,
    total_avaliacoes: 252,
    patrocinado: true,
    telemedicina: false,
    destaques: [
      'Aceita novos pacientes',
      'Muito recomendado',
      'Baixo tempo de espera',
    ],
    foto: 'https://randomuser.me/api/portraits/women/68.jpg',
    disponibilidade: [
      DisponibilidadeDiaModel(label: '8 Fev', total: 0),
      DisponibilidadeDiaModel(label: '9 Fev', total: 6),
      DisponibilidadeDiaModel(label: '10–11 Fev', total: 0),
      DisponibilidadeDiaModel(label: '12 Fev', total: 2),
    ],
  ),
  ResultadoBuscaModel(
    id: 'p2',
    nome: 'Dr. Bruno Aragão',
    especialidade: 'Medicina Esportiva',
    endereco: 'R. Barbosa de Freitas, 900 · Meireles, Fortaleza',
    distancia_km: 3.1,
    nota: 5.0,
    total_avaliacoes: 112,
    telemedicina: true,
    destaques: [
      'Aceita novos pacientes',
      'Atende por vídeo',
      'Muito recomendado',
    ],
    foto: 'https://randomuser.me/api/portraits/men/75.jpg',
    disponibilidade: [
      DisponibilidadeDiaModel(label: '8 Fev', total: 5),
      DisponibilidadeDiaModel(label: '9–11 Fev', total: 0),
      DisponibilidadeDiaModel(label: '12 Fev', total: 4),
      DisponibilidadeDiaModel(label: '13 Fev', total: 5),
    ],
  ),
  ResultadoBuscaModel(
    id: 'p3',
    nome: 'Dr. Diego Macêdo',
    especialidade: 'Ortopedista',
    endereco: 'Av. Dom Luís, 300 · Aldeota, Fortaleza',
    distancia_km: 4.8,
    nota: 5.0,
    total_avaliacoes: 47,
    telemedicina: false,
    destaques: [
      'Aceita novos pacientes',
      'Muito recomendado',
      'Baixo tempo de espera',
    ],
    foto: 'https://randomuser.me/api/portraits/men/32.jpg',
    disponibilidade: [
      DisponibilidadeDiaModel(label: '8 Fev', total: 3),
      DisponibilidadeDiaModel(label: '9 Fev', total: 2),
      DisponibilidadeDiaModel(label: '10 Fev', total: 0),
      DisponibilidadeDiaModel(label: '11 Fev', total: 4),
    ],
  ),
  ResultadoBuscaModel(
    id: 'p4',
    nome: 'Dra. Camila Souza',
    especialidade: 'Fisioterapeuta',
    endereco: 'R. Monsenhor Bruno, 1200 · Meireles, Fortaleza',
    distancia_km: 5.2,
    nota: 4.8,
    total_avaliacoes: 189,
    telemedicina: true,
    destaques: ['Aceita novos pacientes', 'Atende por vídeo'],
    foto: 'https://randomuser.me/api/portraits/women/44.jpg',
    disponibilidade: [
      DisponibilidadeDiaModel(label: '8 Fev', total: 0),
      DisponibilidadeDiaModel(label: '9 Fev', total: 8),
      DisponibilidadeDiaModel(label: '10 Fev', total: 3),
      DisponibilidadeDiaModel(label: '11 Fev', total: 0),
    ],
  ),
  ResultadoBuscaModel(
    id: 'p5',
    nome: 'Dr. Rafael Tavares',
    especialidade: 'Ortopedista',
    endereco: 'Av. Washington Soares, 800 · Edson Queiroz, Fortaleza',
    distancia_km: 7.6,
    nota: 4.7,
    total_avaliacoes: 76,
    telemedicina: false,
    destaques: ['Aceita novos pacientes', 'Baixo tempo de espera'],
    foto: 'https://randomuser.me/api/portraits/men/52.jpg',
    disponibilidade: [
      DisponibilidadeDiaModel(label: '8 Fev', total: 2),
      DisponibilidadeDiaModel(label: '9 Fev', total: 0),
      DisponibilidadeDiaModel(label: '10 Fev', total: 5),
      DisponibilidadeDiaModel(label: '11 Fev', total: 1),
    ],
  ),
];
