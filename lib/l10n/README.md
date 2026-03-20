# 🌍 Sistema de Internacionalização - Suite App

Este documento explica como usar o sistema de internacionalização do Suite App, que integra as melhores práticas do Flutter oficial com o gerenciador de estado GetX.

## 📋 Visão Geral

O sistema foi configurado seguindo a [documentação oficial do Flutter](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization) e integrado com GetX para facilitar o gerenciamento de estado.

## 🛠️ Arquivos Principais

- `l10n.yaml` - Configuração da geração automática
- `intl_*.arb` - Arquivos de tradução (en, pt, pt_BR)
- `intl_localizations.dart` - Classes geradas automaticamente
- `localization_helper.dart` - Helper para facilitar o uso
- `translation_controller.dart` - Controlador GetX integrado

## 🚀 Como Usar

### 1. Uso Básico com Extension

```dart
import 'package:suite14/core/helpers/localization_helper.dart';

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appName), // Usando extension
      ),
      body: Column(
        children: [
          Text(context.l10n.welcome('Suite')), // Com parâmetro
          Text(context.l10n.itemCount(5)), // Com pluralização
        ],
      ),
    );
  }
}
```

### 2. Uso com LocalizationHelper

```dart
Text(LocalizationHelper.of(context).loading)
```

### 3. Traduções com Parâmetros

```dart
// No arquivo .arb:
"greeting": "Bem-vindo, {name}!",
"@greeting": {
  "placeholders": {
    "name": {"type": "String"}
  }
}

// No código:
Text(context.l10n.greeting('Maria'))
```

### 4. Pluralização

```dart
// No arquivo .arb:
"itemCount": "{count, plural, =0{Nenhum item} =1{1 item} other{{count} itens}}",

// No código:
Text(context.l10n.itemCount(0)) // "Nenhum item"
Text(context.l10n.itemCount(1)) // "1 item"
Text(context.l10n.itemCount(5)) // "5 itens"
```

### 5. Integração com GetX

```dart
class MyController extends GetxController {
  final translationController = Get.find<TranslationController>();
  
  void changeLanguage() {
    final newLang = translationController.currentLanguage == 'pt' ? 'en' : 'pt';
    translationController.setLanguage(newLang);
  }
}
```

## 🔧 Configuração

### Arquivos de Tradução (.arb)

Localizados em `lib/l10n/`:
- `intl_en.arb` - Inglês
- `intl_pt.arb` - Português
- `intl_pt_BR.arb` - Português Brasileiro

### Adicionando Novas Traduções

1. Adicione a nova chave em todos os arquivos .arb
2. Execute `flutter gen-l10n` para regenerar as classes
3. Use `context.l10n.suaNovaChave` no código

Exemplo:
```json
// intl_en.arb
"newButton": "New Button",
"@newButton": {
  "description": "Description of the new button"
}

// intl_pt_BR.arb
"newButton": "Novo Botão",
"@newButton": {
  "description": "Descrição do novo botão"
}
```

### Comandos Úteis

```bash
# Baixar dependências e gerar localizações
flutter packages get

# Gerar apenas as localizações
flutter gen-l10n

# Verificar dependências desatualizadas
flutter pub outdated
```

## 🎯 Melhores Práticas

### ✅ Faça
- Use `context.l10n.chave` para acessar traduções
- Sempre adicione descrições nos arquivos .arb
- Use parâmetros para textos dinâmicos
- Use pluralização quando necessário
- Mantenha as chaves consistentes entre idiomas

### ❌ Evite
- Hardcoding de strings no código
- Usar apenas o sistema GetX (use o oficial)
- Esquecer de regenerar após mudanças nos .arb
- Criar múltiplas chaves para o mesmo conceito

## 🔍 Resolução de Problemas

### Erro: "AppLocalizations.of() called with a context..."
- Certifique-se de que o context está dentro do MaterialApp
- Verifique se os delegates estão configurados corretamente

### Traduções não aparecem
- Execute `flutter gen-l10n`
- Reinicie o app
- Verifique se a chave existe em todos os arquivos .arb

### GetX não atualiza
- Use `GetBuilder<TranslationController>` para widgets que dependem do idioma
- Chame `update()` no controller após mudanças

## 📚 Exemplos

Veja `lib/core/examples/localization_examples.dart` para exemplos completos de uso.

## 🔗 Links Úteis

- [Documentação oficial Flutter i18n](https://docs.flutter.dev/ui/accessibility-and-internationalization/internationalization)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [ARB File Format](https://github.com/google/app-resource-bundle)