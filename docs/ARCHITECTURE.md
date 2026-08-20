# Arquitetura da VioraBank

## Objetivo

A arquitetura separa regras de negócio, infraestrutura e interface para permitir evolução, testes isolados e substituição da API fictícia por uma implementação HTTP sem alterar o domínio.

## Dependências

```text
Presentation
    ↓
Domain
    ↑
Data
    ↓
Core Network
```

A camada `domain` não depende de Flutter, da API fake ou de classes de apresentação.

## Data

Cada feature possui:

- DataSource
- Model
- RepositoryImpl

O `FakeApiClient` representa a infraestrutura remota simulada e mantém o estado compartilhado da conta.

## Domain

Cada feature contém apenas conceitos de negócio:

- Entities
- Repository contracts
- Use Cases

`Money` é um Value Object compartilhado em `core/domain/value_objects` e utiliza centavos inteiros.

## Presentation

Cada feature de interface separa:

- Cubit
- State
- Page
- Widgets

Pages fazem composição e navegação. Widgets cuidam da renderização local. Cubits coordenam Use Cases e estados da UI.

## Regras do projeto

- Sem `else` nos arquivos Dart
- Sem comentários nos arquivos Dart
- Sem lógica de negócio em Widgets
- Sem Model ou DataSource na camada Domain
- Sem RepositoryImpl na camada Domain
- State separado do Cubit
- Widgets grandes extraídos da Page
- Dependências concretas montadas apenas no composition root
