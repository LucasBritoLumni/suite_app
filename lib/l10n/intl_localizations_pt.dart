// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'intl_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Suite - Jogos de cartas';

  @override
  String get appVersion => '1.0.0';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Excluir';

  @override
  String get loading => 'Carregando...';

  @override
  String get error => 'Erro';

  @override
  String get success => 'Sucesso';

  @override
  String get addAllInformation => 'Adicione todas as informações';

  @override
  String get euNunca => 'Eu nunca:';

  @override
  String get app14 => 'Suite - Jogos de cartas';

  @override
  String get app69 => 'App 69';

  @override
  String get app51 => 'App 51';

  @override
  String get suiteGames => 'Suite - Jogos de Cartas';

  @override
  String get onboardingWelcomeTitle => 'Bem-vindo ao Suite';

  @override
  String get onboardingWelcomeDescription =>
      'Descubra uma nova forma de se conectar através dos jogos de cartas mais divertidos e interativos.';

  @override
  String get onboardingSecondTitle => 'Jogos para Todos';

  @override
  String get onboardingSecondDescription =>
      'Desde jogos para casais até festas com amigos, temos o jogo perfeito para cada ocasião.';

  @override
  String get onboardingThirdTitle => 'Momentos Especiais';

  @override
  String get onboardingThirdDescription =>
      'Crie memórias inesquecíveis com nossos jogos que promovem conexão e diversão.';

  @override
  String get onboardingFourthTitle => 'Apoio Completo';

  @override
  String get onboardingFourthDescription =>
      'Oferecemos suporte emocional e espiritual para tornar sua experiência ainda mais especial.';

  @override
  String get onboardingFifthTitle => 'Uma Jornada Completa';

  @override
  String get onboardingFifthDescription =>
      'Comece sua jornada agora e descubra um mundo de possibilidades através dos nossos jogos.';

  @override
  String get hello => 'Olá';

  @override
  String greeting(String name) {
    return 'Bem-vindo, $name!';
  }

  @override
  String welcome(String appName) {
    return 'Bem-vindo ao $appName';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
      zero: 'Nenhum item',
    );
    return '$_temp0';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appName => 'Suite - Jogos de cartas';

  @override
  String get appVersion => '1.0.0';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Excluir';

  @override
  String get loading => 'Carregando...';

  @override
  String get error => 'Erro';

  @override
  String get success => 'Sucesso';

  @override
  String get addAllInformation => 'Adicione todas as informações';

  @override
  String get euNunca => 'Eu nunca:';

  @override
  String get app14 => 'Suite 14';

  @override
  String get app69 => 'Suite 69';

  @override
  String get app51 => 'Suite 51';

  @override
  String get suiteGames => 'Suite - Jogos de cartas';

  @override
  String get onboardingWelcomeTitle => 'Bem-vindo ao Suite';

  @override
  String get onboardingWelcomeDescription =>
      'Descubra uma nova forma de se conectar através dos jogos de cartas mais divertidos e interativos.';

  @override
  String get onboardingSecondTitle => 'Jogos para Todos';

  @override
  String get onboardingSecondDescription =>
      'Desde jogos para casais até festas com amigos, temos o jogo perfeito para cada ocasião.';

  @override
  String get onboardingThirdTitle => 'Momentos Especiais';

  @override
  String get onboardingThirdDescription =>
      'Crie memórias inesquecíveis com nossos jogos que promovem conexão e diversão.';

  @override
  String get onboardingFourthTitle => 'Apoio Completo';

  @override
  String get onboardingFourthDescription =>
      'Oferecemos suporte emocional e espiritual para tornar sua experiência ainda mais especial.';

  @override
  String get onboardingFifthTitle => 'Uma Jornada Completa';

  @override
  String get onboardingFifthDescription =>
      'Comece sua jornada agora e descubra um mundo de possibilidades através dos nossos jogos.';

  @override
  String get hello => 'Olá';

  @override
  String greeting(String name) {
    return 'Bem-vindo, $name!';
  }

  @override
  String welcome(String appName) {
    return 'Bem-vindo ao $appName';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
      zero: 'Nenhum item',
    );
    return '$_temp0';
  }
}
