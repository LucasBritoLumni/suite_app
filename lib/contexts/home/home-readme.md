# Contexto de Home (Home Context) - Suite App

Este contexto gerencia a página principal do aplicativo Suite, onde os usuários podem visualizar e selecionar diferentes tipos de jogos disponíveis para iniciar uma partida.

## 📁 Estrutura do Contexto

```
lib/contexts/home/
├── api/
│   └── home_api.dart          # API de jogos e partidas
├── binding/
│   └── home_biding.dart       # Binding do GetX
├── controller/
│   └── home_controller.dart   # Controlador principal de home
├── page/
│   └── home_page.dart         # Página principal de jogos
└── home-readme.md             # Esta documentação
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

// Gradiente do Banner Premium
bannerGradient: [
  primaryRegular,
  primaryRegular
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

// Títulos de Jogos
gameTitle: {
  fontSize: 20px,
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

// Texto de Jogos
gameDescription: {
  fontSize: 14px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white.withOpacity(0.7)
}

// Status de Jogos
statusText: {
  fontSize: 13px,
  fontWeight: 600,
  fontFamily: "Baloo2",
  color: primaryRegular
}

// Banner Premium
bannerText: {
  fontSize: 18px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}
```

### 🧩 Componentes UI

#### **Cards de Jogos**
```dart
// Card Moderno de Jogo
modernGameCard: {
  margin: EdgeInsets.only(bottom: 16),
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  borderRadius: 9px,
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bgCard, bgCard.withOpacity(0.8)]
  ),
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
}
```

#### **Imagem do Jogo**
```dart
// Container da Imagem
gameImageContainer: {
  width: 80px,
  height: 80px,
  borderRadius: 15px,
  boxShadow: [
    BoxShadow(
      color: black.withOpacity(0.2),
      blurRadius: 8,
      offset: Offset(0, 4)
    )
  ]
}

// Fallback da Imagem
imageFallback: {
  color: bgCard,
  icon: Icons.games,
  iconColor: white.withOpacity(0.5),
  iconSize: 40px
}
```

#### **Banner Premium**
```dart
// Banner de Upgrade
premiumBanner: {
  height: 90px,
  borderRadius: 9px,
  border: Border.all(color: white, width: 2),
  gradient: LinearGradient(
    colors: [primaryRegular, primaryRegular]
  ),
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8)
}

// Banner de Usuário Premium
userPremiumBanner: {
  textAlign: TextAlign.center,
  fontSize: 18px,
  fontWeight: 700,
  color: white
}
```

#### **Ícone de Seta**
```dart
// Seta de Navegação
arrowIcon: {
  icon: Icons.arrow_forward_ios,
  color: primaryRegular,
  size: 20px
}
```

## 📱 Estrutura da Página

### **HomePage**

#### **Layout Estrutural**
```dart
Scaffold {
  appBar: AppAppBar.appBarBackWithAccount(),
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
                  padding: EdgeInsets.only(left: 24, right: 24, bottom: 24),
                  child: Column {
                    children: [
                      SizedBox(height: 20),
                      AppText.title(
                        text: 'Escolha seus Jogos',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: white
                      ),
                      SizedBox(height: 8),
                      Text(
                        text: 'Selecione os tipos de jogos que você gostaria de jogar',
                        style: descriptionStyle
                      )
                    ]
                  }
                }
              }
            }
          },
          
          // Banner Premium (se usuário FREE)
          if (user.plan == "FREE")
            SliverPadding {
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              sliver: SliverToBoxAdapter {
                child: AppBannerPayment.premium()
              }
            },
          
          // Lista de Jogos
          SliverPadding {
            padding: EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList {
              delegate: SliverChildBuilderDelegate {
                builder: (context, index) {
                  return _buildModernGameCard(
                    model: controller.listGames[index],
                    index: index,
                    onTap: () => controller.createPartida()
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

#### **Card de Jogo Detalhado**
```dart
_buildModernGameCard: {
  return TweenAnimationBuilder {
    duration: Duration(milliseconds: 600 + (index * 100)),
    tween: Tween(begin: 0.0, end: 1.0),
    builder: (context, value, child) {
      return Transform.scale {
        scale: 0.8 + (0.2 * value),
        child: Opacity {
          opacity: value,
          child: Stack {
            children: [
              // Card Principal
              Opacity {
                opacity: model.status == "Em Breve" ? 0.5 : 1,
                child: Container {
                  margin: EdgeInsets.only(bottom: 16),
                  decoration: modernCardDecoration,
                  child: Material {
                    color: transparent,
                    child: InkWell {
                      borderRadius: BorderRadius.circular(20),
                      onTap: onTap,
                      child: Padding {
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row {
                          children: [
                            // Imagem do Jogo
                            Container {
                              width: 80,
                              height: 80,
                              decoration: imageContainerDecoration,
                              child: ClipRRect {
                                borderRadius: BorderRadius.circular(15),
                                child: _buildGameImage(model.imagem)
                              }
                            },
                            
                            SizedBox(width: 20),
                            
                            // Informações do Jogo
                            Expanded {
                              child: Column {
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Título
                                  Text(
                                    text: model.nome,
                                    style: gameTitleStyle
                                  ),
                                  SizedBox(height: 8),
                                  // Descrição
                                  Text(
                                    text: model.descricao,
                                    style: gameDescriptionStyle
                                  ),
                                  SizedBox(height: 12)
                                ]
                              }
                            },
                            
                            // Ícone de Seta
                            Icon(
                              Icons.arrow_forward_ios,
                              color: primaryRegular,
                              size: 20
                            )
                          ]
                        }
                      }
                    }
                  }
                }
              },
              
              // Status do Jogo (se houver)
              if (model.status.isNotEmpty)
                Positioned {
                  top: 0,
                  right: 0,
                  child: Padding {
                    padding: EdgeInsets.only(top: 5, right: 5),
                    child: AppText.title(
                      text: model.status,
                      fontSize: 13,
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
```

#### **Banner Premium Detalhado**
```dart
premiumBanner: {
  return InkWell {
    onTap: () => Get.toNamed(AppRoutes.paymentSubscriptionPage),
    child: Container {
      height: 90,
      decoration: bannerDecoration,
      child: Stack {
        children: [
          Row {
            children: [
              // Imagem dos Dados
              SizedBox {
                height: 90,
                child: Image.asset('assets/images/dados.png')
              },
              
              // Texto do Banner
              Expanded {
                child: Column {
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AppText.description(
                      text: 'Seja premium e destrave    ',
                      fontSize: 18
                    ),
                    AppText.title(
                      text: 'TODOS OS JOGOS    ',
                      fontSize: 18
                    )
                  ]
                }
              }
            ]
          }
        ]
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
imageSpacing: 20px

// Dimensões de Container
maxContainerWidth: 600px
cardBorderRadius: 9px
imageSize: 80x80px
imageBorderRadius: 15px
bannerHeight: 90px
bannerBorderRadius: 9px

// Animações
fadeDuration: 800ms
slideDuration: 600ms
cardAnimationDelay: 100ms per card
```

## 🎯 Funcionalidades Principais

### 1. **Listagem de Jogos**
- Busca jogos disponíveis na API
- Exibe informações detalhadas de cada jogo
- Suporte a diferentes status (Disponível, Em Breve)
- Imagens com fallback e loading

### 2. **Seleção de Jogos**
- Seleção única de tipo de jogo
- Criação automática de partida
- Redirecionamento para categorias
- Validação de status do jogo

### 3. **Sistema Premium**
- Banner de upgrade para usuários FREE
- Redirecionamento para página de pagamento
- Verificação de plano do usuário
- Banner de status para usuários premium

### 4. **Animações e UX**
- Animações de entrada suaves
- Transições de escala e opacidade
- Loading states para imagens
- Feedback visual de interação

### 5. **Criação de Partida**
- Criação automática de partida
- Registro de jogos selecionados
- Redirecionamento para próxima etapa
- Tratamento de erros

## 🔧 Componentes

### HomeController
Controlador principal que gerencia toda a lógica da home.

**Principais métodos:**
- `getModelitis()` - Busca jogos da API
- `selectedGamesType(int value)` - Seleciona tipo de jogo
- `createPartida()` - Cria nova partida
- `setListmodalities()` - Carrega lista de modalidades

**Estados gerenciados:**
- `listGames` - Lista de jogos disponíveis
- `listIdsSelecteds` - ID do jogo selecionado
- `isLoading` - Estado de carregamento geral
- `isLoadingButton` - Estado de carregamento do botão

### HomeApi
Classe responsável por todas as chamadas à API da home.

**Endpoints principais:**
- `GET /api/Jogos/Listar` - Lista jogos disponíveis
- `POST /api/Partidas/Criar` - Cria nova partida
- `POST /api/Partidas/RegistrarJogos` - Registra jogos na partida

**Parâmetros:**
- `token` - Token de autenticação do usuário
- `jogosIds` - IDs dos jogos selecionados
- `partidaId` - ID da partida criada

### GamesTypeModel
Modelo de dados para tipos de jogos.

**Propriedades:**
- `id` - ID único do jogo
- `nome` - Nome do jogo
- `descricao` - Descrição do jogo
- `imagem` - URL da imagem do jogo
- `tipoDeJogo` - Tipo/categoria do jogo
- `status` - Status do jogo (Disponível, Em Breve, etc.)

## 🔐 Segurança e Validações

### Validações de Token
- Verificação de token expirado
- Redirecionamento para login se necessário
- Validação de autenticação

### Validações de Jogos
- Verificação de status do jogo
- Validação de seleção única
- Tratamento de jogos indisponíveis

### Tratamento de Erros
- Mensagens de erro específicas
- Estados de loading apropriados
- Fallbacks para imagens

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente na página
GetBuilder<HomeController>(
  init: HomeController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Buscar Jogos
```dart
// Busca jogos automaticamente no onInit
await controller.setListmodalities();
```

### 3. Selecionar Jogo
```dart
// Seleciona um tipo de jogo
controller.selectedGamesType(gameId);
```

### 4. Criar Partida
```dart
// Cria partida e redireciona
await controller.createPartida();
```

### 5. Verificar Plano
```dart
// Verifica se usuário é premium
bool isPremium = Get.find<MainController>().user.plan != "FREE";
```

## 🔄 Fluxo de Funcionamento

1. **Inicialização**
   - Carrega lista de jogos da API
   - Verifica plano do usuário
   - Exibe banner premium se necessário

2. **Exibição**
   - Renderiza lista de jogos com animações
   - Aplica filtros de status
   - Exibe imagens com loading

3. **Seleção**
   - Usuário seleciona tipo de jogo
   - Sistema cria partida automaticamente
   - Registra jogo selecionado

4. **Redirecionamento**
   - Envia dados para API
   - Redireciona para página de categorias
   - Passa parâmetros necessários

## 🛠️ Dependências

- `get` - Gerenciamento de estado
- `http` - Requisições HTTP
- `flutter/material.dart` - Widgets e animações
- `circular_countdown_timer` - Timer circular

## 📝 Notas de Desenvolvimento

### Animações
- Fade in/out para header
- Slide up para conteúdo
- Scale animation para cards
- Staggered animation para lista

### Performance
- Lazy loading com SliverList
- Otimização de imagens
- Gerenciamento de memória

### Acessibilidade
- Suporte a screen readers
- Contraste adequado
- Tamanhos de toque apropriados

## 🔧 Manutenção

### Adicionando Novos Jogos
1. Atualize o `GamesTypeModel` se necessário
2. Modifique a API se necessário
3. Atualize a interface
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
  --border-radius-sm: 9px;
  --border-radius-md: 15px;
  --border-radius-lg: 20px;
  
  /* Dimensões */
  --image-size: 80px;
  --banner-height: 90px;
  --max-container-width: 600px;
  --card-padding: 16px 8px;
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
.game-card {
  @apply mb-4 px-4 py-2 rounded-[9px] bg-gradient-card shadow-lg;
}

.game-card.disabled {
  @apply opacity-50;
}

.game-image {
  @apply w-20 h-20 rounded-[15px] shadow-lg;
}

.banner-premium {
  @apply h-[90px] rounded-[9px] border-2 border-white bg-primary-regular;
}

.arrow-icon {
  @apply text-primary-regular text-xl;
}

.status-badge {
  @apply absolute top-1 right-1 text-primary-regular text-sm font-semibold;
}
```

### React/Next.js Component Structure
```jsx
// HomePage.jsx
const HomePage = () => {
  const [games, setGames] = useState([]);
  const [selectedGame, setSelectedGame] = useState(null);
  const [isLoading, setIsLoading] = useState(true);
  const [userPlan, setUserPlan] = useState('FREE');

  // Component structure
  return (
    <div className="min-h-screen bg-bg-primary">
      <Header />
      <div className="max-w-[600px] mx-auto">
        <HomeHeader />
        {userPlan === 'FREE' && <PremiumBanner />}
        <GamesList 
          games={games}
          onSelect={handleSelect}
        />
      </div>
    </div>
  );
};

// GameCard.jsx
const GameCard = ({ game, onSelect }) => {
  return (
    <div className={`game-card ${game.status === 'Em Breve' ? 'disabled' : ''}`}>
      <div className="flex items-center">
        <div className="game-image">
          <GameImage src={game.imagem} alt={game.nome} />
        </div>
        
        <div className="flex-1 ml-5">
          <h3 className="text-xl font-bold text-white mb-2">{game.nome}</h3>
          <p className="text-sm text-white/70">{game.descricao}</p>
        </div>
        
        <div className="arrow-icon">
          <ArrowForwardIcon />
        </div>
      </div>
      
      {game.status && (
        <div className="status-badge">{game.status}</div>
      )}
    </div>
  );
};

// PremiumBanner.jsx
const PremiumBanner = () => {
  return (
    <div className="banner-premium mx-4 my-2">
      <div className="flex items-center h-full">
        <img 
          src="/assets/images/dados.png" 
          alt="Dados" 
          className="h-full"
        />
        <div className="flex-1 text-right pr-4">
          <p className="text-lg text-white">Seja premium e destrave</p>
          <h3 className="text-lg font-bold text-white">TODOS OS JOGOS</h3>
        </div>
      </div>
    </div>
  );
};
``` 