/// Constantes globais do aplicativo
class AppConstants {
  // App Info
  static const String appVersion = '1.0.0';
  
  // Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 3);
  
  // Sizes
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 12.0;
  
  // Breakpoints
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1024;
}

/// Strings do aplicativo - Agora usando traduções
class AppStrings {
  // Geral - Estes serão substituídos pelas traduções
  static const String confirm = 'confirm';
  static const String cancel = 'cancel';
  static const String save = 'save';
  static const String edit = 'edit';
  static const String delete = 'delete';
  static const String loading = 'loading';
  static const String error = 'error';
  static const String success = 'success';
} 