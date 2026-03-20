# Contexto de Modalidades (Modalities Context) - Suite App

Este contexto gerencia a seleção de modalidades de jogos no aplicativo Suite, permitindo que os usuários escolham entre diferentes tipos de jogos (Todos, Casais, Bebidas, KM) antes de iniciar uma partida.

## 📁 Estrutura do Contexto

```
lib/contexts/modalities/
├── api/
│   └── modalities_api.dart    # API de modalidades
├── controller/
│   └── modalities_controller.dart # Controlador principal de modalidades
├── model/
│   └── modality_model.dart    # Modelo de dados de modalidade
├── page/
│   └── modalities_page.dart   # Página de seleção de modalidades
└── modalities-readme.md       # Esta documentação
```

## 🎨 Design System & UI

### 🎯 Paleta de Cores

#### **Cores Primárias**
```dart
// Vermelho Suite (Principal)
primaryDarkerest: #720427    // RGB(114, 4, 39)
primaryDarker: #A10536       // RGB(161, 5, 54)
primaryDark: #C40340         // RGB(196, 3, 64)
primaryRegular: #F60938      // RGB(246, 9, 56) - COR PRINCIPAL
primaryLight: #F945B7        // RGB(249, 69, 183)
primaryLightest: #DF2399     // RGB(223, 35, 153)
primaryLightestBgCard: #FFBBE6 // RGB(255, 187, 230)
```

#### **Cores Neutras**
```dart
// Cinzas
greyDarkest2: #272727        // RGB(39, 39, 39)
greyDarkest: #363636         // RGB(54, 54, 54)
greyDarker: #666666          // RGB(102, 102, 102)
greyDark: #ABABAB            // RGB(171, 171, 171)
greyRegular: #C7C7C7         // RGB(199, 199, 199)
greyLight: #E6E6E6           // RGB(230, 230, 230)
greyLightest: #F2F2F2        // RGB(242, 242, 242)
greyLightestMore: #F7F7F7    // RGB(247, 247, 247)

// Brancos e Pretos
white: #FFFFFF               // RGB(255, 255, 255)
dark: #1A1A1A               // RGB(26, 26, 26)
```

#### **Cores de Status**
```dart
// Sucesso
successDark: #458723         // RGB(69, 135, 35)
successRegular: #63C132      // RGB(99, 193, 50)

// Erro
errorDark: #630515           // RGB(99, 5, 21)
errorRegular: #F50D35        // RGB(245, 13, 53)

// Aviso
warningDark: #CC8645         // RGB(204, 134, 69)
warningRegular: #FFA756      // RGB(255, 167, 86)
```

#### **Gradientes**
```dart
// Gradiente Principal (Botões)
gradient1: #F76F94           // RGB(247, 111, 148)
gradient2: #F33C60           // RGB(243, 60, 96)

// Gradiente de Fundo dos Cards
bgGradient: [
  bgCard,
  bgCard.withOpacity(0.8)
]
```

### 📝 Tipografia

#### **Fontes**
```dart
font1: "Baloo2"              // Fonte principal
font2: "Dongle"              // Fonte secundária
```

#### **Hierarquia de Texto**
```dart
// Títulos Principais
title: {
  fontSize: 28px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Títulos de Modalidades
modalityTitle: {
  fontSize: 18px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Descrições
description: {
  fontSize: 16px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white.withOpacity(0.8)
}

// Texto de Modalidades
modalityDescription: {
  fontSize: 15px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white.withOpacity(0.7)
}

// Botão Jogar
playButtonText: {
  fontSize: 12px,
  fontWeight: 600,
  fontFamily: "Baloo2",
  color: primaryRegular
}
```

### 🧩 Componentes UI

#### **Cards de Modalidades**
```dart
// Card Moderno de Modalidade
modernModalityCard: {
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [bgCard, bgCard.withOpacity(0.8)]
    ),
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: black.withOpacity(0.1),
        blurRadius: 10,
        offset: Offset(0, 5)
      ),
      BoxShadow(
        color: primaryDark.withOpacity(0.1),
        blurRadius: 20,
        offset: Offset(0, -2)
      )
    ]
  ),
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  childAspectRatio: 1.3
}
```

#### **Ícones de Jogos**
```dart
// Container do Ícone
gameIconContainer: {
  width: 60px,
  height: 60px,
  child: Image.asset(logoGame)
}

// Logos por Tipo
logoMapping: {
  SuiteGame.todos: 'assets/images/logo.png',
  SuiteGame.casais: 'assets/images/logo.png',
  SuiteGame.bebidas: 'assets/images/logo-51.png',
  SuiteGame.km: 'assets/images/logo.png'
}
```

#### **Botão Jogar**
```dart
// Botão de Ação
playButton: {
  width: double.infinity,
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  decoration: BoxDecoration(
    border: Border.all(color: primaryRegular),
    borderRadius: BorderRadius.circular(12)
  ),
  child: Center(
    child: AppText.title(
      text: 'Jogar',
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: primaryRegular
    )
  )
}
```

## 📱 Estrutura da Página

### **ModalitiesPage**

#### **Layout Estrutural**
```dart
Scaffold {
  backgroundColor: bgPrimary,
  body: SafeArea {
    Container {
      constraints: maxWidth: 600,
      child: CustomScrollView {
        slivers: [
          // Header com Animação
          SliverToBoxAdapter {
            FadeTransition {
              SlideTransition {
                Container {
                  padding: EdgeInsets.all(24),
                  child: Column {
                    children: [
                      SizedBox(height: 20),
                      AppText.title(
                        text: 'Escolha seu Jogo',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: white
                      ),
                      SizedBox(height: 8),
                      Text(
                        text: 'Selecione uma modalidade para começar a jogar',
                        style: descriptionStyle
                      )
                    ]
                  }
                }
              }
            }
          },
          
          // Grid de Modalidades
          SliverPadding {
            padding: EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid {
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                childAspectRatio: 1.3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16
              ),
              delegate: SliverChildBuilderDelegate {
                builder: (context, index) {
                  return _buildModernCard(
                    model: controller.listModelities[index],
                    index: index,
                    onTap: () => controller.goToHome(key: model.key)
                  );
                }
              }
            }
          },
          
          // Espaço Extra
          SliverToBoxAdapter {
            child: SizedBox(height: 32)
          }
        ]
      }
    }
  }
}
```

#### **Card de Modalidade Detalhado**
```dart
_buildModernCard: {
  return TweenAnimationBuilder {
    duration: Duration(milliseconds: 600 + (index * 100)),
    tween: Tween(begin: 0.0, end: 1.0),
    builder: (context, value, child) {
      return Transform.scale {
        scale: 0.8 + (0.2 * value),
        child: Opacity {
          opacity: value,
          child: GestureDetector {
            onTap: onTap,
            child: Container {
              decoration: modernCardDecoration,
              child: Material {
                color: transparent,
                child: InkWell {
                  borderRadius: BorderRadius.circular(20),
                  onTap: onTap,
                  child: Padding {
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Column {
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Ícone do Jogo
                        _getGameIcon(model.suiteGame),
                        SizedBox(height: 16),
                        
                        // Título
                        Text(
                          text: model.title.replaceAll('<br/>', '\n'),
                          style: modalityTitleStyle,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis
                        ),
                        SizedBox(height: 8),
                        
                        // Descrição
                        Text(
                          text: model.description,
                          style: modalityDescriptionStyle,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis
                        ),
                        SizedBox(height: 12),
                        
                        // Botão de Ação
                        Container {
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: playButtonDecoration,
                          child: Center {
                            child: AppText.title(
                              text: 'Jogar',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: primaryRegular
                            )
                          }
                        }
                      ]
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
```

#### **Ícone de Jogo Detalhado**
```dart
_getGameIcon: {
  return Widget {
    switch (game) {
      case SuiteGame.todos:
        return SizedBox {
          width: 60,
          height: 60,
          child: Image.asset('assets/images/logo.png')
        }
      case SuiteGame.casais:
        return SizedBox {
          width: 60,
          height: 60,
          child: Image.asset('assets/images/logo.png')
        }
      case SuiteGame.bebidas:
        return SizedBox {
          width: 60,
          height: 60,
          child: Image.asset('assets/images/logo-51.png')
        }
      case SuiteGame.km:
        return SizedBox {
          width: 60,
          height: 60,
          child: Image.asset('assets/images/logo.png')
        }
    }
  }
}
```

#### **Espaçamentos e Dimensões**
```dart
// Margens e Padding
pagePadding: 24px
cardPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8)
sectionSpacing: 16px
headerSpacing: 20px
titleSpacing: 8px
contentSpacing: 12px
iconSpacing: 16px

// Dimensões de Container
maxContainerWidth: 600px
cardBorderRadius: 20px
iconSize: 60x60px
buttonBorderRadius: 12px
gridSpacing: 16px

// Grid
crossAxisCount: 1
childAspectRatio: 1.3
crossAxisSpacing: 16
mainAxisSpacing: 16

// Animações
fadeDuration: 800ms
slideDuration: 600ms
cardAnimationDelay: 100ms per card
```

## 🎯 Funcionalidades Principais

### 1. **Listagem de Modalidades**
- Busca modalidades disponíveis na API
- Exibe informações detalhadas de cada modalidade
- Suporte a diferentes tipos de jogos (Todos, Casais, Bebidas, KM)
- Ícones específicos para cada modalidade

### 2. **Seleção de Modalidades**
- Seleção única de modalidade
- Armazenamento da chave do jogo na memória
- Redirecionamento para página home
- Ordenação por modalidade atual

### 3. **Sistema de Jogos**
- Suporte a múltiplos tipos de jogos
- Mapeamento de chaves para enum SuiteGame
- Logos específicos por modalidade
- Configuração de jogo selecionado

### 4. **Animações e UX**
- Animações de entrada suaves
- Transições de escala e opacidade
- Grid responsivo com cards
- Feedback visual de interação

### 5. **Navegação**
- Redirecionamento para home após seleção
- Passagem de parâmetros necessários
- Limpeza de navegação anterior
- Persistência de seleção

## 🔧 Componentes

### ModalitiesController
Controlador principal que gerencia toda a lógica de modalidades.

**Principais métodos:**
- `getModelitis()` - Busca modalidades da API
- `setListmodalities()` - Carrega e ordena lista de modalidades
- `setGameInMemorie(String key)` - Salva chave do jogo na memória
- `goToHome(String key)` - Navega para home com jogo selecionado

**Estados gerenciados:**
- `listModelities` - Lista de modalidades disponíveis
- `isLoading` - Estado de carregamento geral

### ModalitiesApi
Classe responsável por todas as chamadas à API de modalidades.

**Endpoints principais:**
- `GET /api/Apps/Listar` - Lista modalidades disponíveis

**Resposta:**
- `apps` - Array de modalidades com id, nome, descricao, chave

### ModalityModel
Modelo de dados para modalidades.

**Propriedades:**
- `id` - ID único da modalidade
- `title` - Título da modalidade
- `description` - Descrição da modalidade
- `key` - Chave única da modalidade
- `suiteGame` - Enum SuiteGame correspondente

### SuiteGame Enum
Enum que define os tipos de jogos disponíveis.

**Valores:**
- `todos` - Todos os jogos
- `casais` - Jogos para casais
- `bebidas` - Jogos de bebidas
- `km` - Jogos de distância

## 🔐 Segurança e Validações

### Validações de Dados
- Verificação de dados obrigatórios
- Fallback para valores padrão
- Tratamento de dados ausentes

### Persistência
- Armazenamento seguro da chave do jogo
- Verificação de dados salvos
- Limpeza de dados antigos

### Tratamento de Erros
- Estados de loading apropriados
- Fallbacks para dados ausentes
- Mensagens de erro específicas

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente na página
GetBuilder<ModalitiesController>(
  init: ModalitiesController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Buscar Modalidades
```dart
// Busca modalidades automaticamente no onInit
await controller.setListmodalities();
```

### 3. Selecionar Modalidade
```dart
// Seleciona uma modalidade e navega para home
controller.goToHome(key: modalityKey);
```

### 4. Salvar Jogo na Memória
```dart
// Salva a chave do jogo selecionado
await controller.setGameInMemorie(key: gameKey);
```

### 5. Verificar Modalidade Atual
```dart
// Verifica qual modalidade está selecionada
SuiteGame currentGame = Get.find<MainController>().suiteGame;
```

## 🔄 Fluxo de Funcionamento

1. **Inicialização**
   - Carrega lista de modalidades da API
   - Ordena por modalidade atual
   - Exibe loading state

2. **Exibição**
   - Renderiza grid de modalidades com animações
   - Aplica ícones específicos por tipo
   - Exibe informações detalhadas

3. **Seleção**
   - Usuário seleciona modalidade desejada
   - Sistema salva chave na memória
   - Redireciona para página home

4. **Navegação**
   - Limpa navegação anterior
   - Passa parâmetros necessários
   - Inicializa contexto home

## 🛠️ Dependências

- `get` - Gerenciamento de estado
- `shared_preferences` - Armazenamento local
- `http` - Requisições HTTP
- `flutter/material.dart` - Widgets e animações

## 📝 Notas de Desenvolvimento

### Animações
- Fade in/out para header
- Slide up para conteúdo
- Scale animation para cards
- Staggered animation para grid

### Performance
- Lazy loading com SliverGrid
- Otimização de imagens
- Gerenciamento de memória

### Acessibilidade
- Suporte a screen readers
- Contraste adequado
- Tamanhos de toque apropriados

## 🔧 Manutenção

### Adicionando Novas Modalidades
1. Atualize o enum `SuiteGame`
2. Modifique o mapeamento de ícones
3. Atualize a API se necessário
4. Teste a funcionalidade

### Modificando Animações
1. Ajuste as durações no controller
2. Modifique as curvas de animação
3. Teste em diferentes dispositivos

### Alterando Layout
1. Modifique os componentes visuais
2. Mantenha a responsividade
3. Teste em diferentes tamanhos de tela

## 🎨 Para Next.js

### CSS Variables (Para implementação em Next.js)
```css
:root {
  /* Cores Primárias */
  --primary-darkerest: #720427;
  --primary-darker: #A10536;
  --primary-dark: #C40340;
  --primary-regular: #F60938;
  --primary-light: #F945B7;
  --primary-lightest: #DF2399;
  --primary-lightest-bg-card: #FFBBE6;
  
  /* Cores Neutras */
  --grey-darkest2: #272727;
  --grey-darkest: #363636;
  --grey-darker: #666666;
  --grey-dark: #ABABAB;
  --grey-regular: #C7C7C7;
  --grey-light: #E6E6E6;
  --grey-lightest: #F2F2F2;
  --grey-lightest-more: #F7F7F7;
  --white: #FFFFFF;
  --dark: #1A1A1A;
  
  /* Cores de Status */
  --success-dark: #458723;
  --success-regular: #63C132;
  --error-dark: #630515;
  --error-regular: #F50D35;
  --warning-dark: #CC8645;
  --warning-regular: #FFA756;
  
  /* Gradientes */
  --gradient-1: #F76F94;
  --gradient-2: #F33C60;
  
  /* Tipografia */
  --font-primary: "Baloo2", sans-serif;
  --font-secondary: "Dongle", sans-serif;
  
  /* Espaçamentos */
  --spacing-xs: 8px;
  --spacing-sm: 12px;
  --spacing-md: 16px;
  --spacing-lg: 20px;
  --spacing-xl: 24px;
  
  /* Bordas */
  --border-radius-sm: 12px;
  --border-radius-md: 16px;
  --border-radius-lg: 20px;
  
  /* Dimensões */
  --icon-size: 60px;
  --max-container-width: 600px;
  --card-padding: 16px 8px;
  --grid-spacing: 16px;
}
```

### Tailwind CSS Classes (Sugestão)
```css
/* Cores personalizadas para Tailwind */
.primary-regular { color: #F60938; }
.bg-primary-regular { background-color: #F60938; }
.border-primary-regular { border-color: #F60938; }

/* Gradientes */
.bg-gradient-primary {
  background: linear-gradient(to bottom, #F60938, #C40340);
}

.bg-gradient-card {
  background: linear-gradient(135deg, var(--bg-card), rgba(28, 28, 28, 0.8));
}

/* Componentes */
.modality-card {
  @apply rounded-[20px] bg-gradient-card shadow-lg p-4;
}

.modality-icon {
  @apply w-15 h-15 mx-auto;
}

.play-button {
  @apply w-full px-3 py-2 border border-primary-regular rounded-[12px] text-primary-regular text-xs font-semibold;
}

.modality-grid {
  @apply grid grid-cols-1 gap-4;
}

.modality-title {
  @apply text-lg font-bold text-white text-center mb-2;
}

.modality-description {
  @apply text-sm text-white/70 text-center mb-3;
}
```

### React/Next.js Component Structure
```jsx
// ModalitiesPage.jsx
const ModalitiesPage = () => {
  const [modalities, setModalities] = useState([]);
  const [isLoading, setIsLoading] = useState(true);

  // Component structure
  return (
    <div className="min-h-screen bg-bg-primary">
      <div className="max-w-[600px] mx-auto">
        <ModalitiesHeader />
        <ModalitiesGrid 
          modalities={modalities}
          onSelect={handleSelect}
        />
      </div>
    </div>
  );
};

// ModalityCard.jsx
const ModalityCard = ({ modality, onSelect }) => {
  return (
    <div className="modality-card">
      <div className="text-center">
        <div className="modality-icon">
          <GameIcon type={modality.suiteGame} />
        </div>
        
        <h3 className="modality-title">
          {modality.title.replace(/<br\/>/g, '\n')}
        </h3>
        
        <p className="modality-description">
          {modality.description}
        </p>
        
        <button 
          className="play-button"
          onClick={() => onSelect(modality.key)}
        >
          Jogar
        </button>
      </div>
    </div>
  );
};

// GameIcon.jsx
const GameIcon = ({ type }) => {
  const getIconSrc = (type) => {
    switch (type) {
      case 'todos':
      case 'casais':
      case 'km':
        return '/assets/images/logo.png';
      case 'bebidas':
        return '/assets/images/logo-51.png';
      default:
        return '/assets/images/logo.png';
    }
  };

  return (
    <img 
      src={getIconSrc(type)} 
      alt={`${type} icon`}
      className="w-15 h-15"
    />
  );
};

// ModalitiesGrid.jsx
const ModalitiesGrid = ({ modalities, onSelect }) => {
  return (
    <div className="modality-grid px-4">
      {modalities.map((modality, index) => (
        <ModalityCard
          key={modality.id}
          modality={modality}
          onSelect={onSelect}
        />
      ))}
    </div>
  );
};
``` 