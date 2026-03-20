import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/categories/controller/categories_controller.dart';
import 'package:suite14/core/components/appbar/appbar.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/model/categories_model.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage>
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
    return GetBuilder<CategoriesController>(
      init: CategoriesController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppAppBar.appBarBackWithAccount(
            onTap: () {
              Get.back();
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
                        child: Stack(
                          children: [
                            CustomScrollView(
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
                                            const SizedBox(height: 20),
                                            AppText.title(
                                              text:
                                                  controller
                                                      .listCategories
                                                      .isEmpty
                                                  ? 'Em Desenvolvimento'
                                                  : 'Escolha suas Categorias',
                                              fontSize: 28,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              controller.listCategories.isEmpty
                                                  ? 'Estamos adicionando novos jogos, volte em breve!'
                                                  : 'Selecione quantas categorias quiser',
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.white.withValues(
                                                  alpha: 0.8,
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

                                // Lista de categorias
                                SliverPadding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  sliver: SliverList(
                                    delegate: SliverChildBuilderDelegate(
                                      (context, index) {
                                        final model =
                                            controller.listCategories[index];
                                        return _buildModernCategoryCard(
                                          model: model,
                                          index: index,
                                          isSelected: controller
                                              .listIdsSelecteds
                                              .contains(model.id),
                                          userPremium:
                                              controller.userPlan != "FREE",
                                          onTap: () {
                                            if (model.premium == true &&
                                                controller.userPlan ==
                                                    "FREE") {
                                              Get.toNamed(AppRoutes.paymentSubscriptionPage);
                                            } else {
                                              controller.selectedGamesType(
                                                model.id,
                                              );
                                            }
                                          },
                                        );
                                      },
                                      childCount:
                                          controller.listCategories.length,
                                    ),
                                  ),
                                ),

                                // Espaço extra no final
                                const SliverToBoxAdapter(
                                  child: SizedBox(height: 100),
                                ),
                              ],
                            ),

                            // Botão flutuante
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(24.0),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      AppThemes.bgPrimary.withValues(
                                        alpha: 0.0,
                                      ),
                                      AppThemes.bgPrimary,
                                      AppThemes.bgPrimary,
                                    ],
                                  ),
                                ),
                                child:
                                    AppButtons.suiteButtonWithLoadingAndDisable(
                                      isLoading: controller.isLoadingButton,
                                      enable: controller
                                          .listIdsSelecteds
                                          .isNotEmpty,
                                      context: context,
                                      title: 'Continuar',
                                      onTap: () {
                                        if (controller
                                            .listIdsSelecteds
                                            .isNotEmpty) {
                                          controller.registerCategories();
                                        }
                                      },
                                    ),
                              ),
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

  Widget _buildModernCategoryCard({
    required CategoriesModel model,
    required int index,
    required bool isSelected,
    required bool userPremium,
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
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppThemes.bgCard,
                    AppThemes.bgCard.withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? AppThemes.primaryRegular
                      : Colors.transparent,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                  BoxShadow(
                    color: AppThemes.primaryDark.withValues(alpha: 0.1),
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
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Row(
                          children: [
                            // Informações da categoria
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
                                      color: Colors.white.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                  const SizedBox(height: 12),
                                ],
                              ),
                            ),

                            // Checkbox personalizado
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppThemes.primaryRegular
                                    : Colors.transparent,
                                border: Border.all(
                                  color: isSelected
                                      ? AppThemes.primaryRegular
                                      : Colors.white.withValues(alpha: 0.3),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: isSelected
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 16,
                                    )
                                  : null,
                            ),
                          ],
                        ),
                      ),

                      // Badge Premium
                      if (model.premium && !userPremium)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: const BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'VIP',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),

                      // Status da categoria
                      if (model.status != 'Disponível')
                        Positioned(
                          bottom: 0,
                          left: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: const BoxDecoration(
                              color: AppThemes.primaryRegular,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(20),
                                bottomLeft: Radius.circular(20),
                              ),
                            ),
                            child: Text(
                              model.status,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                      // Quantidade
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                         decoration: const BoxDecoration(
                              color: AppThemes.primaryRegular,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20),
                                bottomRight: Radius.circular(20),
                              ),
                            ),
                        child: AppText.title(
                          text: '${model.quantidade} jogos',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppThemes.bgPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }


}
