# Contexto de Profile (Profile Context) - Suite App

Este contexto gerencia o perfil do usuário no aplicativo Suite, exibindo informações pessoais, status de assinatura, opções de navegação e funcionalidades de conta.

## 📁 Estrutura do Contexto

```
lib/contexts/profile/
├── api/
│   └── profile_api.dart       # API de perfil do usuário
├── binding/
│   └── profile_biding.dart    # Binding do GetX
├── controller/
│   └── profile_controller.dart # Controlador de perfil
├── page/
│   └── profile_page.dart      # Página de perfil do usuário
└── profile-readme.md          # Esta documentação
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

// Premium
premiumColor: #FFD700        // RGB(255, 215, 0) - Dourado VIP
```

#### **Gradientes**
```dart
// Gradiente Principal (Botões)
gradient1: #F76F94           // RGB(247, 111, 148)
gradient2: #F33C60           // RGB(243, 60, 96)

// Gradiente de Banner Premium
bannerGradient: [
  primaryRegular,
  primaryRegular
]

// Gradiente de Banner Gift
giftBannerGradient: [
  primaryDark,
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
// Título Principal
mainTitle: {
  fontSize: 18px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white
}

// Texto de Descrição
description: {
  fontSize: 18px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white
}

// Texto de Link
linkText: {
  fontSize: 14px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: white,
  decoration: TextDecoration.underline
}

// Texto de Status Premium
premiumText: {
  fontSize: 18px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: white,
  textAlign: TextAlign.center
}
```

### 🧩 Componentes UI

#### **Banner Premium**
```dart
// Banner de Upgrade para Premium
premiumBanner: {
  height: 90,
  decoration: BoxDecoration(
    border: Border.all(color: white, width: 2),
    borderRadius: BorderRadius.circular(9),
    gradient: LinearGradient(
      colors: [primaryRegular, primaryRegular]
    )
  ),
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
```

#### **Banner de Usuário Premium**
```dart
// Banner para Usuários Premium
userPremiumBanner: {
  child: Center {
    child: AppText.title(
      text: 'Seu plano está ativo até: ${formattedDate}',
      fontSize: 18,
      textAlign: TextAlign.center
    )
  }
}
```

#### **Item de Perfil**
```dart
// Item de Informação do Perfil
profileItem: {
  padding: EdgeInsets.only(bottom: 12, top: 21),
  child: Row {
    children: [
      // Ícone
      Icon(
        iconType,
        size: 24,
        color: white
      ),
      AppSpacer.spacerWidth(),
      // Texto
      AppText.title(text: itemText)
    ]
  }
}
```

#### **Item Clicável**
```dart
// Item Clicável do Perfil
clickableProfileItem: {
  child: InkWell {
    onTap: onTapFunction,
    child: Padding(
      padding: EdgeInsets.only(bottom: 12, top: 21),
      child: Row {
        children: [
          Icon(
            iconType,
            size: 24,
            color: white
          ),
          AppSpacer.spacerWidth(),
          AppText.title(text: itemText)
        ]
      }
    )
  }
}
```

#### **Links de Política**
```dart
// Links de Política e Termos
policyLinks: {
  child: Column {
    children: [
      AppText.textButtonUnderline(
        text: 'POLÍTICA DE PRIVACIDADE',
        onPressed: () => launchUrlString(privacyUrl)
      ),
      AppText.title(text: 'e', fontSize: 14),
      AppText.textButtonUnderline(
        text: 'TERMOS DE USO',
        onPressed: () => launchUrlString(termsUrl)
      )
    ]
  }
}
```

## 📱 Estrutura da Página

### **ProfilePage**

#### **Layout Estrutural**
```dart
Scaffold {
  appBar: AppAppBar.appBarBack(
    onTap: () => Get.back()
  ),
  backgroundColor: bgPrimary,
  body: controller.isLoading
    ? AppLoading.widgetWithLoading()
    : Center {
        child: Container {
          constraints: BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: Column {
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Banner Premium (se usuário FREE)
                if (user.plan == "FREE")
                  Padding(
                    padding: EdgeInsets.only(bottom: 21),
                    child: AppBannerPayment.premium()
                  ),
                
                // Nome do Usuário
                Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Row {
                    children: [
                      Icon(
                        FontAwesomeIcons.user,
                        size: 24,
                        color: white
                      ),
                      AppSpacer.spacerWidth(),
                      AppText.title(text: controller.user!.name!)
                    ]
                  }
                ),
                
                // Email do Usuário
                Padding(
                  padding: EdgeInsets.only(bottom: 12, top: 21),
                  child: Row {
                    children: [
                      Icon(
                        Icons.email,
                        size: 24,
                        color: white
                      ),
                      AppSpacer.spacerWidth(),
                      AppText.title(text: controller.user!.email!)
                    ]
                  }
                ),
                
                // Plano/Ver Planos
                InkWell {
                  onTap: () => Get.toNamed(AppRoutes.plans),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 12, top: 21),
                    child: Row {
                      children: [
                        Icon(
                          Icons.attach_money_rounded,
                          size: 24,
                          color: white
                        ),
                        AppSpacer.spacerWidth(),
                        AppText.title(
                          text: controller.userPremium ? 'VOCÊ É VIP' : 'Ver Planos'
                        )
                      ]
                    }
                  )
                },
                
                // Recuperar Assinatura (se FREE)
                if (user.plan == "FREE")
                  InkWell {
                    onTap: () => {},
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 12, top: 21),
                      child: Row {
                        children: [
                          Icon(
                            Icons.favorite,
                            size: 24,
                            color: white
                          ),
                          AppSpacer.spacerWidth(),
                          AppText.title(text: 'Recuperar Assinatura')
                        ]
                      }
                    )
                  },
                
                Spacer(),
                
                // Sair da Conta
                InkWell {
                  onTap: () => Get.find<MainController>().signout(),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 12, top: 21),
                    child: Row {
                      children: [
                        Icon(
                          Icons.exit_to_app,
                          size: 24,
                          color: white
                        ),
                        AppSpacer.spacerWidth(),
                        AppText.title(text: 'SAIR DA CONTA')
                      ]
                    }
                  )
                },
                
                // Links de Política
                SizedBox(height: 15),
                AppText.textButtonUnderline(
                  text: 'POLÍTICA DE PRIVACIDADE',
                  onPressed: () => launchUrlString(privacyUrl)
                ),
                AppText.title(text: 'e', fontSize: 14),
                AppText.textButtonUnderline(
                  text: 'TERMOS DE USO',
                  onPressed: () => launchUrlString(termsUrl)
                )
              ]
            }
          )
        }
      }
}
```

#### **Estrutura de Dados do Usuário**
```dart
// Modelo de Usuário
UserModel: {
  token: String,           // Token de autenticação
  name: String?,           // Nome do usuário
  plan: String?,           // Tipo de plano (FREE/PREMIUM)
  email: String?,          // Email do usuário
  expiracao: String?,      // Data de expiração do plano
  status: String?,         // Status do plano (ACTIVE/EXPIRING/EXPIRED)
  plano: Map?              // Dados completos do plano
}
```

#### **Espaçamentos e Dimensões**
```dart
// Margens e Padding
pagePadding: 16px horizontal, 10px vertical
itemSpacing: 12px bottom, 21px top
bannerSpacing: 21px bottom
linkSpacing: 15px

// Dimensões de Container
maxContainerWidth: 500px
bannerHeight: 90px
bannerBorderRadius: 9px
bannerBorderWidth: 2px

// Dimensões de Ícones
iconSize: 24px
bannerImageHeight: 90px

// URLs
privacyUrl: 'https://suite14-site.vercel.app/politicas'
termsUrl: 'https://suite14-site.vercel.app/termos'
```

## 🎯 Funcionalidades Principais

### 1. **Exibição de Perfil**
- Nome do usuário
- Email do usuário
- Status de assinatura
- Data de expiração do plano

### 2. **Gerenciamento de Assinatura**
- Verificação de status premium
- Navegação para planos
- Recuperação de assinatura
- Exibição de data de expiração

### 3. **Banner Premium**
- Banner para usuários FREE
- Banner de status para usuários PREMIUM
- Navegação para upgrade

### 4. **Navegação e Links**
- Links para política de privacidade
- Links para termos de uso
- Logout da conta
- Navegação para planos

### 5. **Persistência de Dados**
- Carregamento de dados da API
- Armazenamento local
- Sincronização de dados

## 🔧 Componentes

### ProfileController
Controlador principal que gerencia toda a lógica do perfil.

**Principais métodos:**
- `getUser()` - Busca dados do usuário na API
- `setUser()` - Configura dados do usuário
- `setUserInMemorie()` - Salva dados na memória local

**Estados gerenciados:**
- `isLoading` - Estado de carregamento
- `userPremium` - Status premium do usuário
- `faill` - Estado de falha
- `user` - Dados do usuário

### ProfileApi
Classe responsável por todas as chamadas à API de perfil.

**Endpoints principais:**
- `POST /api/Usuarios/Detalhes` - Busca detalhes do usuário

**Parâmetros:**
- `token` - Token de autenticação do usuário

### ProfileBinding
Binding do GetX para injeção de dependências.

**Dependências:**
- `MainController` - Controlador principal
- `ProfileController` - Controlador de perfil

### Estrutura de Dados
```dart
// Resposta da API
{
  'cliente': {
    'token': String,
    'nome': String,
    'email': String,
    'plano': {
      'tipo': String,      // FREE/PREMIUM
      'status': String,    // ACTIVE/EXPIRING/EXPIRED
      'expiracao': String  // Data de expiração
    }
  }
}
```

## 🔐 Segurança e Validações

### Validações de Token
- Verificação de token válido
- Redirecionamento para login se necessário
- Validação de autenticação

### Tratamento de Erros
- Estados de loading apropriados
- Fallbacks para dados ausentes
- Mensagens de erro específicas

### Validações de Dados
- Verificação de dados obrigatórios
- Validação de formato de email
- Verificação de status de plano

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente na página
GetBuilder<ProfileController>(
  init: ProfileController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Carregar Dados do Usuário
```dart
// Carrega dados automaticamente no onInit
await controller.setUser();
```

### 3. Verificar Status Premium
```dart
// Verifica se usuário é premium
bool isPremium = controller.userPremium;
```

### 4. Navegar para Planos
```dart
// Navega para página de planos
Get.toNamed(AppRoutes.plans);
```

### 5. Fazer Logout
```dart
// Faz logout da conta
Get.find<MainController>().signout();
```

### 6. Abrir Links Externos
```dart
// Abre política de privacidade
await launchUrlString('https://suite14-site.vercel.app/politicas');

// Abre termos de uso
await launchUrlString('https://suite14-site.vercel.app/termos');
```

## 🔄 Fluxo de Funcionamento

1. **Inicialização**
   - Carrega dados do usuário da API
   - Verifica status de assinatura
   - Atualiza dados locais
   - Exibe loading state

2. **Exibição de Dados**
   - Mostra nome e email do usuário
   - Exibe status de assinatura
   - Renderiza banner apropriado

3. **Interações**
   - Navegação para planos
   - Recuperação de assinatura
   - Logout da conta
   - Links externos

4. **Persistência**
   - Salva dados na memória local
   - Sincroniza com MainController
   - Mantém dados atualizados

## 🛠️ Dependências

- `get` - Gerenciamento de estado
- `http` - Requisições HTTP
- `shared_preferences` - Armazenamento local
- `font_awesome_flutter` - Ícones
- `url_launcher` - Abertura de links externos
- `flutter/material.dart` - Widgets

## 📝 Notas de Desenvolvimento

### Animações
- Transições suaves entre estados
- Loading states apropriados
- Feedback visual de interações

### Performance
- Carregamento lazy de dados
- Cache local eficiente
- Otimização de rebuilds

### Acessibilidade
- Suporte a screen readers
- Contraste adequado
- Tamanhos de toque apropriados

## 🔧 Manutenção

### Adicionando Novos Campos
1. Atualize o UserModel
2. Modifique a API
3. Atualize a interface
4. Teste persistência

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
  
  /* Cores Premium */
  --premium-color: #FFD700;
  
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
  --banner-height: 90px;
  --icon-size: 24px;
  --banner-border-width: 2px;
  
  /* URLs */
  --privacy-url: 'https://suite14-site.vercel.app/politicas';
  --terms-url: 'https://suite14-site.vercel.app/termos';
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

.premium-color { color: #FFD700; }
.bg-premium-color { background-color: #FFD700; }

/* Gradientes */
.bg-gradient-primary {
  background: linear-gradient(to bottom, #F60938, #C40340);
}

.bg-gradient-banner {
  background: linear-gradient(to right, #F60938, #F60938);
}

.bg-gradient-gift {
  background: linear-gradient(to right, #C40340, #F60938, #F60938);
}

/* Componentes */
.main-container {
  @apply max-w-[500px] mx-auto;
}

.profile-content {
  @apply px-4 py-2.5;
}

.profile-item {
  @apply pb-3 pt-5 flex items-center;
}

.profile-icon {
  @apply w-6 h-6 text-white;
}

.profile-text {
  @apply text-lg font-bold text-white ml-2;
}

.premium-banner {
  @apply h-22 border-2 border-white rounded-lg bg-gradient-banner mb-5;
}

.premium-banner-content {
  @apply flex items-center h-full;
}

.premium-banner-image {
  @apply h-22;
}

.premium-banner-text {
  @apply flex-1 flex flex-col justify-center items-end pr-4;
}

.premium-banner-description {
  @apply text-lg text-white;
}

.premium-banner-title {
  @apply text-lg font-bold text-white;
}

.user-premium-banner {
  @apply text-center text-lg font-bold text-white;
}

.clickable-item {
  @apply cursor-pointer hover:opacity-80 transition-opacity;
}

.policy-links {
  @apply mt-4 text-center;
}

.policy-link {
  @apply text-sm text-white underline cursor-pointer hover:opacity-80;
}

.policy-separator {
  @apply text-sm text-white;
}
```

### React/Next.js Component Structure
```jsx
// ProfilePage.jsx
const ProfilePage = () => {
  const [isLoading, setIsLoading] = useState(true);
  const [user, setUser] = useState(null);
  const [userPremium, setUserPremium] = useState(false);

  // Component structure
  return (
    <div className="min-h-screen bg-bg-primary">
      <Header />
      <div className="main-container">
        <div className="profile-content">
          {isLoading ? (
            <LoadingSpinner />
          ) : (
            <>
              {user?.plan === "FREE" && <PremiumBanner />}
              <ProfileInfo user={user} />
              <ProfileActions user={user} userPremium={userPremium} />
              <PolicyLinks />
            </>
          )}
        </div>
      </div>
    </div>
  );
};

// Header.jsx
const Header = () => {
  return (
    <header className="flex items-center justify-between p-4">
      <button onClick={() => router.back()}>
        <ArrowLeftIcon className="w-6 h-6 text-white" />
      </button>
    </header>
  );
};

// PremiumBanner.jsx
const PremiumBanner = () => {
  return (
    <div className="premium-banner">
      <div className="premium-banner-content">
        <img 
          src="/assets/images/dados.png" 
          alt="Dados" 
          className="premium-banner-image"
        />
        <div className="premium-banner-text">
          <p className="premium-banner-description">Seja premium e destrave</p>
          <h3 className="premium-banner-title">TODOS OS JOGOS</h3>
        </div>
      </div>
    </div>
  );
};

// UserPremiumBanner.jsx
const UserPremiumBanner = ({ expirationDate }) => {
  const formattedDate = formatDate(expirationDate);
  
  return (
    <div className="user-premium-banner">
      Seu plano está ativo até: {formattedDate}
    </div>
  );
};

// ProfileInfo.jsx
const ProfileInfo = ({ user }) => {
  return (
    <div className="space-y-3">
      <ProfileItem 
        icon={<UserIcon className="profile-icon" />}
        text={user?.name}
      />
      <ProfileItem 
        icon={<EmailIcon className="profile-icon" />}
        text={user?.email}
      />
    </div>
  );
};

// ProfileItem.jsx
const ProfileItem = ({ icon, text }) => {
  return (
    <div className="profile-item">
      {icon}
      <span className="profile-text">{text}</span>
    </div>
  );
};

// ProfileActions.jsx
const ProfileActions = ({ user, userPremium }) => {
  return (
    <div className="space-y-3 mt-5">
      <ClickableItem 
        icon={<MoneyIcon className="profile-icon" />}
        text={userPremium ? 'VOCÊ É VIP' : 'Ver Planos'}
        onClick={() => router.push('/plans')}
      />
      
      {user?.plan === "FREE" && (
        <ClickableItem 
          icon={<HeartIcon className="profile-icon" />}
          text="Recuperar Assinatura"
          onClick={() => {}}
        />
      )}
      
      <ClickableItem 
        icon={<LogoutIcon className="profile-icon" />}
        text="SAIR DA CONTA"
        onClick={() => handleLogout()}
      />
    </div>
  );
};

// ClickableItem.jsx
const ClickableItem = ({ icon, text, onClick }) => {
  return (
    <div className="profile-item clickable-item" onClick={onClick}>
      {icon}
      <span className="profile-text">{text}</span>
    </div>
  );
};

// PolicyLinks.jsx
const PolicyLinks = () => {
  return (
    <div className="policy-links">
      <button 
        className="policy-link"
        onClick={() => window.open('https://suite14-site.vercel.app/politicas', '_blank')}
      >
        POLÍTICA DE PRIVACIDADE
      </button>
      <span className="policy-separator"> e </span>
      <button 
        className="policy-link"
        onClick={() => window.open('https://suite14-site.vercel.app/termos', '_blank')}
      >
        TERMOS DE USO
      </button>
    </div>
  );
};

// LoadingSpinner.jsx
const LoadingSpinner = () => {
  return (
    <div className="flex items-center justify-center h-64">
      <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-white"></div>
    </div>
  );
};
``` 