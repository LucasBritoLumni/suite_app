import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/components/appbar/appbar.dart';
import 'package:suite14/core/components/banners/banners.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/model/games_type_model.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';

import '../controller/home_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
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
    return GetBuilder<HomeController>(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppAppBar.appBarBackWithAccount(
            onTap: () {
              Get.offAndToNamed(AppRoutes.modalities);
            },
          ),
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
                                    padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 24.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        // Ícone de jogos
                                        const SizedBox(height: 20),
                                        AppText.title(
                                          text: 'Escolha seus Jogos',
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Selecione os tipos de jogos que você gostaria de jogar',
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
                            if (Get.find<MainController>().user.plan == "FREE")
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 10,
                              ),
                              sliver: SliverToBoxAdapter(
                                child: AppBannerPayment.premium(),
                              ),
                            ),

                            // Lista de jogos
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              sliver: SliverList(
                                delegate: SliverChildBuilderDelegate((
                                  context,
                                  index,
                                ) {
                                  final model = controller.listGames[index];
                                  return _buildModernGameCard(
                                    model: model,
                                    index: index,
                                    onTap: () async {
                                      await controller.selectedGamesType(
                                        model.id,
                                      );
                                      controller.createPartida();
                                    },
                                  );
                                }, childCount: controller.listGames.length),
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

  Widget _buildModernGameCard({
    required GamesTypeModel model,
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
            child: Stack(
              children: [
                Opacity(
                  opacity: model.status == "Em Breve" ? 0.5 : 1,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppThemes.bgCard,
                          AppThemes.bgCard.withOpacity(0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(9),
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
                          ),
                          child: Row(
                            children: [
                              // Imagem do jogo
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.2),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: _buildGameImage(model.imagem),
                                ),
                              ),

                              const SizedBox(width: 20),

                              // Informações do jogo
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Título
                                    Text(
                                      model.nome,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    const SizedBox(height: 8),

                                    // Descrição
                                    Text(
                                      model.descricao,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white.withOpacity(0.7),
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    const SizedBox(height: 12),
                                  ],
                                ),
                              ),

                              // Ícone de seta
                              const Icon(
                                Icons.arrow_forward_ios,
                                color: AppThemes.primaryRegular,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Status do jogo (se houver)
                if (model.status.isNotEmpty)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5, right: 5),
                      child: AppText.title(
                        text: model.status,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppThemes.primaryRegular,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGameImage(String imageUrl) {
    final processedUrl = imageUrl.contains('/no-photo-jogos.jpg')
        ? 'assets/images/logo.png' // Fallback para imagem local
        : imageUrl.replaceAll(
            'https://suite14.app.br/',
            'https://suite.app.br/api/',
          );

    if (processedUrl.startsWith('assets/')) {
      return Image.asset(
        processedUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: AppThemes.bgCard,
            child: Icon(
              Icons.games,
              color: Colors.white.withOpacity(0.5),
              size: 40,
            ),
          );
        },
      );
    } else {
      return Image.network(
        processedUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: AppThemes.bgCard,
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                    : null,
                color: AppThemes.primaryDark,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: AppThemes.bgCard,
            child: Icon(
              Icons.games,
              color: Colors.white.withOpacity(0.5),
              size: 40,
            ),
          );
        },
      );
    }
  }
}
