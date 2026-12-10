# CLAUDE.md

Contexto para o Claude Code ao trabalhar neste repositório.

## Sobre o projeto

**Volleyball Center Mobile** é um app Flutter feito no ensino médio. Ele traz notícias, regras, fundamentos, rodízios, história do vôlei, uma loja com carrinho, perfil de usuário e um painel de admin.

- Backend: Firebase (Auth, Firestore, Storage), projeto `volleyballcenter-57da3`.
- Login: e-mail/senha e Google (`google_sign_in`, em `lib/login.dart`).
- Admin: identificado pelo `ADMIN_UID` em `lib/utils/constants.dart`.
- Ponto de entrada: `lib/main.dart`.

## Sobre o usuário

- Estudante de Engenharia de Software (2º período). Conhece Flutter/Dart, Git/GitHub, HTML/CSS/JS e Firebase básico.
- Responda **em português**, explicando o porquê de cada mudança, porque o objetivo também é aprender.
- Se algo estiver ambíguo, pergunte antes de decidir.

## Objetivo atual

Fazer o app funcionar **também na web**, sem deixar de ser mobile (Android/iOS continuam funcionando), e publicá-lo no **Firebase Hosting** para que outras pessoas consigam ver o projeto pelo navegador.

### O que já foi verificado

- A pasta `web/` já existe (`index.html`, `manifest.json`, ícones).
- `lib/firebase_options.dart` já tem a configuração `web` do Firebase.
- Não há uso de `dart:io` em `lib/`. O `db_helper.dart` (sqflite) está todo comentado.
- O `image_picker` está no `pubspec.yaml`, mas não é usado no código, que foi removido de `admin_news_view.dart`.

### Plano (em ordem)

1. **Rodar na web e corrigir erros**: executar `flutter run -d chrome`, anotar os erros e corrigi-los.
2. **Google Sign-In na web**: em `lib/login.dart` (por volta da linha 324), usar `kIsWeb` para chamar
   `FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider())` na web e manter o `google_sign_in` no mobile.
3. **Layout responsivo**: em telas largas, centralizar o conteúdo com largura máxima (por exemplo, `ConstrainedBox` de ~450–500px no `builder` do `MaterialApp`), assim o app não fica esticado no computador. No mobile nada deve mudar. *(Confirmar com o usuário se prefere isso ou um layout adaptado para desktop.)*
4. **`web/index.html` e `web/manifest.json`**: título, descrição, nome do app, cores e ícone (`assets/images/logo.png`).
5. **Firebase Hosting**:
   - O usuário executa `npm install -g firebase-tools`, depois `firebase login` e `firebase init hosting` (public dir: `build/web`; single-page app: **sim**).
   - Para publicar: `flutter build web --release` e depois `firebase deploy --only hosting`.
   - Os domínios `*.web.app` e `*.firebaseapp.com` já ficam autorizados no Firebase Auth. Conferir no console em Authentication → Settings → Authorized domains.
   - Habilitar o provedor Google em Authentication, caso ainda não esteja.
6. **Revisar regras do Firestore/Storage**, porque o site será público. *(Pendente: o usuário vai decidir se visitantes podem criar conta ou se haverá um modo de demonstração.)*
7. **README**: adicionar o link do site e as instruções de build web.

## Comandos úteis

```bash
flutter pub get
flutter run -d chrome          # testar na web
flutter build web --release    # gerar build em build/web
firebase deploy --only hosting # publicar
```

## Cuidados

- Não quebrar o build Android/iOS. Use `kIsWeb` (de `package:flutter/foundation.dart`) para separar o comportamento da web e do mobile.
- Não colocar segredos no repositório. As chaves do `firebase_options.dart` são públicas por natureza, e a segurança vem das regras do Firestore/Storage.
- `build/` não deve ser commitado.
