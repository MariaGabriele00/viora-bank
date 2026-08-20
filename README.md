# VioraBank

VioraBank é um banco digital fictício desenvolvido em Flutter para portfólio, com foco em arquitetura, testabilidade e experiência mobile.

O aplicativo não processa dinheiro real, não representa uma instituição financeira e utiliza uma API inteiramente simulada em memória.

## Destaques

- Flutter e Dart
- Clean Architecture
- DDD
- SOLID
- TDD
- BLoC/Cubit
- Dependency Injection com GetIt
- API fictícia stateful
- Testes unitários
- Widget tests
- Integration tests
- GitHub Actions
- Código Dart sem `else`
- Código Dart sem comentários
- Organização Feature First

## Funcionalidades

- Login fictício
- Conta e saldo
- Ocultar saldo
- Pix
- Comprovante de Pix
- Pagamento de boleto
- Extrato
- Cartões físico e virtual
- Bloqueio e desbloqueio de cartão
- Fatura e limite
- Objetivos financeiros
- Notificações
- Perfil
- Biometria simulada

## Conta de demonstração

```text
CPF: 12345678900
Senha: 1234
```

## Assets

O projeto referencia:

```text
assets/logo.png
assets/image.jpg
```

`logo.png` é usada na identidade da VioraBank e `image.jpg` é usada como fundo desfocado e rosa na tela de login.

Se você já possui seus arquivos finais, substitua os arquivos em `assets/` mantendo exatamente esses nomes.

## Arquitetura

Cada feature implementada segue:

```text
feature/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── cubit/
    ├── pages/
    └── widgets/
```

O estado de cada Cubit fica em arquivo separado.

A infraestrutura fake fica em `core/network`, enquanto cada feature possui seu próprio DataSource.

## Estrutura principal

```text
lib/
├── app/
│   ├── dependency_injection/
│   └── shell/
├── core/
│   ├── design_system/
│   ├── domain/
│   ├── formatters/
│   ├── network/
│   └── result/
└── features/
    ├── auth/
    ├── cards/
    ├── goals/
    ├── home/
    ├── payments/
    ├── pix/
    ├── profile/
    └── transactions/
```

## Executando

No Windows:

```powershell
./setup.ps1
```

No macOS/Linux:

```bash
chmod +x setup.sh
./setup.sh
```

Ou manualmente:

```bash
flutter create . --platforms=android,ios --project-name=viora_bank --org=dev.viorabank
flutter pub get
flutter run
```

## Qualidade

```bash
dart format lib test integration_test
flutter analyze
flutter test
flutter test integration_test
```

## Aviso

Projeto educacional e de portfólio. Nenhuma operação envolve dinheiro, cartões ou dados bancários reais.
