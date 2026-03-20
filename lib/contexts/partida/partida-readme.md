# Contexto de Partida (Partida Context) - Suite App

Este contexto gerencia a execução de partidas no aplicativo Suite, permitindo que os usuários joguem diferentes tipos de jogos (Baralho, Raspadinha, Roleta) com sentenças, desafios e interações.

## 📁 Estrutura do Contexto

```
lib/contexts/partida/
├── api/
│   └── partida_api.dart       # API de partidas
├── controller/
│   ├── partida_controller.dart # Controlador principal de partidas
│   └── partida_controller_copy.dart # Backup do controlador
├── model/
│   ├── partida_model.dart     # Modelo de dados de partida
│   └── sentencas_model.dart   # Modelo de dados de sentenças
├── page/
│   └── partida_page.dart      # Página de execução da partida
└── partida-readme.md          # Esta documentação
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

// Gradiente de Fundo
bgGradient: [
  bgPrimary.withValues(alpha: 0.2),
  bgPrimary.withValues(alpha: 0.1)
]

// Gradiente de Manchas Artísticas
artisticBlobGradient: [
  primaryDark.withValues(alpha: 0.5),
  primaryDark.withValues(alpha: 0.2)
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
  fontSize: 21px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Títulos de Turno
turnTitle: {
  fontSize: 18px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white
}

// Nome do Jogador
playerName: {
  fontSize: 21px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Título de Finalização
finishTitle: {
  fontSize: 21px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}
```

### 🧩 Componentes UI

#### **Background Artístico**
```dart
// Background com Manchas
artisticBackground: {
  base: Container(
    width: double.infinity,
    height: double.infinity,
    color: bgPrimary
  ),
  blobs: [
    // Mancha superior esquerda
    Positioned(
      top: -50,
      left: -80,
      child: Container(
        width: 220,
        height: 220,
        decoration: BoxDecoration(
          color: primaryDark.withValues(alpha: 0.5),
          shape: BoxShape.circle
        )
      )
    ),
    // Mancha superior direita
    Positioned(
      top: 80,
      right: -80,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: primaryDark.withValues(alpha: 0.2),
          shape: BoxShape.circle
        )
      )
    ),
    // Mancha inferior esquerda
    Positioned(
      bottom: 150,
      left: -70,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: primaryDark.withValues(alpha: 0.2),
          shape: BoxShape.circle
        )
      )
    ),
    // Mancha inferior direita
    Positioned(
      bottom: -20,
      right: -90,
      child: Container(
        width: 210,
        height: 210,
        decoration: BoxDecoration(
          color: primaryDark.withValues(alpha: 0.5),
          shape: BoxShape.circle
        )
      )
    )
  ],
  backdropFilter: ImageFilter.blur(sigmaX: 80.0, sigmaY: 80.0),
  overlay: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      bgPrimary.withValues(alpha: 0.2),
      bgPrimary.withValues(alpha: 0.1)
    ]
  )
}
```

#### **Container Principal**
```dart
// Container de Conteúdo
mainContainer: {
  constraints: BoxConstraints(maxWidth: 500),
  child: ListView(
    physics: typeGame == TypeGame.baralho ? null : NeverScrollableScrollPhysics()
  )
}
```

#### **Botão de Próxima Rodada**
```dart
// Botão de Continuar
nextRoundButton: {
  title: 'Ir para próxima',
  isLoading: false,
  onTap: () => controller.finishAny()
}
```

## 📱 Estrutura da Página

### **PartidaPage**

#### **Layout Estrutural**
```dart
PopScope {
  canPop: false,
  child: Scaffold {
    appBar: AppAppBar.appBarBackPartida(
      onTap: () => Get.back(),
      elevation: 0,
      color: Colors.transparent,
      onTapQuestion: () {}
    ),
    backgroundColor: bgPrimary,
    body: Stack {
      children: [
        // Background artístico (opcional)
        // _buildArtisticBackground(),
        
        // Conteúdo principal
        SafeArea {
          child: Column {
            children: [
              Expanded {
                child: Center {
                  child: Container {
                    constraints: maxWidth: 500,
                    child: ListView {
                      physics: typeGame == TypeGame.baralho ? null : NeverScrollableScrollPhysics(),
                      children: [
                        AppSpacer.spacerHeight(),
                        
                        // Título do Turno
                        Center {
                          child: AppText.title(
                            text: 'É A SUA VEZ:',
                            fontSize: 18,
                            fontWeight: FontWeight.w400
                          )
                        },
                        
                        // Nome do Jogador
                        Center {
                          child: AppText.title(
                            text: typeGame == TypeGame.raspadinha 
                              ? playersList[playerRapadinha] 
                              : executor,
                            fontSize: 21
                          )
                        },
                        
                        // Componente do Jogo
                        AppConversor.gameRounded(
                          typeGame: typeGame,
                          context: context
                        ),
                        
                        // Seção de Finalização
                        Visibility {
                          visible: finish,
                          child: Column {
                            children: [
                              AppSpacer.spacerHeight(height: 21),
                              Center {
                                child: AppText.title(
                                  text: 'RODADA FINALIZADA',
                                  fontSize: 21
                                )
                              },
                              AppSpacer.spacerWidth(),
                              AppButtons.suiteButtonWithLoading(
                                context: context,
                                title: 'Ir para próxima',
                                onTap: () => controller.finishAny(),
                                isLoading: false
                              )
                            ]
                          }
                        }
                      ]
                    }
                  }
                }
              }
            ]
          }
        }
      ]
    }
  }
}
```

#### **Background Artístico Detalhado**
```dart
_buildArtisticBackground: {
  return Stack {
    children: [
      // Base branca
      Container {
        width: double.infinity,
        height: double.infinity,
        color: bgPrimary
      },
      
      // Manchas de cor fixas
      Stack {
        children: _buildColorBlobs()
      },
      
      // BackdropFilter para criar o efeito blur
      BackdropFilter {
        filter: ImageFilter.blur(sigmaX: 80.0, sigmaY: 80.0),
        child: Container {
          width: double.infinity,
          height: double.infinity,
          color: Colors.transparent
        }
      },
      
      // Overlay sutil para suavizar ainda mais
      Container {
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration {
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              bgPrimary.withValues(alpha: 0.2),
              bgPrimary.withValues(alpha: 0.1)
            ]
          )
        }
      }
    ]
  }
}
```

#### **Manchas de Cor**
```dart
_buildColorBlobs: {
  return List<Widget> [
    // Mancha superior esquerda
    Positioned {
      top: -50,
      left: -80,
      child: Opacity {
        opacity: 0.7,
        child: Container {
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            color: primaryDark.withValues(alpha: 0.5),
            shape: BoxShape.circle
          )
        }
      }
    },
    
    // Mancha superior direita
    Positioned {
      top: 80,
      right: -80,
      child: Opacity {
        opacity: 0.8,
        child: Container {
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: primaryDark.withValues(alpha: 0.2),
            shape: BoxShape.circle
          )
        }
      }
    },
    
    // Mancha inferior esquerda
    Positioned {
      bottom: 150,
      left: -70,
      child: Opacity {
        opacity: 0.8,
        child: Container {
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: primaryDark.withValues(alpha: 0.2),
            shape: BoxShape.circle
          )
        }
      }
    },
    
    // Mancha inferior direita
    Positioned {
      bottom: -20,
      right: -90,
      child: Opacity {
        opacity: 0.6,
        child: Container {
          width: 210,
          height: 210,
          decoration: BoxDecoration(
            color: primaryDark.withValues(alpha: 0.5),
            shape: BoxShape.circle
          )
        }
      }
    }
  ]
}
```

#### **Espaçamentos e Dimensões**
```dart
// Margens e Padding
pagePadding: 24px
sectionSpacing: 21px
titleSpacing: 8px
contentSpacing: 12px

// Dimensões de Container
maxContainerWidth: 500px
blobSize: 200-220px
blobOpacity: 0.6-0.8

// Background
blurSigma: 80.0
overlayAlpha: 0.1-0.2
```

## 🎯 Funcionalidades Principais

### 1. **Execução de Partidas**
- Carregamento de rodadas da API
- Exibição de sentenças e desafios
- Controle de turnos dos jogadores
- Finalização de rodadas

### 2. **Tipos de Jogos**
- **Baralho**: Cartas com sentenças e desafios
- **Raspadinha**: Sentenças raspadas com complementos
- **Roleta**: Sentenças com rotação aleatória

### 3. **Sistema de Turnos**
- Controle de executor e receptor
- Alternância automática de jogadores
- Validação de sentenças já utilizadas
- Finalização automática da partida

### 4. **Sistema de Raspadinha**
- Controle de sentenças raspadas
- Gerenciamento de complementos
- Validação de IDs já utilizados
- Popup com sentenças selecionadas

### 5. **Avaliação e Feedback**
- Sistema de avaliação (0-5)
- Controle de hate/dislike
- Feedback visual de interações
- Persistência de avaliações

## 🔧 Componentes

### PartidaController
Controlador principal que gerencia toda a lógica de partidas.

**Principais métodos:**
- `getPartida()` - Busca rodada da API
- `setPartida()` - Configura partida inicial
- `setAny()` - Executa ações baseadas no tipo de jogo
- `roulesRaspadinha()` - Regras específicas da raspadinha
- `roulesComplementsRaspadinha()` - Regras de complementos
- `nextPlayer()` - Avança para próximo jogador
- `finishAny()` - Finaliza partida atual
- `setHate(index)` - Define avaliação do usuário

**Estados gerenciados:**
- `isLoading` - Estado de carregamento geral
- `isLoadingSentenca` - Estado de carregamento de sentenças
- `finish` - Estado de finalização
- `openDeck` - Estado do baralho aberto
- `complementoRaspadinhaStatus` - Estado de complementos
- `executor` - Nome do executor atual
- `receptor` - Nome do receptor atual
- `typeGame` - Tipo de jogo atual
- `playerRapadinha` - Índice do jogador atual na raspadinha

### PartidaApi
Classe responsável por todas as chamadas à API de partidas.

**Endpoints principais:**
- `POST /api/Rodadas/Proxima` - Busca próxima rodada

**Parâmetros:**
- `token` - Token de autenticação do usuário
- `partidaId` - ID da partida atual

### RodadaModel
Modelo de dados para rodadas.

**Propriedades:**
- `jogoId` - ID do jogo
- `jogoNome` - Nome do jogo
- `jogoChave` - Tipo do jogo (enum TypeGame)
- `interacoes` - Lista de interações/sentenças

### InterationModel
Modelo de dados para interações.

**Propriedades:**
- `executor` - Nome do executor
- `receptor` - Nome do receptor
- `sentenca` - Sentença/desafio

### SentencasModel
Modelo de dados para sentenças.

**Propriedades:**
- `id` - ID único da sentença
- `duracao` - Duração da sentença
- `descricao` - Descrição da sentença
- `tipo` - Tipo da sentença
- `categoria` - Categoria da sentença
- `complementos` - Lista de complementos
- `categoriaCor` - Cor da categoria
- `categoriaIcone` - Ícone da categoria

## 🔐 Segurança e Validações

### Validações de Token
- Verificação de token expirado
- Redirecionamento para login se necessário
- Validação de autenticação

### Validações de Jogos
- Verificação de tipo de jogo
- Validação de sentenças já utilizadas
- Controle de IDs raspados

### Tratamento de Erros
- Estados de loading apropriados
- Fallbacks para dados ausentes
- Mensagens de erro específicas

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente na página
GetBuilder<PartidaController>(
  init: PartidaController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Carregar Partida
```dart
// Carrega partida automaticamente no onInit
await controller.setPartida();
```

### 3. Executar Ação
```dart
// Executa ação baseada no tipo de jogo
controller.setAny(
  index: index,
  sentencasModel: sentenca,
  context: context,
  complementos: false
);
```

### 4. Avançar Jogador
```dart
// Avança para próximo jogador
await controller.nextPlayer();
```

### 5. Finalizar Partida
```dart
// Finaliza partida atual
controller.finishAny();
```

### 6. Definir Avaliação
```dart
// Define avaliação do usuário (0-5)
controller.setHate(rating);
```

## 🔄 Fluxo de Funcionamento

1. **Inicialização**
   - Carrega rodada da API
   - Configura tipo de jogo
   - Define executor e receptor
   - Exibe loading state

2. **Execução**
   - Renderiza componente do jogo
   - Aguarda interação do usuário
   - Valida sentenças utilizadas
   - Atualiza estado da partida

3. **Raspadinha**
   - Controla sentenças raspadas
   - Gerencia complementos
   - Alterna jogadores
   - Valida finalização

4. **Finalização**
   - Verifica condições de fim
   - Exibe botão de próxima rodada
   - Limpa estados da partida
   - Prepara próxima rodada

## 🛠️ Dependências

- `get` - Gerenciamento de estado
- `http` - Requisições HTTP
- `circular_countdown_timer` - Timer circular
- `tcard` - Controle de cards
- `flutter/material.dart` - Widgets e animações

## 📝 Notas de Desenvolvimento

### Animações
- Background artístico com manchas
- Efeitos de blur e overlay
- Transições suaves entre estados

### Performance
- Lazy loading de componentes
- Otimização de rebuilds
- Gerenciamento de memória

### Acessibilidade
- Suporte a screen readers
- Contraste adequado
- Tamanhos de toque apropriados

## 🔧 Manutenção

### Adicionando Novos Tipos de Jogo
1. Atualize o enum `TypeGame`
2. Modifique o `AppConversor.gameRounded`
3. Implemente regras específicas no controller
4. Teste a funcionalidade

### Modificando Regras
1. Ajuste as funções de regras no controller
2. Modifique a validação de estados
3. Teste em diferentes cenários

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
  --spacing-lg: 21px;
  --spacing-xl: 24px;
  
  /* Bordas */
  --border-radius-sm: 9px;
  --border-radius-md: 15px;
  --border-radius-lg: 20px;
  
  /* Dimensões */
  --max-container-width: 500px;
  --blob-size: 200px;
  --blur-sigma: 80px;
}
```

### Tailwind CSS Classes (Sugestão)
```css
/* Cores personalizadas para Tailwind */
.primary-regular { color: #F60938; }
.bg-primary-regular { background-color: #F60938; }
.border-primary-regular { border-color: #F60938; }

.primary-dark { color: #C40340; }
.bg-primary-dark { background-color: #C40340; }

/* Gradientes */
.bg-gradient-primary {
  background: linear-gradient(to bottom, #F60938, #C40340);
}

.bg-gradient-overlay {
  background: linear-gradient(to bottom, rgba(28, 28, 28, 0.2), rgba(28, 28, 28, 0.1));
}

/* Componentes */
.artistic-background {
  @apply relative w-full h-full overflow-hidden;
}

.artistic-blob {
  @apply absolute rounded-full opacity-60;
}

.artistic-blob.top-left {
  @apply -top-12 -left-20 w-56 h-56 bg-primary-dark/50;
}

.artistic-blob.top-right {
  @apply top-20 -right-20 w-50 h-50 bg-primary-dark/20;
}

.artistic-blob.bottom-left {
  @apply bottom-38 -left-18 w-50 h-50 bg-primary-dark/20;
}

.artistic-blob.bottom-right {
  @apply -bottom-5 -right-23 w-52 h-52 bg-primary-dark/50;
}

.backdrop-blur-artistic {
  backdrop-filter: blur(80px);
}

.main-container {
  @apply max-w-[500px] mx-auto;
}

.turn-title {
  @apply text-lg font-normal text-white text-center;
}

.player-name {
  @apply text-xl font-bold text-white text-center;
}

.finish-title {
  @apply text-xl font-bold text-white text-center;
}
```

### React/Next.js Component Structure
```jsx
// PartidaPage.jsx
const PartidaPage = () => {
  const [isLoading, setIsLoading] = useState(true);
  const [finish, setFinish] = useState(false);
  const [executor, setExecutor] = useState('');
  const [typeGame, setTypeGame] = useState(null);

  // Component structure
  return (
    <div className="min-h-screen bg-bg-primary">
      <ArtisticBackground />
      <div className="main-container">
        <PartidaHeader />
        <GameComponent type={typeGame} />
        {finish && <FinishSection />}
      </div>
    </div>
  );
};

// ArtisticBackground.jsx
const ArtisticBackground = () => {
  return (
    <div className="artistic-background">
      <div className="artistic-blob top-left"></div>
      <div className="artistic-blob top-right"></div>
      <div className="artistic-blob bottom-left"></div>
      <div className="artistic-blob bottom-right"></div>
      <div className="backdrop-blur-artistic absolute inset-0"></div>
      <div className="bg-gradient-overlay absolute inset-0"></div>
    </div>
  );
};

// PartidaHeader.jsx
const PartidaHeader = ({ executor, typeGame, playersList, playerRapadinha }) => {
  return (
    <div className="text-center py-6">
      <h2 className="turn-title">É A SUA VEZ:</h2>
      <h1 className="player-name">
        {typeGame === 'raspadinha' 
          ? playersList[playerRapadinha] 
          : executor}
      </h1>
    </div>
  );
};

// GameComponent.jsx
const GameComponent = ({ type }) => {
  switch (type) {
    case 'baralho':
      return <BaralhoComponent />;
    case 'raspadinha':
      return <RaspadinhaComponent />;
    case 'roleta':
      return <RoletaComponent />;
    default:
      return <div>Carregando...</div>;
  }
};

// FinishSection.jsx
const FinishSection = ({ onNext }) => {
  return (
    <div className="text-center py-6">
      <h2 className="finish-title">RODADA FINALIZADA</h2>
      <button 
        className="btn-primary mt-4"
        onClick={onNext}
      >
        Ir para próxima
      </button>
    </div>
  );
};
``` 