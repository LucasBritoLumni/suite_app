import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/modalities/model/modality_model.dart';
import 'package:suite14/contexts/modalities/controller/modalities_controller.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/enuns.dart';

class ModalitiesPage extends StatefulWidget {
  const ModalitiesPage({super.key});

  @override
  State<ModalitiesPage> createState() => _ModalitiesPageState();
}

class _ModalitiesPageState extends State<ModalitiesPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
        );

    // Inicia animações
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _slideController.forward();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ModalitiesController>(
      init: ModalitiesController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppThemes.bgPrimary,
          body: controller.isLoading
              ? AppLoading.widgetWithLoading()
              : SafeArea(
                  child: AnimatedBuilder(
                    animation: Listenable.merge([
                      _fadeController,
                      _slideController,
                    ]),
                    builder: (context, child) {
                      return Container(
                        constraints: const BoxConstraints(maxWidth: 600),
                        child: CustomScrollView(
                          slivers: [
                            // Header moderno
                            SliverToBoxAdapter(
                              child: FadeTransition(
                                opacity: _fadeAnimation,
                                child: SlideTransition(
                                  position: _slideAnimation,
                                  child: Container(
                                    padding: const EdgeInsets.all(24.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // Logo ou ícone
                                        // AppLogo.logoAppHeart(),
                                        const SizedBox(height: 20),
                                        AppText.title(
                                          text: 'Escolha seu Jogo',
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Selecione uma modalidade para começar a jogar',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white.withOpacity(
                                              0.8,
                                            ),
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Grid de modalidades
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              sliver: SliverGrid(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 1,
                                      childAspectRatio: 1.3,
                                      crossAxisSpacing: 16,
                                      mainAxisSpacing: 16,
                                    ),
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    final model =
                                        controller.listModelities[index];
                                    return _buildModernCard(
                                      model: model,
                                      index: index,
                                      onTap: () =>
                                          controller.goToHome(key: model.key),
                                    );
                                  },
                                  childCount: controller.listModelities.length,
                                ),
                              ),
                            ),

                            // Espaço extra no final
                            const SliverToBoxAdapter(
                              child: SizedBox(height: 32),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
        );
      },
    );
  }

  Widget _buildModernCard({
    required ModalityModel model,
    required int index,
    required VoidCallback onTap,
  }) {
    final animationDelay = index * 100;

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 600 + animationDelay),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (0.2 * value),
          child: Opacity(
            opacity: value,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppThemes.bgCard,
                      AppThemes.bgCard.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                    BoxShadow(
                      color: AppThemes.primaryDark.withOpacity(0.1),
                      blurRadius: 20,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: onTap,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ) ,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Ícone do jogo
                          _getGameIcon(model.suiteGame),

                          const SizedBox(height: 16),

                          // Título
                          Text(
                            model.title.replaceAll('<br/>', '\n'),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const SizedBox(height: 8),

                          // Descrição
                          Text(
                            model.description,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white.withOpacity(0.7),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const SizedBox(height: 12),

                          // Botão de ação
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppThemes.primaryRegular,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: AppText.title(
                                text: 'Jogar',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppThemes.primaryRegular,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _getGameIcon(SuiteGame game) {
    String logoGame = '';

    switch (game) {
      case SuiteGame.todos:
        logoGame = 'assets/images/logo.png';
        break;
      case SuiteGame.casais:
        logoGame = 'assets/images/logo.png';
        break;
      case SuiteGame.bebidas:
        logoGame = 'assets/images/logo-51.png';
        break;
      case SuiteGame.km:
        logoGame = 'assets/images/logo.png';
        break;
    }

    return SizedBox(
      width: 60,
      height: 60,
      child: Image.asset(logoGame),
    );
  }
}
