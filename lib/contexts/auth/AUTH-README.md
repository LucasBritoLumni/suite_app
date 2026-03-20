# Contexto de Autenticação (Auth Context) - Suite App

Este contexto gerencia toda a funcionalidade de autenticação do aplicativo Suite, incluindo login, registro, recuperação de senha e gerenciamento de sessão do usuário.

## 📁 Estrutura do Contexto

```
lib/contexts/auth/
├── api/
│   └── auth_api.dart          # API de autenticação
├── component/
│   └── content_top.dart       # Componente de cabeçalho para recuperação de senha
├── controller/
│   └── auth_controller.dart   # Controlador principal de autenticação
├── pages/
│   ├── login_page.dart        # Página de login
│   ├── register_page.dart     # Página de registro
│   └── recovary_pass_page.dart # Página de recuperação de senha
└── README.md                  # Esta documentação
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

// Gradiente Azul
gradientBlue1: #6A91ED       // RGB(106, 145, 237)
gradientBlue2: #70B5EB       // RGB(112, 181, 235)
gradientBlue3: #6FAEEC       // RGB(111, 174, 236)
```

### 📝 Tipografia

#### **Fontes**
```dart
font1: "Baloo2"              // Fonte principal
font2: "Dongle"              // Fonte secundária
```

#### **Hierarquia de Texto**
```dart
// Títulos
title: {
  fontSize: 21px,
  fontWeight: 700,
  fontFamily: "Baloo2",
  color: dark (modo claro) / white (modo escuro)
}

// Subtítulos
subTitle: {
  fontSize: 14px,
  fontWeight: 600,
  fontFamily: "Baloo2",
  color: textPrimary
}

// Descrições
description: {
  fontSize: 14px,
  fontWeight: 400,
  fontFamily: "Baloo2",
  color: textSecundary
}
```

### 🧩 Componentes UI

#### **Botões**
```dart
// Botão Principal
suiteButton: {
  height: 45px,
  width: MediaQuery.width / 1.3,
  borderRadius: 9px,
  gradient: LinearGradient(
    colors: [primaryRegular, primaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter
  ),
  textColor: white,
  fontSize: 16px,
  fontWeight: 700
}

// Botão com Loading
suiteButtonWithLoading: {
  height: 45px,
  width: MediaQuery.width / 1.5,
  borderRadius: 9px,
  gradient: LinearGradient(
    colors: [primaryRegular, primaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter
  ),
  loadingColor: white,
  loadingSize: 33px
}
```

#### **Campos de Input**
```dart
// Input com Ícone
AppFormInputFieldWithIcon: {
  height: 45px,
  borderRadius: 9px,
  borderColor: greyRegular,
  fillColor: white,
  textColor: textPrimary,
  fontSize: 15px,
  cursorColor: primaryRegular,
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  iconSize: 21px,
  iconColor: greyDarker
}
```

#### **Checkbox Personalizado**
```dart
// Checkbox "Lembrar de mim"
customCheckbox: {
  width: 15px,
  height: 15px,
  borderRadius: 3px,
  borderColor: primaryRegular,
  backgroundColor: primaryRegular (checked) / bgPrimary (unchecked),
  checkIcon: Icons.check,
  checkIconSize: 9px,
  checkIconColor: white
}
```

## 📱 Estrutura das Páginas

### **LoginPage**

#### **Layout Estrutural**
```dart
Scaffold {
  body: Center {
    Container {
      constraints: maxWidth: 500px,
      padding: EdgeInsets.all(21px),
      child: Form {
        ListView {
          Column {
            // Logo
            AppLogo.suiteGameApp(),
            SizedBox(height: 15),
            
            // Título
            AppText.title(text: 'Entre', fontSize: 21),
            SizedBox(height: 9),
            
            // Subtítulo
            AppText.description(text: 'Para começar a diversão!'),
            SizedBox(height: 33),
            
            // Campo Email
            AppFormInputFieldWithIcon(
              labelText: 'Email',
              iconPrefix: Icons.email,
              keyboardType: TextInputType.emailAddress
            ),
            SizedBox(height: 21),
            
            // Campo Senha
            AppFormInputFieldWithIcon(
              labelText: 'Senha',
              iconPrefix: Icons.lock,
              obscureText: true,
              hasNewIcon: true,
              newIcon: FontAwesomeIcons.eye/eyeSlash
            ),
            SizedBox(height: 15),
            
            // Row: Checkbox + Links
            Row {
              // Checkbox "Lembrar de mim"
              customCheckbox,
              SizedBox(width: 3),
              AppText.title(text: 'Manter conectado?'),
              Spacer(),
              // Links "Esqueci minha senha!"
              AppText.description(text: 'Esqueci minha '),
              AppText.title(text: 'senha!', color: primaryRegular)
            },
            SizedBox(height: 41),
            
            // Botão Entrar
            AppButtons.suiteButtonWithLoading(
              title: 'ENTRAR',
              isLoading: controller.isLoadingLogin
            ),
            SizedBox(height: 15),
            
            // Links de Registro
            AppText.description(text: 'Ainda não tem uma conta?'),
            AppText.title(text: 'Criar conta!', color: white)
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
pagePadding: 21px
sectionSpacing: 15px
largeSpacing: 33px
extraLargeSpacing: 41px
checkboxSpacing: 3px

// Dimensões de Container
maxContainerWidth: 500px
buttonHeight: 45px
inputHeight: 45px
checkboxSize: 15px
logoSize: 80px
```

### **RegisterPage**

#### **Layout Estrutural**
```dart
Scaffold {
  appBar: AppAppBar.appBarBack(),
  body: Center {
    Container {
      constraints: maxWidth: 500px,
      padding: EdgeInsets.all(21px),
      child: Form {
        ListView {
          Column {
            // Título
            AppText.title(text: 'Criar conta', fontSize: 21),
            SizedBox(height: 9),
            
            // Descrição
            AppText.description(text: 'Crie uma conta para ter as melhores experiências...'),
            SizedBox(height: 21),
            
            // Campo Nome
            AppFormInputFieldWithIcon(
              labelText: 'Nome',
              iconPrefix: Icons.person
            ),
            SizedBox(height: 21),
            
            // Campo Email
            AppFormInputFieldWithIcon(
              labelText: 'E-mail',
              iconPrefix: Icons.email,
              keyboardType: TextInputType.emailAddress
            ),
            SizedBox(height: 21),
            
            // Campo Senha
            AppFormInputFieldWithIcon(
              labelText: 'Senha',
              iconPrefix: Icons.lock,
              obscureText: true
            ),
            SizedBox(height: 21),
            
            // Campo Confirmar Senha
            AppFormInputFieldWithIcon(
              labelText: 'Confirmar Senha',
              iconPrefix: Icons.lock,
              obscureText: true
            ),
            SizedBox(height: 21),
            
            // Termos de Uso
            Row {
              customCheckbox,
              SizedBox(width: 3),
              Expanded {
                AppText.description(text: 'Li e aceito os termos de uso...')
              }
            },
            SizedBox(height: 21),
            
            // Botão Criar Conta
            AppButtons.suiteButtonWithLoading(
              title: 'CRIAR CONTA',
              isLoading: controller.isLoadingLogin
            )
          }
        }
      }
    }
  }
}
```

### **RecovaryPasswordPage**

#### **Layout Estrutural**
```dart
ListView {
  Material {
    color: bgCard,
    shape: RoundedRectangleBorder(borderRadius: 15px),
    child: Form {
      Column {
        // Botão Fechar
        Container {
          alignment: Alignment.topRight,
          padding: EdgeInsets.only(right: 14, top: 14),
          child: TextButton {
            icon: Icons.close,
            size: 28px
          }
        },
        
        // Conteúdo Topo
        ContentTopRecoveryPassword(
          title: dynamicTitle,
          text: dynamicText
        ),
        SizedBox(height: 32),
        
        // Conteúdo Dinâmico por Etapa
        Visibility {
          visible: page == 0,
          child: AppFormInputFieldWithIcon(
            labelText: 'Email',
            iconPrefix: Icons.person
          )
        },
        
        Visibility {
          visible: page == 1,
          child: PinCodeTextField(
            length: 6,
            obscureText: false,
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(9),
              fieldHeight: 50,
              fieldWidth: 40,
              activeFillColor: white,
              inactiveFillColor: white,
              selectedFillColor: white,
              activeColor: primaryRegular,
              inactiveColor: greyRegular,
              selectedColor: primaryRegular
            )
          )
        },
        
        Visibility {
          visible: page == 2,
          child: Column {
            AppFormInputFieldWithIcon(
              labelText: 'Nova Senha',
              iconPrefix: Icons.lock,
              obscureText: true
            ),
            SizedBox(height: 21),
            AppFormInputFieldWithIcon(
              labelText: 'Confirmar Nova Senha',
              iconPrefix: Icons.lock,
              obscureText: true
            )
          }
        },
        
        SizedBox(height: 32),
        
        // Botão de Ação
        AppButtons.suiteButtonWithLoading(
          title: dynamicButtonText,
          isLoading: controller.isLoading
        )
      }
    }
  }
}
```

## 🎯 Funcionalidades Principais

### 1. **Login de Usuário**
- Autenticação com email e senha
- Suporte a "Lembrar de mim"
- Validação de credenciais
- Integração com API Suite
- Gerenciamento automático de sessão

### 2. **Registro de Usuário**
- Criação de nova conta
- Validação de dados
- Integração automática após registro
- Suporte a diferentes tipos de aplicativo (SUITE-14, SUITE-51)

### 3. **Recuperação de Senha**
- Solicitação de recuperação por email
- Validação de código de recuperação
- Alteração de senha segura
- Interface em múltiplas etapas

### 4. **Gerenciamento de Sessão**
- Armazenamento seguro de dados do usuário
- Persistência de preferências
- Verificação automática de login
- Logout e limpeza de dados

## 🔧 Componentes

### AuthController
Controlador principal que gerencia toda a lógica de autenticação.

**Principais métodos:**
- `login(context, bool registred)` - Realiza login do usuário
- `register(context)` - Registra novo usuário
- `changePass()` - Inicia processo de recuperação de senha
- `sendCodeChangePass()` - Confirma alteração de senha
- `loginPaymentConfirm(context, pass)` - Confirma senha para pagamentos

**Estados gerenciados:**
- `isLoadingLogin` - Estado de carregamento do login
- `isLoading` - Estado de carregamento geral
- `isRemember` - Estado "lembrar de mim"
- `obscureText` - Visibilidade da senha
- `page` - Página atual (para recuperação de senha)

### AuthApi
Classe responsável por todas as chamadas à API de autenticação.

**Endpoints principais:**
- `POST /api/Usuarios/Entrar` - Login
- `POST /api/Usuarios/Cadastrar` - Registro
- `POST /api/Usuarios/RecuperarSenha` - Recuperação de senha
- `POST /api/Usuario/AlterarSenha` - Alteração de senha
- `POST /api/Clientes/RegistrarApp` - Registro do aplicativo
- `POST /api/Usuarios/Detalhes` - Obter detalhes do usuário

**Status de resposta:**
- `SUCCESS` - Operação realizada com sucesso
- `INVALID_PASSWORD` - Senha inválida
- `EMAIL_NOT_FOUND` - Email não encontrado
- `USER_BLOCKED` - Usuário bloqueado
- `EMAIL_IN_USE` - Email já em uso
- `CLIENTE_APP_NOT_MATCHED` - Cliente não registrado no app

## 🔐 Segurança

### Armazenamento Seguro
- Dados do usuário criptografados em SharedPreferences
- Token de autenticação gerenciado automaticamente
- Limpeza de dados sensíveis no logout

### Validações
- Validação de formato de email
- Verificação de força da senha
- Confirmação de senha no registro
- Validação de código de recuperação

## 🚀 Como Usar

### 1. Inicialização
```dart
// O controller é inicializado automaticamente nas páginas
GetBuilder<AuthController>(
  init: AuthController(),
  builder: (controller) {
    // Seu código aqui
  }
)
```

### 2. Login
```dart
// Preencher os controllers
controller.emailController.text = "usuario@email.com";
controller.passwordController.text = "senha123";

// Executar login
controller.login(context, false);
```

### 3. Registro
```dart
// Preencher os controllers
controller.nameController.text = "Nome do Usuário";
controller.emailController.text = "usuario@email.com";
controller.passwordController.text = "senha123";

// Executar registro
controller.register(context);
```

### 4. Recuperação de Senha
```dart
// Etapa 1: Solicitar recuperação
controller.emailController.text = "usuario@email.com";
controller.changePass();

// Etapa 2: Inserir código
controller.token = "código_recebido";

// Etapa 3: Nova senha
controller.passwordController.text = "nova_senha123";
controller.sendCodeChangePass();
```

## 🔄 Fluxo de Autenticação

1. **Login Inicial**
   - Usuário insere credenciais
   - Sistema valida com API
   - Dados são salvos localmente
   - Usuário é redirecionado para home

2. **Login Automático**
   - Sistema verifica dados salvos
   - Se "lembrar de mim" estiver ativo, faz login automático
   - Redireciona para home se válido

3. **Registro**
   - Usuário preenche dados
   - Sistema cria conta na API
   - Login automático após registro
   - Redirecionamento para home

4. **Recuperação de Senha**
   - Usuário solicita recuperação
   - Sistema envia código por email
   - Usuário insere código
   - Nova senha é definida

## 🛠️ Dependências

- `get` - Gerenciamento de estado
- `shared_preferences` - Armazenamento local
- `http` - Requisições HTTP
- `font_awesome_flutter` - Ícones
- `pin_code_fields` - Campo de código PIN
- `loading_animation_widget` - Animações de loading

## 📝 Notas de Desenvolvimento

### Configuração de Ambiente
O contexto suporta diferentes ambientes através da variável `appChave`:
- `SUITE-14` - Ambiente principal
- `SUITE-51` - Ambiente de bebidas

### Tratamento de Erros
Todos os endpoints incluem tratamento robusto de erros com:
- Mensagens de erro específicas
- SnackBars informativos
- Estados de loading apropriados

### Internacionalização
O contexto está preparado para suporte a múltiplos idiomas através do sistema de localização do Flutter.

## 🔧 Manutenção

### Adicionando Novos Endpoints
1. Adicione o método na classe `AuthApi`
2. Implemente tratamento de erro adequado
3. Adicione método correspondente no `AuthController`
4. Atualize a documentação

### Modificando Validações
1. Edite os validators nos campos de formulário
2. Atualize as mensagens de erro
3. Teste todos os cenários de validação

### Alterando Interface
1. Modifique as páginas correspondentes
2. Mantenha a consistência com o design system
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
  --spacing-xs: 3px;
  --spacing-sm: 9px;
  --spacing-md: 15px;
  --spacing-lg: 21px;
  --spacing-xl: 33px;
  --spacing-xxl: 41px;
  
  /* Bordas */
  --border-radius-sm: 3px;
  --border-radius-md: 9px;
  --border-radius-lg: 15px;
  
  /* Dimensões */
  --button-height: 45px;
  --input-height: 45px;
  --checkbox-size: 15px;
  --logo-size: 80px;
  --max-container-width: 500px;
}
```

### Tailwind CSS Classes (Sugestão)
```css
/* Cores personalizadas para Tailwind */
.primary-regular { color: #F60938; }
.bg-primary-regular { background-color: #F60938; }
.border-primary-regular { border-color: #F60938; }

.grey-regular { color: #C7C7C7; }
.bg-grey-regular { background-color: #C7C7C7; }
.border-grey-regular { border-color: #C7C7C7; }

/* Gradientes */
.bg-gradient-primary {
  background: linear-gradient(to bottom, #F60938, #C40340);
}

/* Componentes */
.btn-primary {
  @apply h-[45px] px-6 rounded-[9px] bg-gradient-primary text-white font-bold text-base;
}

.input-field {
  @apply h-[45px] px-4 rounded-[9px] border border-grey-regular bg-white text-dark text-[15px];
}

.checkbox-custom {
  @apply w-[15px] h-[15px] rounded-[3px] border border-primary-regular;
}
``` 