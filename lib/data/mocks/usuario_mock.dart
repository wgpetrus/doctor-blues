import '../../features/inner/config/helpers/config_model.dart';

/// Usuario logado no app (paciente) — mock estatico do prototipo.
const UsuarioModel usuarioMock = UsuarioModel(
  nome: 'Ana Maria Santos',
  email: 'ana.maria@email.com',
  telefone: '(85) 99812-4421',
  sexo: 'F',
  nascimento: '15/02/1995',
);

/// Textos legais/institucionais exibidos no Perfil.
const Map<String, TextoLegalModel> textosLegaisMock = {
  'termos': TextoLegalModel(
    titulo: 'Termos de uso',
    corpo:
        'Ao utilizar o aplicativo DoctorBlues, você concorda com os presentes termos. O uso do app é restrito a pacientes cadastrados. As informações de saúde inseridas são de responsabilidade do usuário. Reservamo-nos o direito de atualizar estes termos a qualquer momento, com aviso prévio pelo app.',
  ),
  'privacidade': TextoLegalModel(
    titulo: 'Política de privacidade',
    corpo:
        'Seus dados pessoais — nome, CPF, data de nascimento e telefone — são usados exclusivamente para gestão do seu prontuário e agendamentos. Não compartilhamos suas informações com terceiros sem consentimento explícito. Os dados são armazenados com criptografia e em conformidade com a LGPD (Lei nº 13.709/2018).',
  ),
  'sobre': TextoLegalModel(
    titulo: 'Sobre o DoctorBlues',
    corpo:
        'O DoctorBlues foi desenvolvido para facilitar o acesso dos pacientes a consultas, exames e cuidados de saúde. Versão 1.0.0 · © 2026 DoctorBlues. Todos os direitos reservados.',
  ),
};
