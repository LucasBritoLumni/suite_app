import 'package:get/get.dart';
import 'package:suite14/contexts/auth/pages/login_page.dart';
import 'package:suite14/contexts/auth/pages/register_page.dart';
import 'package:suite14/contexts/home/binding/home_biding.dart';
import 'package:suite14/contexts/home/page/home_page.dart';
import 'package:suite14/contexts/modalities/page/modalities_page.dart';
import 'package:suite14/contexts/onboarding/page/onboarding_page.dart';
import 'package:suite14/contexts/partida/page/partida_page.dart';
import 'package:suite14/contexts/payment/binding/payment_binding.dart';
import 'package:suite14/contexts/payment/payment_subscription/page/payment_subscription_page.dart';
import 'package:suite14/contexts/players/page/player_page.dart';
import 'package:suite14/contexts/profile/binding/profile_biding.dart';
import 'package:suite14/contexts/profile/page/profile_page.dart';
import 'package:suite14/contexts/splash/page/splash_page.dart';
import 'package:suite14/contexts/status_payment/pages/failure.dart';
import 'package:suite14/contexts/teste.dart';
import '../contexts/categories/page/categories_page.dart';
import '../contexts/status_payment/pages/success.dart';

part 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
    ),
    GetPage(
      name: AppRoutes.modalities,
      page: () => const ModalitiesPage(),
    ),
    GetPage(
      name: AppRoutes.home,
      binding: HomeBinding(),
      page: () => const HomePage(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfilePage(),
      binding: ProfileBinding(),
    ),
    GetPage(
        name: AppRoutes.paymentSubscriptionPage,
      page: () => const PaymentSubscriptionPage(),
      binding: PaymentBinding(),
    ),
    GetPage(
   name: AppRoutes.paymentSubscriptionPage,
      page: () => const PaymentSubscriptionPage(),
    ),
    GetPage(
      name: AppRoutes.paymentSubscriptionPage,
      page: () => const PaymentSubscriptionPage(),
    ),
    // GetPage(
    //     name: AppRoutes.paymentType,
    //     page: () => const PaymentTypePage(),
    //     ),
    // GetPage(
    //     name: AppRoutes.paymentCheckout,
    //     page: () => const PaymentCheckoutPage(),
    // ),
    GetPage(
      name: AppRoutes.categories,
      page: () => const CategoriesPage(),
    ),
    GetPage(
      name: AppRoutes.players,
      page: () => const PlayersPage(),
    ),
    GetPage(
      name: AppRoutes.partida,
      page: () => const PartidaPage(),
    ),
    GetPage(
      name: AppRoutes.success,
      page: () => const SuccessPage(),
    ),
    GetPage(
      name: AppRoutes.failure,
      page: () => const FailurePage(),
    ),
    GetPage(
      name: AppRoutes.teste,
      page: () => const Teste(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingPage(),
    ),
  ];
}
