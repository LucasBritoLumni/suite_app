# Contexto de Players (Players Context) - Suite App

Este contexto gerencia a adição, edição e remoção de jogadores para partidas no aplicativo Suite, permitindo que os usuários configurem a lista de participantes antes de iniciar uma partida.

## 📁 Estrutura do Contexto

```
lib/contexts/players/
├── api/
│   └── api_player.dart        # API de jogadores
├── controller/
│   └── player_controller.dart # Controlador de jogadores
├── page/
│   └── player_page.dart       # Página de gerenciamento de jogadores
└── players-readme.md          # Esta documentação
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

// Gênero
gradientPurple1: #FF6B9D     // RGB(255, 107, 157) - Feminino
gradientOrange1: #FF9B6B     // RGB(255, 155, 107) - Masculino
```

#### **Gradientes**
```dart
// Gradiente Principal (Botões)
gradient1: #F76F94           // RGB(247, 111, 148)
gradient2: #F33C60           // RGB(243, 60, 96)

// Gradiente de Fundo
bgGradient: [
  bgPrimary.withValues(alpha: 0.0),
  bgPrimary,
  bgPrimary
]

// Gradiente de Cards
cardGradient: [
  bgCard,
  bgCard.withValues(alpha: 0.8)
]

// Gradiente de Avatar
avatarGradient: [
  primaryDark,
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
// Título Principal
mainTitle: {
  fontSize: 28px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Subtítulo
subtitle: {
  fontSize: 16px,
  color: white.withValues(alpha: 0.8)
}

// Título de Card Vazio
emptyCardTitle: {
  fontSize: 20px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Descrição de Card Vazio
emptyCardDescription: {
  fontSize: 14px,
  color: white.withValues(alpha: 0.7)
}

// Nome do Jogador
playerName: {
  fontSize: 18px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Label do Jogador
playerLabel: {
  fontSize: 12px,
  fontWeight: 500,
  color: white.withValues(alpha: 0.6)
}
```

### 🧩 Componentes UI

#### **Header Moderno**
```dart
// Header com Animações
header: {
  padding: EdgeInsets.all(24.0),
  child: Column {
    children: [
      SizedBox(height: 20),
      AppText.title(
        text: 'Adicione seus Jogadores',
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.white
      ),
      SizedBox(height: 8),
      Text(
        'Adicione quantos jogadores você quiser',
        style: TextStyle(
          fontSize: 16,
          color: Colors.white.withValues(alpha: 0.8)
        ),
        textAlign: TextAlign.center
      )
    ]
  }
}
```

#### **Estado Vazio**
```dart
// Card de Estado Vazio
emptyStateCard: {
  margin: EdgeInsets.symmetric(vertical: 40),
  padding: EdgeInsets.all(32),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        bgCard,
        bgCard.withValues(alpha: 0.8)
      ]
    ),
    borderRadius: BorderRadius.all(Radius.circular(24)),
    boxShadow: [
      BoxShadow(
        color: Colors.black,
        blurRadius: 15,
        offset: Offset(0, 8)
      )
    ]
  ),
  child: Column {
    children: [
      // Ícone de jogador vazio
      Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: primaryDark.withValues(alpha: 0.1),
          borderRadius: BorderRadius.all(Radius.circular(20))
        ),
        child: Icon(
          FontAwesomeIcons.userPlus,
          color: primaryRegular,
          size: 40
        )
      ),
      SizedBox(height: 24),
      AppText.title(
        text: 'Nenhum jogador adicionado!',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white
      ),
      SizedBox(height: 12),
      Text(
        'Comece adicionando o primeiro jogador para começar a jogar',
        style: TextStyle(
          fontSize: 14,
          color: Colors.white.withValues(alpha: 0.7)
        ),
        textAlign: TextAlign.center
      ),
      SizedBox(height: 32),
      AppButtons.suiteButton(
        title: 'Adicionar Jogador',
        onTap: () => _showAddPlayerDialog(controller)
      )
    ]
  }
}
```

#### **Card de Jogador**
```dart
// Card Individual de Jogador
playerCard: {
  margin: EdgeInsets.only(bottom: 16),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        bgCard,
        bgCard.withValues(alpha: 0.8)
      ]
    ),
    borderRadius: BorderRadius.all(Radius.circular(20)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.1),
        blurRadius: 10,
        offset: Offset(0, 5)
      ),
      BoxShadow(
        color: primaryDark.withValues(alpha: 0.1),
        blurRadius: 20,
        offset: Offset(0, -2)
      )
    ]
  ),
  child: Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.all(Radius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Row {
          children: [
            // Avatar do jogador
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    primaryDark,
                    primaryRegular
                  ]
                ),
                borderRadius: BorderRadius.all(Radius.circular(15)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 8,
                    offset: Offset(0, 4)
                  )
                ]
              ),
              child: Icon(
                FontAwesomeIcons.gamepad,
                color: Colors.white,
                size: 24
              )
            ),
            SizedBox(width: 16),
            // Informações do jogador
            Expanded {
              child: Column {
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Jogador ${index + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.6),
                      fontWeight: FontWeight.w500
                    )
                  ),
                  SizedBox(height: 4),
                  Text(
                    player['jogador'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis
                  )
                ]
              }
            },
            // Botão de remover
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                borderRadius: BorderRadius.all(Radius.circular(12))
              ),
              child: IconButton(
                onPressed: () => controller.removePlayer(player),
                icon: Icon(
                  FontAwesomeIcons.trash,
                  size: 18,
                  color: Colors.red.withValues(alpha: 0.8)
                ),
                padding: EdgeInsets.zero
              )
            )
          ]
        }
      )
    }
  }
}
```

#### **Botão Flutuante**
```dart
// Botão de Continuar
floatingButton: {
  position: Positioned(
    bottom: 0,
    left: 0,
    right: 0,
    child: Container(
      padding: EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            bgPrimary.withValues(alpha: 0.0),
            bgPrimary,
            bgPrimary
          ]
        )
      ),
      child: AppButtons.suiteButtonWithLoadingAndDisable(
        isLoading: controller.isLoadingButton,
        enable: controller.listPlayers.length >= 2,
        title: 'Continuar',
        onTap: () => controller.goToPage()
      )
    )
  )
}
```

#### **Diálogo de Adicionar Jogador**
```dart
// Diálogo de Adicionar Jogador
addPlayerDialog: {
  constraints: BoxConstraints(maxWidth: 500, maxHeight: 350),
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(9),
    color: bgCard
  ),
  child: Padding(
    padding: EdgeInsets.all(12.0),
    child: Column {
      children: [
        // Botão de fechar
        Row {
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconButton(
              onPressed: onTapClose,
              icon: Icon(
                Icons.close,
                size: 33,
                color: white
              )
            )
          ]
        },
        Spacer(),
        // Campo de entrada
        AppFormInputFieldWithIcon(
          controller: textEditingController,
          iconPrefix: FontAwesomeIcons.gamepad,
          maxLines: 1,
          labelText: 'Adicionar jogador',
          inputBorder: InputBorder.none,
          keyboardType: TextInputType.emailAddress
        ),
        // Seleção de gênero
        AppText.title(text: 'Selecione um'),
        SizedBox(
          width: 100,
          child: Row {
            children: [
              IconButton(
                onPressed: onTap2,
                icon: Icon(
                  FontAwesomeIcons.venus,
                  color: generSelected.value == 2 
                    ? gradientPurple1 
                    : white,
                  size: 33
                )
              ),
              IconButton(
                onPressed: onTap1,
                icon: Icon(
                  FontAwesomeIcons.mars,
                  color: generSelected.value == 1 
                    ? gradientOrange1 
                    : white,
                  size: 33
                )
              )
            ]
          }
        ),
        AppSpacer.spacerHeight(height: 21),
        AppButtons.suiteButtonWithLoading(
          title: playerExist ? 'Editar jogador' : 'Adicionar jogador',
          onTap: onTap,
          isLoading: isLoading.value
        ),
        AppSpacer.spacerHeight(),
        Spacer()
      ]
    }
  )
}
```

## 📱 Estrutura da Página

### **PlayersPage**

#### **Layout Estrutural**
```dart
Scaffold {
  appBar: AppAppBar.appBarBackWithAccount(
    onTap: () => Get.back()
  ),
  backgroundColor: bgPrimary,
  body: SafeArea {
    child: AnimatedBuilder {
      animation: Listenable.merge([_fadeController, _slideController]),
      builder: (context, child) {
        return Container {
          constraints: BoxConstraints(maxWidth: 600),
          child: Stack {
            children: [
              CustomScrollView {
                slivers: [
                  // Header moderno
                  SliverToBoxAdapter {
                    child: FadeTransition {
                      opacity: _fadeAnimation,
                      child: SlideTransition {
                        position: _slideAnimation,
                        child: Container {
                          padding: EdgeInsets.all(24.0),
                          child: Column {
                            children: [
                              SizedBox(height: 20),
                              AppText.title(
                                text: 'Adicione seus Jogadores',
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Adicione quantos jogadores você quiser',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white.withValues(alpha: 0.8)
                                ),
                                textAlign: TextAlign.center
                              )
                            ]
                          }
                        }
                      }
                    }
                  },
                  
                  // Conteúdo principal
                  SliverToBoxAdapter {
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: controller.listPlayers.isEmpty
                        ? _buildEmptyState(controller)
                        : _buildPlayersList(controller)
                    )
                  },
                  
                  // Espaço extra no final
                  SliverToBoxAdapter {
                    child: SizedBox(height: 100)
                  }
                ]
              },
              
              // Botão flutuante
              Positioned {
                bottom: 0,
                left: 0,
                right: 0,
                child: Container {
                  padding: EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        bgPrimary.withValues(alpha: 0.0),
                        bgPrimary,
                        bgPrimary
                      ]
                    )
                  ),
                  child: AppButtons.suiteButtonWithLoadingAndDisable(
                    isLoading: controller.isLoadingButton,
                    enable: controller.listPlayers.length >= 2,
                    title: 'Continuar',
                    onTap: () => controller.goToPage()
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

#### **Animações**
```dart
// Configuração de Animações
_setupAnimations: {
  _fadeController = AnimationController(
    duration: Duration(milliseconds: 800),
    vsync: this
  ),
  
  _slideController = AnimationController(
    duration: Duration(milliseconds: 600),
    vsync: this
  ),
  
  _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
    CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut)
  ),
  
  _slideAnimation = Tween<Offset>(
    begin: Offset(0, 0.3), 
    end: Offset.zero
  ).animate(
    CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic)
  ),
  
  // Inicia animações
  _fadeController.forward(),
  Future.delayed(Duration(milliseconds: 200), () {
    if (mounted) _slideController.forward()
  })
}
```

#### **Animação de Cards**
```dart
// Animação de Cards de Jogador
cardAnimation: {
  final animationDelay = index * 100,
  
  return TweenAnimationBuilder<double>(
    duration: Duration(milliseconds: 600 + animationDelay),
    tween: Tween(begin: 0.0, end: 1.0),
    builder: (context, value, child) {
      return Transform.scale(
        scale: 0.8 + (0.2 * value),
        child: Opacity(
          opacity: value,
          child: playerCard
        )
      )
    }
  )
}
```

#### **Espaçamentos e Dimensões**
```dart
// Margens e Padding
pagePadding: 24px
contentPadding: 16px
cardPadding: 20px
dialogPadding: 12px

// Dimensões de Container
maxContainerWidth: 600px
maxDialogWidth: 500px
maxDialogHeight: 350px

// Dimensões de Componentes
avatarSize: 50px
iconSize: 24px
buttonSize: 40px
emptyIconSize: 80px

// Bordas
cardBorderRadius: 20px
avatarBorderRadius: 15px
buttonBorderRadius: 12px
dialogBorderRadius: 9px
emptyCardBorderRadius: 24px

// Sombras
cardShadow: {
  color: Colors.black.withValues(alpha: 0.1),
  blurRadius: 10,
  offset: Offset(0, 5)
}
cardShadowSecondary: {
  color: primaryDark.withValues(alpha: 0.1),
  blurRadius: 20,
  offset: Offset(0, -2)
}
emptyCardShadow: {
  color: Colors.black,
  blurRadius: 15,
  offset: Offset(0, 8)
}
```

## 🎯 Funcionalidades Principais

### 1. **Gerenciamento de Jogadores**
- Adição de novos jogadores
- Edição de jogadores existentes
- Remoção de jogadores
- Validação de dados obrigatórios

### 2. **Seleção de Gênero**
- Ícones de gênero (masculino/feminino)
- Cores específicas por gênero
- Validação de seleção obrigatória

### 3. **Persistência de Dados**
- Armazenamento local (SharedPreferences)
- Sincronização com API
- Backup de dados offline

### 4. **Validações**
- Mínimo de 2 jogadores para continuar
- Campos obrigatórios preenchidos
- Validação de gênero selecionado

### 5. **Animações e UX**
- Animações de entrada suaves
- Feedback visual de interações
- Estados de loading apropriados

## 🔧 Componentes

### PlayerController
Controlador principal que gerencia toda a lógica de jogadores.

**Principais métodos:**
- `setPlayer()` - Adiciona novo jogador
- `editPlayer()` - Edita jogador existente
- `removePlayer(value)` - Remove jogador
- `setGener(int value)` - Define gênero
- `getPlayers()` - Carrega jogadores da API/local
- `setPlayerApi()` - Adiciona jogador via API
- `registerPlayer()` - Registra jogador na API
- `goToPage()` - Navega para próxima página

**Estados gerenciados:**
- `isLoading` - Estado de carregamento geral
- `isLoadingButton` - Estado de loading do botão
- `isLoadingButtonCreate` - Estado de loading de criação
- `listPlayers` - Lista de jogadores
- `gener` - Gênero selecionado (RxInt)
- `edit` - Índice do jogador sendo editado
- `idPartida` - ID da partida atual

### PlayerApi
Classe responsável por todas as chamadas à API de jogadores.

**Endpoints principais:**
- `POST /api/Partidas/RegistrarParticipante` - Registra jogador
- `GET /api/Partidas/ListarParticipantes` - Lista jogadores

**Parâmetros:**
- `token` - Token de autenticação
- `nome` - Nome do jogador
- `genero` - Gênero do jogador (1=masc, 2=fem)
- `partidaId` - ID da partida

### Estrutura de Dados
```dart
// Jogador
{
  'jogador': String,    // Nome do jogador
  'genero': int         // 1 = masculino, 2 = feminino
}

// Resposta da API
{
  'nome': String,       // Nome do jogador
  'genero': int         // Gênero do jogador
}
```

## 🔐 Segurança e Validações

### Validações de Entrada
- Nome do jogador obrigatório
- Gênero obrigatório (1 ou 2)
- Mínimo de 2 jogadores para continuar
- Máximo de caracteres no nome

### Validações de Token
- Verificação de token expirado
- Redirecionamento para login se necessário
- Validação de autenticação

### Tratamento de Erros
- Estados de loading apropriados
- Mensagens de erro específicas
- Fallbacks para dados offline
- Retry automático de operações

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente na página
GetBuilder<PlayerController>(
  init: PlayerController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Adicionar Jogador
```dart
// Define gênero
controller.setGener(1); // 1 = masculino, 2 = feminino

// Define nome
controller.textEditingController.text = "Nome do Jogador";

// Adiciona jogador
await controller.setPlayer();
```

### 3. Editar Jogador
```dart
// Seleciona jogador para edição
controller.selectPlayer("Nome Atual", index);

// Modifica dados
controller.textEditingController.text = "Novo Nome";
controller.setGener(2);

// Salva edição
controller.editPlayer();
```

### 4. Remover Jogador
```dart
// Remove jogador da lista
controller.removePlayer(playerMap);
```

### 5. Carregar Jogadores
```dart
// Carrega jogadores automaticamente no onInit
await controller.getPlayers();
```

### 6. Navegar para Próxima Página
```dart
// Valida e navega para partida
controller.goToPage();
```

## 🔄 Fluxo de Funcionamento

1. **Inicialização**
   - Carrega jogadores da API
   - Se API vazia, carrega do local
   - Sincroniza dados locais com API
   - Exibe loading state

2. **Adição de Jogador**
   - Abre diálogo de adição
   - Valida campos obrigatórios
   - Registra na API
   - Salva localmente
   - Atualiza lista

3. **Edição de Jogador**
   - Seleciona jogador existente
   - Abre diálogo de edição
   - Valida alterações
   - Atualiza dados
   - Sincroniza com API

4. **Remoção de Jogador**
   - Remove da lista local
   - Atualiza SharedPreferences
   - Valida mínimo de jogadores

5. **Navegação**
   - Valida mínimo de 2 jogadores
   - Navega para página de partida
   - Passa ID da partida

## 🛠️ Dependências

- `get` - Gerenciamento de estado
- `http` - Requisições HTTP
- `shared_preferences` - Armazenamento local
- `font_awesome_flutter` - Ícones
- `flutter/material.dart` - Widgets e animações

## 📝 Notas de Desenvolvimento

### Animações
- Fade in/out suave
- Slide up para conteúdo
- Scale animation para cards
- Staggered animations para lista

### Performance
- Lazy loading de componentes
- Otimização de rebuilds
- Gerenciamento de memória
- Cache local eficiente

### Acessibilidade
- Suporte a screen readers
- Contraste adequado
- Tamanhos de toque apropriados
- Navegação por teclado

## 🔧 Manutenção

### Adicionando Novos Campos
1. Atualize a estrutura de dados
2. Modifique validações
3. Atualize API endpoints
4. Teste persistência local

### Modificando Validações
1. Ajuste as regras de validação
2. Modifique mensagens de erro
3. Teste cenários edge cases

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
  
  /* Cores de Gênero */
  --gradient-purple1: #FF6B9D;
  --gradient-orange1: #FF9B6B;
  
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
  --spacing-xxl: 32px;
  
  /* Bordas */
  --border-radius-sm: 9px;
  --border-radius-md: 12px;
  --border-radius-lg: 15px;
  --border-radius-xl: 20px;
  --border-radius-xxl: 24px;
  
  /* Dimensões */
  --max-container-width: 600px;
  --max-dialog-width: 500px;
  --max-dialog-height: 350px;
  --avatar-size: 50px;
  --icon-size: 24px;
  --button-size: 40px;
  --empty-icon-size: 80px;
  
  /* Sombras */
  --shadow-card: 0 5px 10px rgba(0, 0, 0, 0.1);
  --shadow-card-secondary: 0 -2px 20px rgba(196, 3, 64, 0.1);
  --shadow-empty-card: 0 8px 15px rgba(0, 0, 0, 1);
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

.gradient-purple1 { color: #FF6B9D; }
.gradient-orange1 { color: #FF9B6B; }

/* Gradientes */
.bg-gradient-primary {
  background: linear-gradient(to bottom, #F60938, #C40340);
}

.bg-gradient-card {
  background: linear-gradient(to bottom right, var(--bg-card), rgba(28, 28, 28, 0.8));
}

.bg-gradient-avatar {
  background: linear-gradient(to bottom, #C40340, #F60938);
}

.bg-gradient-floating {
  background: linear-gradient(to bottom, transparent, var(--bg-primary), var(--bg-primary));
}

/* Componentes */
.main-container {
  @apply max-w-[600px] mx-auto;
}

.header-section {
  @apply px-6 py-6 text-center;
}

.main-title {
  @apply text-2xl font-bold text-white mb-2;
}

.subtitle {
  @apply text-base text-white/80;
}

.empty-card {
  @apply my-10 p-8 bg-gradient-card rounded-3xl shadow-empty-card;
}

.empty-icon {
  @apply w-20 h-20 bg-primary-dark/10 rounded-2xl flex items-center justify-center;
}

.empty-title {
  @apply text-xl font-bold text-white mt-6 mb-3;
}

.empty-description {
  @apply text-sm text-white/70 text-center;
}

.player-card {
  @apply mb-4 bg-gradient-card rounded-2xl shadow-card hover:shadow-lg transition-shadow;
}

.player-card-content {
  @apply p-5 flex items-center;
}

.player-avatar {
  @apply w-12 h-12 bg-gradient-avatar rounded-2xl shadow-lg flex items-center justify-center;
}

.player-info {
  @apply flex-1 ml-4;
}

.player-label {
  @apply text-xs font-medium text-white/60;
}

.player-name {
  @apply text-lg font-bold text-white truncate;
}

.remove-button {
  @apply w-10 h-10 bg-red-500/10 rounded-xl flex items-center justify-center;
}

.floating-button {
  @apply fixed bottom-0 left-0 right-0 p-6 bg-gradient-floating;
}

.dialog-container {
  @apply max-w-[500px] max-h-[350px] bg-bg-card rounded-lg p-3;
}

.gender-selection {
  @apply flex justify-center space-x-4;
}

.gender-button {
  @apply w-12 h-12 flex items-center justify-center;
}

.gender-button.active-female {
  @apply text-gradient-purple1;
}

.gender-button.active-male {
  @apply text-gradient-orange1;
}

.gender-button.inactive {
  @apply text-white;
}
```

### React/Next.js Component Structure
```jsx
// PlayersPage.jsx
const PlayersPage = () => {
  const [isLoading, setIsLoading] = useState(true);
  const [players, setPlayers] = useState([]);
  const [selectedGender, setSelectedGender] = useState(0);
  const [showDialog, setShowDialog] = useState(false);

  // Component structure
  return (
    <div className="min-h-screen bg-bg-primary">
      <Header />
      <div className="main-container">
        <AnimatedContent>
          {players.length === 0 ? (
            <EmptyState onAddPlayer={() => setShowDialog(true)} />
          ) : (
            <PlayersList 
              players={players} 
              onRemovePlayer={handleRemovePlayer}
              onAddMore={() => setShowDialog(true)}
            />
          )}
        </AnimatedContent>
      </div>
      <FloatingButton 
        enabled={players.length >= 2}
        onContinue={handleContinue}
      />
      {showDialog && (
        <AddPlayerDialog
          onClose={() => setShowDialog(false)}
          onAddPlayer={handleAddPlayer}
          selectedGender={selectedGender}
          onGenderChange={setSelectedGender}
        />
      )}
    </div>
  );
};

// Header.jsx
const Header = () => {
  return (
    <div className="header-section">
      <h1 className="main-title">Adicione seus Jogadores</h1>
      <p className="subtitle">Adicione quantos jogadores você quiser</p>
    </div>
  );
};

// EmptyState.jsx
const EmptyState = ({ onAddPlayer }) => {
  return (
    <div className="empty-card">
      <div className="empty-icon">
        <UserPlusIcon className="w-10 h-10 text-primary-regular" />
      </div>
      <h2 className="empty-title">Nenhum jogador adicionado!</h2>
      <p className="empty-description">
        Comece adicionando o primeiro jogador para começar a jogar
      </p>
      <button 
        className="btn-primary w-full mt-8"
        onClick={onAddPlayer}
      >
        Adicionar Jogador
      </button>
    </div>
  );
};

// PlayersList.jsx
const PlayersList = ({ players, onRemovePlayer, onAddMore }) => {
  return (
    <div className="space-y-4">
      {players.map((player, index) => (
        <PlayerCard
          key={index}
          player={player}
          index={index}
          onRemove={() => onRemovePlayer(player)}
        />
      ))}
      <button 
        className="btn-secondary w-full"
        onClick={onAddMore}
      >
        Adicionar mais jogadores
      </button>
    </div>
  );
};

// PlayerCard.jsx
const PlayerCard = ({ player, index, onRemove }) => {
  return (
    <div className="player-card">
      <div className="player-card-content">
        <div className="player-avatar">
          <GamepadIcon className="w-6 h-6 text-white" />
        </div>
        <div className="player-info">
          <p className="player-label">Jogador {index + 1}</p>
          <h3 className="player-name">{player.name}</h3>
        </div>
        <button 
          className="remove-button"
          onClick={onRemove}
        >
          <TrashIcon className="w-4 h-4 text-red-500/80" />
        </button>
      </div>
    </div>
  );
};

// FloatingButton.jsx
const FloatingButton = ({ enabled, onContinue }) => {
  return (
    <div className="floating-button">
      <button 
        className={`btn-primary w-full ${!enabled ? 'opacity-50 cursor-not-allowed' : ''}`}
        disabled={!enabled}
        onClick={onContinue}
      >
        Continuar
      </button>
    </div>
  );
};

// AddPlayerDialog.jsx
const AddPlayerDialog = ({ onClose, onAddPlayer, selectedGender, onGenderChange }) => {
  const [playerName, setPlayerName] = useState('');

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center p-4 z-50">
      <div className="dialog-container">
        <div className="flex justify-end">
          <button onClick={onClose}>
            <XIcon className="w-8 h-8 text-white" />
          </button>
        </div>
        
        <div className="flex-1 flex flex-col justify-center">
          <input
            type="text"
            placeholder="Adicionar jogador"
            value={playerName}
            onChange={(e) => setPlayerName(e.target.value)}
            className="input-field mb-4"
          />
          
          <p className="text-white text-center mb-4">Selecione um</p>
          
          <div className="gender-selection">
            <button
              className={`gender-button ${selectedGender === 2 ? 'active-female' : 'inactive'}`}
              onClick={() => onGenderChange(2)}
            >
              <VenusIcon className="w-8 h-8" />
            </button>
            <button
              className={`gender-button ${selectedGender === 1 ? 'active-male' : 'inactive'}`}
              onClick={() => onGenderChange(1)}
            >
              <MarsIcon className="w-8 h-8" />
            </button>
          </div>
          
          <button 
            className="btn-primary w-full mt-6"
            onClick={() => onAddPlayer(playerName, selectedGender)}
          >
            Adicionar jogador
          </button>
        </div>
      </div>
    </div>
  );
};
``` 