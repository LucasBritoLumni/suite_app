/// Modelo que representa um item do onboarding
class OnboardingItemModel {
  final String title;
  final String description;
  final String imagePath;
  final bool hasFlowers;
  final bool hasFloatingAnimation;

  const OnboardingItemModel({
    required this.title,
    required this.description,
    required this.imagePath,
    this.hasFlowers = false,
    this.hasFloatingAnimation = false,
  });
}

/// Lista com todos os itens do onboarding
class OnboardingData {
  static const List<OnboardingItemModel> items = [
    // Tela 1 - Boas-vindas
    OnboardingItemModel(
      title: 'Bem-vindo o Jogo Começa Aqui',
      description: 'Escolha entre jogos picantes para casais ou desafios hilários para amigos. É só entrar na suíte certa!',
      imagePath: 'assets/images/onboarding/onboarding1.png',
      hasFlowers: true,
    ),

    // Tela 2 
    OnboardingItemModel(
      title: 'Suite 14: Para Casais que Querem Mais',
      description: 'Entre no clima da paixão com raspadinhas, cartas e roletas sensuais. Explore categorias como “Raspadinha do Amor” e “Vira Vira” para noites intensas e cheias de desejo.',
      imagePath: 'assets/images/heart.png',
      hasFloatingAnimation: true,
    ),

    // Tela 3 - Cuidados com o bebê
    OnboardingItemModel(
      title: ' Suite 51: Diversão Sem Filtro Entre Amigos',
      description: 'Prepare-se para dar risada, pagar mico e se divertir com “Eu Nunca”, “Faz ou Bebe” e muito mais. A festa começa aqui — é só dar o play!',
      imagePath: 'assets/images/logo-51.png',
      hasFlowers: true,
    ),

    // Tela 4 - Apoio emocional e espiritual
    OnboardingItemModel(
      title: 'Do Seu Jeito, No Seu Ritmo',
      description: 'Os jogos vão aumentando o ritimo com o passar do tempo, começando leve e indo para os mais intensos',
      imagePath: 'assets/images/onboarding/onboarding4.png',
      hasFloatingAnimation: true,
       hasFlowers: true,
    ),


  ];
}
