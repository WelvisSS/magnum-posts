# Magnum Posts

Este projeto implementa um sistema de gerenciamento de perfis e posts, seguindo **Clean Architecture** e **BLoC** para garantir separação de responsabilidades, testabilidade e escalabilidade.

---

## 👤 Usuários de Teste

Para facilitar a execução e validação de funcionalidades, utilize as credenciais abaixo:

- **Usuário**: `welvisconta@gmail.com`  
- **Senha**: `123456781teste`

---

## 🚀 Como instalar e rodar o projeto


O projeto foi desenvolvido com Flutter 3.35.1

1. **Instale as dependências do Flutter**  
    No diretório do projeto, execute:
    ```bash
    flutter pub get
    ```

2. **Rode o projeto**  
    Para iniciar a aplicação em um emulador ou dispositivo conectado, execute:
    ```bash
    flutter run
    ```

## 🧪 Como rodar os testes 
Para rodar todos os teste de uma vez, execute:

```bash
flutter test
```

## Justificativas das escolhas técnicas

BLoC: garante previsibilidade de estado, fácil rastreabilidade e separação clara entre UI e lógica, além de ter sido o meio sugerido pelos requisitos do desafio.

Arquitetura Clean: favorece testabilidade, reuso de código e independência de frameworks externos.

### Exemplo de estrutura utilizada

```bash
lib/
├── core/
│   ├── error/
│   │   └── exceptions.dart
│   ├── network/
│   │   ├── dio_client.dart
│   │   └── network_info.dart
│   ├── strings/
│   │   └── failures.dart
│   ├── util/
│   │   └── snackbar_message.dart
│   └── widgets/
│       └── custom_button.dart
│
└── features/
    └── posts/
        ├── data/
        │   ├── datasources/
        │   │   └── posts_remote_datasource.dart
        │   ├── models/
        │   │   └── post_model.dart
        │   └── repositories/
        │       └── posts_repository_impl.dart
        │
        ├── domain/
        │   ├── entities/
        │   │   └── post.dart
        │   ├── repositories/
        │   │   └── posts_repository.dart
        │   └── usecases/
        │       └── get_posts.dart
        │
        └── presentation/
            ├── bloc/
            │   ├── posts_bloc.dart
            │   ├── posts_event.dart
            │   └── posts_state.dart
            ├── pages/
            │   └── posts_page.dart
            └── widgets/
                └── post_item.dart
```
