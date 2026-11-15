# Ranch control

App mobile offline-first para escrituração zootécnica (avicultura de postura), com sincronização para uma base online e painel web de visualização.

## Estrutura

```text
apps/
  mobile/    # app Flutter
  web/       # painel web (futuro)
firebase/    # regras e Cloud Functions (futuro)
docs/adr/    # registros de decisão de arquitetura
```

## Rodando o app

```bash
cd apps/mobile
flutter pub get
flutter run
```
