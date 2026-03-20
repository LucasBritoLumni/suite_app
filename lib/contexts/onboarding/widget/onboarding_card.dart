import 'package:flutter/material.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/constants.dart';
import 'dart:ui';
import '../model/onboarding_item_model.dart';

/// Widget que representa cada card do onboarding
class OnboardingCard extends StatefulWidget {
  final OnboardingItemModel item;
  final bool isActive;

  const OnboardingCard({
    super.key,
    required this.item,
    required this.isActive,
  });

  @override
  State<OnboardingCard> createState() => _OnboardingCardState();
}

class _OnboardingCardState extends State<OnboardingCard>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _floatingController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _floatingAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();

    // Sempre mostrar o conteúdo inicialmente
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _animationController.forward();

        // Se está ativo, iniciar floating após delay
        if (widget.isActive) {
          Future.delayed(const Duration(milliseconds: 800), () {
            if (mounted) {
              _floatingController.repeat(reverse: true);
            }
          });
        }
      }
    });
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Controller para animação de floating contínuo
    _floatingController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutBack),
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOutBack),
    ));

    // Animação de floating suave - mais sutil para layout padrão
    _floatingAnimation = Tween<double>(
      begin: widget.item.hasFloatingAnimation ? -10.0 : -5.0,
      end: widget.item.hasFloatingAnimation ? 10.0 : 5.0,
    ).animate(CurvedAnimation(
      parent: _floatingController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void didUpdateWidget(OnboardingCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isActive && !oldWidget.isActive) {
      // Garantir que o conteúdo está visível
      if (_animationController.status != AnimationStatus.completed) {
        _animationController.forward();
      }

      // Inicia o floating quando se torna ativo
      Future.delayed(const Duration(milliseconds: 800), () {
        if (mounted) {
          _floatingController.repeat(reverse: true);
        }
      });
    } else if (!widget.isActive && oldWidget.isActive) {
      // Para o floating, mas mantém o conteúdo visível
      _floatingController.reset();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _floatingController.dispose();
    super.dispose();
  }

  /// Configurações responsivas baseadas no tamanho da tela
  ResponsiveConfig _getResponsiveConfig() {
    final size = MediaQuery.of(context).size;
    final screenHeight = size.height;


    // iPhone 8: 667x375, iPhone SE: 568x320, iPhone 14 Pro Max: 932x430
    if (screenHeight <= 670) {
      // Telas pequenas (iPhone 8, SE, etc.)
      return ResponsiveConfig(
        titleFontSize: 28,
        descriptionFontSize: 14,
        imageMaxSize: 280,
        titleBottomSpacing: 16,
        contentHorizontalPadding: 20,
        topSpacing: 20,
        flexTitle: 2,
        flexImage: 4,
      );
    } else if (screenHeight <= 800) {
      // Telas médias (iPhone 12, 13, etc.)
      return ResponsiveConfig(
        titleFontSize: 35,
        descriptionFontSize: 16,
        imageMaxSize: 320,
        titleBottomSpacing: 20,
        contentHorizontalPadding: 24,
        topSpacing: 30,
        flexTitle: 2,
        flexImage: 4,
      );
    } else {
      // Telas grandes (iPhone Pro Max, tablets, etc.)
      return ResponsiveConfig(
        titleFontSize: 41,
        descriptionFontSize: 18,
        imageMaxSize: 380,
        titleBottomSpacing: 24,
        contentHorizontalPadding: AppConstants.largePadding,
        topSpacing: 40,
        flexTitle: 2,
        flexImage: 3,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Background artístico com manchas borradas
          _buildArtisticBackground(),

          // Conteúdo principal
          _buildMainContent(),
        ],
      ),
    );
  }

  /// Constrói o background artístico com manchas coloridas borradas
  Widget _buildArtisticBackground() {
    return Stack(
      children: [
        // Base branca
        Container(
          width: double.infinity,
          height: double.infinity,
          color: AppThemes.bgPrimary,
        ),

        // Manchas de cor animadas baseadas no índice da página
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Stack(
              children: _buildColorBlobs(),
            );
          },
        ),

        // BackdropFilter para criar o efeito blur
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 80.0, sigmaY: 80.0),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.transparent,
          ),
        ),

        // Overlay sutil para suavizar ainda mais
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppThemes.dark.withOpacity(0.2),
                AppThemes.dark.withOpacity(0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Cria as manchas de cor com variações baseadas na página atual
  List<Widget> _buildColorBlobs() {
    // Obtém o índice da página atual baseado no título

    final animationValue = _animationController.value;

    // Base comum de manchas com animação sutil
    List<Widget> blobs = [
      // Mancha amarelo pastel - superior esquerda
      Positioned(
        top: (-50) + (animationValue * 5),
        left: (-80) + (animationValue * 8),
        child: Transform.scale(
          scale: 0.8 + (animationValue * 0.2),
          child: Opacity(
            opacity: (0.7) * _fadeAnimation.value,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: AppThemes.primaryDark.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),

      // Mancha menta - superior direita
      Positioned(
        top: (80) - (animationValue * 3),
        right: (-80) + (animationValue * 6),
        child: Transform.scale(
          scale: 0.7 + (animationValue * 0.3),
          child: Opacity(
            opacity: (0.8) * _fadeAnimation.value,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppThemes.primaryDark.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),

      // Mancha rosa pastel - inferior esquerda
      Positioned(
        bottom: (150) + (animationValue * 7),
        left: (-70) + (animationValue * 3),
        child: Transform.scale(
          scale: 0.7 + (animationValue * 0.3),
          child: Opacity(
            opacity: (0.8) * _fadeAnimation.value,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: AppThemes.primaryDark.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),

      // Mancha lilás - inferior direita
      Positioned(
        bottom: (-20) - (animationValue * 4),
        right: (-90) - (animationValue * 5),
        child: Transform.scale(
          scale: 0.85 + (animationValue * 0.15),
          child: Opacity(
            opacity: (0.6) * _fadeAnimation.value,
            child: Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                color: AppThemes.primaryDark.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    ];

    return blobs;
  }

  /// Constrói o conteúdo principal
  Widget _buildMainContent() {
    final config = _getResponsiveConfig();

    return Column(
      children: [
        // Espaço para o indicador de progresso
        const SizedBox(height: 50),

        // Conteúdo baseado no layout específico
        Expanded(
          child:  _buildFloatingLayout(config)
              ,
        ),
      ],
    );
  }

  /// Layout padrão (título, descrição, imagem na bottom)
  // Widget _buildStandardLayout(ResponsiveConfig config) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.center,
  //     children: [
  //       // Conteúdo superior (título e descrição) com padding lateral
  //       Expanded(
  //         flex: config.flexTitle,
  //         child: Padding(
  //           padding: EdgeInsets.symmetric(
  //             horizontal: config.contentHorizontalPadding,
  //           ),
  //           child: Column(
  //             children: [
               
  //               const SizedBox(height: 80),

  //               // Título animado
  //               SlideTransition(
  //                 position: _slideAnimation,
  //                 child: FadeTransition(
  //                   opacity: _fadeAnimation,
  //                   child: AppText.title(
  //                     text: widget.item.title,
  //                     textAlign: TextAlign.center,
  //                     color: AppThemes.textPrimary,
  //                     fontSize: 21,
  //                   ),
  //                 ),
  //               ),

  //               const SizedBox(height: 9),

  //               // Descrição animada
  //               SlideTransition(
  //                 position: _slideAnimation,
  //                 child: FadeTransition(
  //                   opacity: _fadeAnimation,
  //                   child: AppText.description(
  //                     text: widget.item.description,
  //                     textAlign: TextAlign.center,
  //                     color: AppThemes.white,
  //                     fontSize: 18,
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       ),

  //       // Imagem que encosta na bottom e nas laterais (sem padding)
  //       Expanded(
  //         flex: config.flexImage,
  //         child: SizedBox(
  //           width: double.infinity,
  //           child: AnimatedBuilder(
  //             animation:
  //                 Listenable.merge([_animationController, _floatingController]),
  //             builder: (context, child) {
  //               return Transform.translate(
  //                 offset: Offset(0, _floatingAnimation.value),
  //                 child: ScaleTransition(
  //                   scale: _scaleAnimation,
  //                   child: FadeTransition(
  //                     opacity: _fadeAnimation,
  //                     child: Image.asset(
  //                       widget.item.imagePath,
  //                       fit: BoxFit.fill,
  //                     ),
  //                   ),
  //                 ),
  //               );
  //             },
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  /// Layout floating (imagem no centro)
  Widget _buildFloatingLayout(ResponsiveConfig config) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: config.contentHorizontalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),

          // Imagem principal com animação floating
          _buildFloatingImage(config),

          SizedBox(height: config.titleBottomSpacing + 10),

          // Título animado
          SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: AppText.title(
                text: widget.item.title,
                textAlign: TextAlign.center,
                color: AppThemes.textPrimary,
                fontSize: 18,
              ),
            ),
          ),

          SizedBox(height: config.titleBottomSpacing),

          // Descrição animada
          SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: AppText.title(
                text: widget.item.description,
                textAlign: TextAlign.center,
                color: AppThemes.bgRaspadinha,
           fontSize: 16
              ),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }


  /// Constrói a imagem com animação floating
  Widget _buildFloatingImage(ResponsiveConfig config) {
    return AnimatedBuilder(
      animation: Listenable.merge([_animationController, _floatingController]),
      builder: (context, child) {
        // Animação de floating contínuo (sobe e desce suavemente)
        final floatingOffset = Offset(0, _floatingAnimation.value);

        return Transform.translate(
          offset: floatingOffset,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: config.imageMaxSize,
                  maxHeight: config.imageMaxSize,
                ),
                child: Image.asset(
                  widget.item.imagePath,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Configuração responsiva para diferentes tamanhos de tela
class ResponsiveConfig {
  final double titleFontSize;
  final double descriptionFontSize;
  final double imageMaxSize;
  final double titleBottomSpacing;
  final double contentHorizontalPadding;
  final double topSpacing;
  final int flexTitle;
  final int flexImage;

  ResponsiveConfig({
    required this.titleFontSize,
    required this.descriptionFontSize,
    required this.imageMaxSize,
    required this.titleBottomSpacing,
    required this.contentHorizontalPadding,
    required this.topSpacing,
    required this.flexTitle,
    required this.flexImage,
  });
}
