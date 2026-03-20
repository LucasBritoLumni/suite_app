import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/players/controller/player_controller.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/appbar/appbar.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/snackbar/snackbar.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class PlayersPage extends StatefulWidget {
  const PlayersPage({super.key});

  @override
  State<PlayersPage> createState() => _PlayersPageState();
}

class _PlayersPageState extends State<PlayersPage>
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
    return GetBuilder<PlayerController>(
      init: PlayerController(),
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
                                        padding: const EdgeInsets.all(24.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                           
                                            const SizedBox(height: 20),
                                            AppText.title(
                                              text: 'Adicione seus Jogadores',
                                              fontSize: 28,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              'Adicione quantos jogadores você quiser',
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.white
                                                    .withValues(alpha: 0.8),
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                // Conteúdo principal
                                SliverToBoxAdapter(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                    ),
                                    child: controller.listPlayers.isEmpty
                                        ? _buildEmptyState(controller)
                                        : _buildPlayersList(controller),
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
                                      AppThemes.bgPrimary.withValues(alpha: 0.0),
                                      AppThemes.bgPrimary,
                                      AppThemes.bgPrimary,
                                    ],
                                  ),
                                ),
                                child: AppButtons.suiteButtonWithLoadingAndDisable(
                                  isLoading: controller.isLoadingButton,
                                  enable: controller.listPlayers.length >= 2,
                                  context: context,
                                  title: 'Continuar',
                                  onTap: () {
                                    if (controller.listPlayers.length < 2) {
                                      AppSnackBar.warning(
                                        messageText:
                                            'ADICIONE PELO MENOS 2 JOGADORES',
                                      );
                                    } else {
                                      controller.goToPage();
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

  Widget _buildEmptyState(PlayerController controller) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (0.2 * value),
          child: Opacity(
            opacity: value,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 40),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppThemes.bgCard,
                    AppThemes.bgCard.withValues(alpha: 0.8),
                  ],
                ),
                borderRadius: const BorderRadius.all(Radius.circular(24)),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Ícone de jogador vazio
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppThemes.primaryDark.withValues(alpha: 0.1),
                      borderRadius: const BorderRadius.all(Radius.circular(20)),
                    ),
                    child: const Icon(
                      FontAwesomeIcons.userPlus,
                      color: AppThemes.primaryRegular,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppText.title(
                    text: 'Nenhum jogador adicionado!',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Comece adicionando o primeiro jogador para começar a jogar',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: AppButtons.suiteButton(
                      context: context,
                      title: 'Adicionar Jogador',
                      onTap: () => _showAddPlayerDialog(controller),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlayersList(PlayerController controller) {
    return Column(
      children: [
        // Lista de jogadores
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.listPlayers.length,
          itemBuilder: (context, index) {
            return _buildPlayerCard(
              controller: controller,
              player: controller.listPlayers[index],
              index: index,
            );
          },
        ),

        const SizedBox(height: 24),

        // Botão para adicionar mais jogadores
        SizedBox(
          width: double.infinity,
          child: AppButtons.suiteButton(
            context: context,
            title: 'Adicionar mais jogadores',
            onTap: () => _showAddPlayerDialog(controller),
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerCard({
    required PlayerController controller,
    required Map<dynamic, dynamic> player,
    required int index,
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
                borderRadius: const BorderRadius.all(Radius.circular(20)),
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
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      children: [
                        // Avatar do jogador
                        Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppThemes.primaryDark,
                                AppThemes.primaryRegular,
                              ],
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            FontAwesomeIcons.gamepad,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Nome do jogador
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Jogador ${index + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.6),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                player['jogador'],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),

                        // Botão de remover
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            borderRadius: const BorderRadius.all(Radius.circular(12)),
                          ),
                          child: IconButton(
                            onPressed: () {
                              controller.removePlayer(player);
                            },
                            icon: Icon(
                              FontAwesomeIcons.trash,
                              size: 18,
                              color: Colors.red.withValues(alpha: 0.8),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      ],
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

  void _showAddPlayerDialog(PlayerController controller) {
    AppAlertsDialog.addPlayer(
      generSelected: controller.gener,
      context: context,
      isLoading: controller.isLoadingButtonCreate,
      onTap1: () {
        controller.setGener(1);
      },
      onTap2: () {
        controller.setGener(2);
      },
      onTap: () {
        controller.setPlayer();
      },
      playerExist: false,
      onTapClose: () {
        Get.close(0);
        controller.clearText();
      },
      textEditingController: controller.textEditingController,
    );
  }
}
