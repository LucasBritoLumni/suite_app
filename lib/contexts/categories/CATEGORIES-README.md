# Contexto de Categorias (Categories Context) - Suite App

Este contexto gerencia a seleção e exibição de categorias de jogos no aplicativo Suite, permitindo que os usuários escolham diferentes tipos de jogos para suas partidas.

## 📁 Estrutura do Contexto

```
lib/contexts/categories/
├── api/
│   └── categories_api.dart      # API de categorias
├── controller/
│   └── categories_controller.dart # Controlador principal de categorias
├── page/
│   └── categories_page.dart     # Página de seleção de categorias
└── README.md                    # Esta documentação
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

// Premium/VIP
amber: #FFA500               // RGB(255, 165, 0)
```

#### **Gradientes**
```dart
// Gradiente Principal (Botões)
gradient1: #F76F94           // RGB(247, 111, 148)
gradient2: #F33C60           // RGB(243, 60, 96)

// Gradiente de Fundo
bgGradient: [
  bgCard,
  bgCard.withValues(alpha: 0.8)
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

// Títulos de Categoria
categoryTitle: {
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
  color: white.withValues(alpha: 0.8)
}

// Texto de Categoria
categoryDescription: {
  fontSize: 14px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white.withValues(alpha: 0.7)
}

// Badges
badgeText: {
  fontSize: 12px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: black (VIP) / white (status)
}
```

### 🧩 Componentes UI

#### **Cards de Categoria**
```dart
// Card Moderno
modernCategoryCard: {
  margin: EdgeInsets.only(bottom: 16),
  padding: EdgeInsets.all(20),
  borderRadius: 20px,
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bgCard, bgCard.withValues(alpha: 0.8)]
  ),
  border: Border.all(
    color: primaryRegular (selected) / transparent (unselected),
    width: 2
  ),
  boxShadow: [
    BoxShadow(
      color: black.withValues(alpha: 0.1),
      blurRadius: 10,
      offset: Offset(0, 5)
    ),
    BoxShadow(
      color: primaryDark.withValues(alpha: 0.1),
      blurRadius: 20,
      offset: Offset(0, -2)
    )
  ]
}
```

#### **Checkbox Personalizado**
```dart
// Checkbox de Seleção
customCheckbox: {
  width: 24px,
  height: 24px,
  borderRadius: 6px,
  borderColor: primaryRegular (selected) / white.withValues(alpha: 0.3) (unselected),
  backgroundColor: primaryRegular (selected) / transparent (unselected),
  checkIcon: Icons.check,
  checkIconSize: 16px,
  checkIconColor: white
}
```

#### **Badges**
```dart
// Badge VIP
vipBadge: {
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  backgroundColor: amber,
  borderRadius: BorderRadius.only(
    topRight: Radius.circular(20),
    bottomLeft: Radius.circular(20)
  ),
  textColor: black
}

// Badge de Status
statusBadge: {
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  backgroundColor: primaryRegular,
  borderRadius: BorderRadius.only(
    topRight: Radius.circular(20),
    bottomLeft: Radius.circular(20)
  ),
  textColor: white
}

// Badge de Quantidade
quantityBadge: {
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
  backgroundColor: primaryRegular,
  borderRadius: BorderRadius.only(
    topLeft: Radius.circular(20),
    bottomRight: Radius.circular(20)
  ),
  textColor: bgPrimary
}
```

#### **Botão Flutuante**
```dart
// Botão Continuar
floatingButton: {
  position: Positioned(bottom: 0, left: 0, right: 0),
  padding: EdgeInsets.all(24),
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      bgPrimary.withValues(alpha: 0.0),
      bgPrimary,
      bgPrimary
    ]
  ),
  buttonHeight: 45px,
  borderRadius: 9px,
  gradient: LinearGradient(
    colors: [primaryRegular, primaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter
  )
}
```

## 📱 Estrutura da Página

### **CategoriesPage**

#### **Layout Estrutural**
```dart
Scaffold {
  appBar: AppAppBar.appBarBackWithAccount(),
  backgroundColor: bgPrimary,
  body: SafeArea {
    Container {
      constraints: maxWidth: 600,
      child: Stack {
        children: [
          // CustomScrollView com Slivers
          CustomScrollView {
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
                            text: 'Escolha suas Categorias',
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: white
                          ),
                          SizedBox(height: 8),
                          Text(
                            text: 'Selecione quantas categorias quiser',
                            style: descriptionStyle
                          )
                        ]
                      }
                    }
                  }
                }
              },
              
              // Lista de Categorias
              SliverPadding {
                padding: EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList {
                  delegate: SliverChildBuilderDelegate {
                    builder: (context, index) {
                      return _buildModernCategoryCard(
                        model: controller.listCategories[index],
                        index: index,
                        isSelected: controller.listIdsSelecteds.contains(model.id),
                        userPremium: controller.userPlan != "FREE",
                        onTap: () => controller.selectedGamesType(model.id)
                      );
                    }
                  }
                }
              },
              
              // Espaço Extra
              SliverToBoxAdapter {
                child: SizedBox(height: 100)
              }
            ]
          },
          
          // Botão Flutuante
          Positioned {
            bottom: 0,
            left: 0,
            right: 0,
            child: Container {
              padding: EdgeInsets.all(24),
              decoration: gradientDecoration,
              child: AppButtons.suiteButtonWithLoadingAndDisable(
                isLoading: controller.isLoadingButton,
                enable: controller.listIdsSelecteds.isNotEmpty,
                title: 'Continuar',
                onTap: () => controller.registerCategories()
              )
            }
          }
        ]
      }
    }
  }
}
```

#### **Card de Categoria Detalhado**
```dart
_buildModernCategoryCard: {
  return TweenAnimationBuilder {
    duration: Duration(milliseconds: 600 + (index * 100)),
    tween: Tween(begin: 0.0, end: 1.0),
    builder: (context, value, child) {
      return Transform.scale {
        scale: 0.8 + (0.2 * value),
        child: Opacity {
          opacity: value,
          child: Container {
            margin: EdgeInsets.only(bottom: 16),
            decoration: modernCardDecoration,
            child: Material {
              color: transparent,
              child: InkWell {
                borderRadius: BorderRadius.circular(20),
                onTap: onTap,
                child: Stack {
                  children: [
                    // Conteúdo Principal
                    Padding {
                      padding: EdgeInsets.all(20),
                      child: Row {
                        children: [
                          // Informações da Categoria
                          Expanded {
                            child: Column {
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Título
                                Text(
                                  text: model.nome,
                                  style: categoryTitleStyle
                                ),
                                SizedBox(height: 8),
                                // Descrição
                                Text(
                                  text: model.descricao,
                                  style: categoryDescriptionStyle
                                ),
                                SizedBox(height: 12)
                              ]
                            }
                          },
                          
                          // Checkbox
                          Container {
                            width: 24,
                            height: 24,
                            decoration: checkboxDecoration,
                            child: isSelected ? Icon(checkIcon) : null
                          }
                        ]
                      }
                    },
                    
                    // Badge VIP (se premium)
                    if (model.premium && !userPremium)
                      Positioned {
                        top: 0,
                        right: 0,
                        child: vipBadge
                      },
                    
                    // Badge de Status (se não disponível)
                    if (model.status != 'Disponível')
                      Positioned {
                        bottom: 0,
                        left: 0,
                        child: statusBadge
                      },
                    
                    // Badge de Quantidade
                    Positioned {
                      bottom: 0,
                      right: 0,
                      child: quantityBadge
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
```

#### **Espaçamentos e Dimensões**
```dart
// Margens e Padding
pagePadding: 24px
cardPadding: 20px
sectionSpacing: 16px
headerSpacing: 20px
titleSpacing: 8px
contentSpacing: 12px

// Dimensões de Container
maxContainerWidth: 600px
cardBorderRadius: 20px
checkboxSize: 24px
badgePadding: EdgeInsets.symmetric(horizontal: 12, vertical: 6)
buttonHeight: 45px

// Animações
fadeDuration: 800ms
slideDuration: 600ms
cardAnimationDelay: 100ms per card
```

## 🎯 Funcionalidades Principais

### 1. **Listagem de Categorias**
- Busca categorias disponíveis na API
- Exibe informações detalhadas de cada categoria
- Suporte a categorias premium e gratuitas
- Indicadores de status e quantidade

### 2. **Seleção Múltipla**
- Seleção de múltiplas categorias
- Checkbox personalizado com animações
- Validação de planos premium
- Contador de seleções

### 3. **Sistema Premium**
- Categorias exclusivas para usuários VIP
- Redirecionamento para página de pagamento
- Badge visual para categorias premium
- Verificação de plano do usuário

### 4. **Animações e UX**
- Animações de entrada suaves
- Transições de escala e opacidade
- Feedback visual de seleção
- Loading states

### 5. **Registro de Categorias**
- Envio das categorias selecionadas para API
- Validação de seleção mínima
- Redirecionamento para próxima etapa
- Tratamento de erros

## 🔧 Componentes

### CategoriesController
Controlador principal que gerencia toda a lógica de categorias.

**Principais métodos:**
- `getCategories()` - Busca categorias da API
- `selectedGamesType(value)` - Adiciona/remove seleção
- `registerCategories()` - Registra categorias selecionadas
- `getKeyInMemory()` - Obtém chave do jogo da memória
- `getPlanInMemorie()` - Obtém plano do usuário
- `getPopUp()` - Exibe popup de novidades

**Estados gerenciados:**
- `listCategories` - Lista de categorias disponíveis
- `listIdsSelecteds` - IDs das categorias selecionadas
- `isLoading` - Estado de carregamento geral
- `isLoadingButton` - Estado de carregamento do botão
- `userPlan` - Plano do usuário (FREE/PREMIUM)

### CategoriesApi
Classe responsável por todas as chamadas à API de categorias.

**Endpoints principais:**
- `POST /api/Categorias/Listar` - Lista categorias disponíveis
- `POST /api/Partidas/RegistrarCategorias` - Registra categorias selecionadas

**Parâmetros:**
- `jogosIds` - IDs dos jogos selecionados
- `appChave` - Chave do aplicativo
- `categoriasIds` - IDs das categorias selecionadas
- `partidaId` - ID da partida

### CategoriesModel
Modelo de dados para categorias.

**Propriedades:**
- `id` - ID único da categoria
- `nome` - Nome da categoria
- `descricao` - Descrição da categoria
- `quantidade` - Quantidade de jogos na categoria
- `status` - Status da categoria (Disponível, Em Breve, etc.)
- `premium` - Se é categoria premium
- `categoriaCor` - Cor da categoria
- `categoriaIcone` - Ícone da categoria

## 🔐 Segurança e Validações

### Validações de Plano
- Verificação de plano do usuário
- Bloqueio de categorias premium para usuários FREE
- Redirecionamento para upgrade

### Validações de Seleção
- Mínimo de uma categoria selecionada
- Máximo ilimitado de categorias
- Validação antes do registro

### Tratamento de Erros
- Mensagens de erro específicas
- Estados de loading apropriados
- Fallbacks para dados ausentes

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente na página
GetBuilder<CategoriesController>(
  init: CategoriesController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Buscar Categorias
```dart
// Busca categorias automaticamente no onInit
await controller.setListCategories();
```

### 3. Selecionar Categoria
```dart
// Adiciona ou remove categoria da seleção
controller.selectedGamesType(categoryId);
```

### 4. Registrar Categorias
```dart
// Registra categorias selecionadas
if (controller.listIdsSelecteds.isNotEmpty) {
  await controller.registerCategories();
}
```

### 5. Verificar Plano
```dart
// Verifica se usuário é premium
bool isPremium = controller.userPlan != "FREE";
```

## 🔄 Fluxo de Funcionamento

1. **Inicialização**
   - Carrega parâmetros da rota (ids, partidaId)
   - Obtém chave do jogo da memória
   - Verifica plano do usuário
   - Busca categorias da API

2. **Exibição**
   - Renderiza lista de categorias com animações
   - Aplica filtros de plano premium
   - Exibe badges de status e quantidade

3. **Seleção**
   - Usuário seleciona categorias desejadas
   - Sistema valida permissões premium
   - Atualiza estado de seleção

4. **Registro**
   - Valida seleção mínima
   - Envia dados para API
   - Redireciona para próxima etapa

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
- Staggered animation para lista

### Performance
- Lazy loading com SliverList
- Otimização de rebuilds
- Gerenciamento de memória

### Acessibilidade
- Suporte a screen readers
- Contraste adequado
- Tamanhos de toque apropriados

## 🔧 Manutenção

### Adicionando Novos Campos
1. Atualize o `CategoriesModel`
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
  --amber: #FFA500;
  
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
  --border-radius-sm: 6px;
  --border-radius-md: 9px;
  --border-radius-lg: 20px;
  
  /* Dimensões */
  --button-height: 45px;
  --checkbox-size: 24px;
  --max-container-width: 600px;
  --card-padding: 20px;
}
```

### Tailwind CSS Classes (Sugestão)
```css
/* Cores personalizadas para Tailwind */
.primary-regular { color: #F60938; }
.bg-primary-regular { background-color: #F60938; }
.border-primary-regular { border-color: #F60938; }

.amber { color: #FFA500; }
.bg-amber { background-color: #FFA500; }

/* Gradientes */
.bg-gradient-primary {
  background: linear-gradient(to bottom, #F60938, #C40340);
}

.bg-gradient-card {
  background: linear-gradient(135deg, var(--bg-card), rgba(28, 28, 28, 0.8));
}

/* Componentes */
.category-card {
  @apply mb-4 p-5 rounded-[20px] bg-gradient-card border-2 border-transparent shadow-lg;
}

.category-card.selected {
  @apply border-primary-regular;
}

.checkbox-custom {
  @apply w-6 h-6 rounded-[6px] border-2 border-white/30;
}

.checkbox-custom.selected {
  @apply bg-primary-regular border-primary-regular;
}

.badge-vip {
  @apply px-3 py-1.5 bg-amber text-black text-xs font-bold rounded-tr-[20px] rounded-bl-[20px];
}

.badge-status {
  @apply px-3 py-1.5 bg-primary-regular text-white text-xs font-bold rounded-tr-[20px] rounded-bl-[20px];
}

.badge-quantity {
  @apply px-3 py-1.5 bg-primary-regular text-bg-primary text-xs font-bold rounded-tl-[20px] rounded-br-[20px];
}

.floating-button-container {
  @apply fixed bottom-0 left-0 right-0 p-6 bg-gradient-to-t from-bg-primary via-bg-primary to-transparent;
}
```

### React/Next.js Component Structure
```jsx
// CategoriesPage.jsx
const CategoriesPage = () => {
  const [categories, setCategories] = useState([]);
  const [selectedIds, setSelectedIds] = useState([]);
  const [isLoading, setIsLoading] = useState(true);
  const [userPlan, setUserPlan] = useState('FREE');

  // Component structure
  return (
    <div className="min-h-screen bg-bg-primary">
      <Header />
      <div className="max-w-[600px] mx-auto">
        <CategoriesHeader />
        <CategoriesList 
          categories={categories}
          selectedIds={selectedIds}
          onSelect={handleSelect}
          userPlan={userPlan}
        />
        <FloatingButton 
          selectedCount={selectedIds.length}
          onContinue={handleContinue}
        />
      </div>
    </div>
  );
};

// CategoryCard.jsx
const CategoryCard = ({ category, isSelected, userPremium, onSelect }) => {
  return (
    <div className={`category-card ${isSelected ? 'selected' : ''}`}>
      <div className="flex items-start justify-between">
        <div className="flex-1">
          <h3 className="text-xl font-bold text-white mb-2">{category.nome}</h3>
          <p className="text-sm text-white/70">{category.descricao}</p>
        </div>
        <div className={`checkbox-custom ${isSelected ? 'selected' : ''}`}>
          {isSelected && <CheckIcon className="text-white text-sm" />}
        </div>
      </div>
      
      {category.premium && !userPremium && (
        <div className="badge-vip absolute top-0 right-0">VIP</div>
      )}
      
      {category.status !== 'Disponível' && (
        <div className="badge-status absolute bottom-0 left-0">{category.status}</div>
      )}
      
      <div className="badge-quantity absolute bottom-0 right-0">
        {category.quantidade} jogos
      </div>
    </div>
  );
};
``` 