import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/suite_strings.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with TickerProviderStateMixin {
  // Múltiplos controllers para diferentes animações
  late AnimationController _mainController;
  late AnimationController _cardsController;
  late AnimationController _roletaController;
  late AnimationController _particlesController;
  
  // Animações principais
  late Animation<double> _logoRevealAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _textSlideAnimation;
  late Animation<double> _cardsSpreadAnimation;
  late Animation<double> _roletaRotation;
  late Animation<double> _particlesOpacity;
  late Animation<double> _typewriterAnimation;
  
  // Lista de cartas para animação de fundo
  final List<String> _cardImages = [
    'assets/images/baralho.png',
    'assets/images/raspadinha.png',
    'assets/images/suite_roleta.png',
    'assets/images/dados.png',
  ];
  
  // Lista de partículas brilhantes
  List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    _generateParticles();
    _setupAnimations();
    _startAnimationSequence();
  }

  void _generateParticles() {
    final random = math.Random();
    _particles = List.generate(15, (index) {
      return Particle(
        x: random.nextDouble() * 400,
        y: random.nextDouble() * 800,
        size: random.nextDouble() * 6 + 2,
        speed: random.nextDouble() * 2 + 1,
        color: [Colors.amber, Colors.white, AppThemes.primaryDark][random.nextInt(3)],
      );
    });
  }

  void _setupAnimations() {
    // Controller principal - 4 segundos para toda a sequência
    _mainController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    // Controller das cartas - animação contínua
    _cardsController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    // Controller da roleta - rotação contínua
    _roletaController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Controller das partículas
    _particlesController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    // Animações do logo (aparece como mágica)
    _logoRevealAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.2, 0.6, curve: Curves.elasticOut),
    ));

    _logoScaleAnimation = Tween<double>(
      begin: 2.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.2, 0.7, curve: Curves.elasticOut),
    ));

    // Animação do texto (slot machine effect)
    _textSlideAnimation = Tween<double>(
      begin: -50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.6, 0.9, curve: Curves.bounceOut),
    ));

    // Animação das cartas (spread/shuffle)
    _cardsSpreadAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _cardsController,
      curve: Curves.easeInOut,
    ));

    // Rotação da roleta
    _roletaRotation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _roletaController,
      curve: Curves.linear,
    ));

    // Opacidade das partículas
    _particlesOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _particlesController,
      curve: Curves.easeIn,
    ));

    // Animação de typewriter para o texto
    _typewriterAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _mainController,
      curve: const Interval(0.7, 1.0, curve: Curves.easeInOut),
    ));
  }

  void _startAnimationSequence() {
    // Inicia partículas imediatamente
    _particlesController.forward();
    
    // Inicia cartas após 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        _cardsController.repeat();
      }
    });

    // Inicia roleta após 800ms
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _roletaController.repeat();
      }
    });

    // Inicia animação principal após 1s
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        _mainController.forward().then((_) {
          // Reinicia toda a sequência após completar
          _restartSequence();
        });
      }
    });
  }

  void _restartSequence() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _mainController.reset();
        _generateParticles(); // Gera novas partículas
        _startAnimationSequence();
      }
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _cardsController.dispose();
    _roletaController.dispose();
    _particlesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: AppThemes.bgPrimary,
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _mainController,
          _cardsController,
          _roletaController,
          _particlesController,
        ]),
        builder: (context, child) {
          return Stack(
            children: [
              // Background com gradiente
              Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.2,
                    colors: [
                      AppThemes.bgPrimary,
                      AppThemes.bgPrimary.withOpacity(0.8),
                      Colors.black.withOpacity(0.2),
                    ],
                  ),
                ),
              ),
              
              // Logo principal com efeito mágico
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo com efeito de aparecer
                    Opacity(
                      opacity: _logoRevealAnimation.value.clamp(0.0, 1.0),
                      child: Transform.scale(
                        scale: _logoScaleAnimation.value.clamp(0.1, 3.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: AppThemes.primaryDark.withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                              BoxShadow(
                                color: Colors.white.withOpacity(0.1),
                                blurRadius: 40,
                                spreadRadius: 10,
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.asset(
                              'assets/images/logo.png',
                              width: 160,
                              height: 160,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 50),

                    // Texto com animação de typewriter
                    _buildTypewriterText(),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTypewriterText() {
    const text = "Suite\nJogos de Cartas";
    final totalCharacters = text.length;
    final visibleCharacters = (totalCharacters * _typewriterAnimation.value).round();
    
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 15,
      ),
   
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Texto visível
          Text(
            text.substring(0, visibleCharacters.clamp(0, totalCharacters)),
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          // Cursor piscante
          if (_typewriterAnimation.value < 1.0)
            AnimatedOpacity(
              opacity: _typewriterAnimation.value > 0.5 ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: Container(
                width: 3,
                height: 35,
                margin: const EdgeInsets.only(left: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Classe para representar partículas brilhantes
class Particle {
  final double x;
  final double y;
  final double size;
  final double speed;
  final Color color;

  Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.color,
  });
} 