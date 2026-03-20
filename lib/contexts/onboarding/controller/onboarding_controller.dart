import 'package:get/get.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'dart:async';
import 'dart:developer';
import '../model/onboarding_item_model.dart';

/// Controller do onboarding usando GetX
class OnboardingController extends GetxController {
  // Estados observáveis
  final _currentPage = 0.obs;
  final _autoPlayEnabled = true.obs;
  Timer? _autoPlayTimer;

  // Getters
  int get currentPage => _currentPage.value;
  bool get isFirstPage => _currentPage.value == 0;
  bool get isLastPage => _currentPage.value == OnboardingData.items.length - 1;
  List<OnboardingItemModel> get items => OnboardingData.items;

  // Reactive getters para GetX
  RxInt get currentPageRx => _currentPage;
  RxBool get isFirstPageRx => (_currentPage.value == 0).obs;
  RxBool get isLastPageRx =>
      (_currentPage.value == OnboardingData.items.length - 1).obs;

  @override
  void onInit() {
    super.onInit();
    _initializePage();
  }

  @override
  void onClose() {
    _autoPlayTimer?.cancel();
    super.onClose();
  }

  /// Inicializa a página atual
  void _initializePage() {
    // Define explicitamente a primeira página
    _currentPage.value = 0;
    log('OnboardingController: Inicializado na página ${_currentPage.value}');
    // Inicia autoplay
    _startAutoPlay();
  }

  /// Inicia o timer de autoplay
  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    if (_autoPlayEnabled.value) {
      _autoPlayTimer = Timer(const Duration(seconds: 9), () {
        print('OnboardingController: Auto play ativado');
        if (!isClosed && _autoPlayEnabled.value && !isLastPage) {
          print('OnboardingController: Auto play ativado 2');
          nextPage();
        }
      });
    }else{
       print('OnboardingController: Auto play desativado');
    }
  }

  /// Para o autoplay temporariamente
  void pauseAutoPlay() {
    _autoPlayEnabled.value = false;
    _autoPlayTimer?.cancel();
  }

  /// Retoma o autoplay
  void resumeAutoPlay() {
    _autoPlayEnabled.value = true;
    _startAutoPlay();
  }

  /// Vai para a próxima página
  void nextPage() {
    print('OnboardingController: Next page');
    if (!isLastPage) {
      _currentPage.value = _currentPage.value + 1;
      update();
      _startAutoPlay(); 
    }
  }

  /// Volta para a página anterior
  void previousPage() {
    if (!isFirstPage) {
      _currentPage.value = _currentPage.value - 1;
      update();
      _startAutoPlay(); 
    }
  }

  /// Pula o onboarding
  Future<void> skipOnboarding() async {
    _autoPlayTimer?.cancel();
    log('OnboardingController: Pulando onboarding');
    _currentPage.value = OnboardingData.items.length - 1;

    try {
      // Notifica o AppController que o onboarding foi completado
      final appController = Get.find<MainController>();
      await appController.completeOnboarding();
    } catch (e) {
      log('OnboardingController: Erro ao pular onboarding - $e');
      // Navega diretamente em caso de erro
      Get.offAllNamed('/login');
    }
  }

  /// Completa o onboarding
  Future<void> completeOnboarding() async {
    _autoPlayTimer?.cancel();
    log('OnboardingController: Completando onboarding');

    try {
      // Notifica o AppController que o onboarding foi completado
      final appController = Get.find<MainController>();
      await appController.completeOnboarding();
    } catch (e) {
      log('OnboardingController: Erro ao completar onboarding - $e');
      // Navega diretamente em caso de erro
      Get.offAllNamed('/login');
    }
  }
}
