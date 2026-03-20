import 'package:flutter/material.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/constants.dart';

/// Widget que cria os indicadores de progresso no topo da tela
/// semelhante aos stories do Instagram
class OnboardingProgressIndicator extends StatefulWidget {
  final int totalPages;
  final int currentPage;
  
  const OnboardingProgressIndicator({
    super.key,
    required this.totalPages,
    required this.currentPage,
  });

  @override
  State<OnboardingProgressIndicator> createState() => _OnboardingProgressIndicatorState();
}

class _OnboardingProgressIndicatorState extends State<OnboardingProgressIndicator>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
    _startProgressAnimation();
  }

  void _initializeAnimation() { 
    _progressController = AnimationController(
      //tem que alterar também o _startAutoPlay() {
      duration: const Duration(seconds: 9),
      vsync: this,
    );
    
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.linear,
    ));
  }

  void _startProgressAnimation() {
    _progressController.reset();
    _progressController.forward();
  }

  @override
  void didUpdateWidget(OnboardingProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (widget.currentPage != oldWidget.currentPage) {
      _startProgressAnimation();
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: AppConstants.smallPadding,
      ),
      child: Row(
        children: List.generate(
          widget.totalPages,
          (index) => Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(
                right: index < widget.totalPages - 1 ? 4 : 0,
              ),
              child: Stack(
                children: [
                  // Background da barra
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: _getBackgroundColor(index),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                  // Progress da barra atual
                  if (index == widget.currentPage)
                    AnimatedBuilder(
                      animation: _progressAnimation,
                      builder: (context, child) {
                        return Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              stops: [
                                _progressAnimation.value,
                                _progressAnimation.value,
                              ],
                              colors: const 
                              [
                                AppThemes.white,
                                Colors.transparent,
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  /// Determina a cor de fundo da barra baseada no índice e página atual
  Color _getBackgroundColor(int index) {
    if (index < widget.currentPage) {
      // Páginas já visitadas - cor completa
      return AppThemes.white;
    } else {
      // Páginas futuras - cor neutra
      return AppThemes.bgCard;
    }
  }
} 