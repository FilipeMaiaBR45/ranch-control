# Ranch control — app mobile

App Flutter offline-first para escrituração zootécnica (avicultura de postura). Os registros são salvos no aparelho e sincronizados com a base online; o painel web fica em um repositório separado.

## Rodando

```bash
flutter pub get
flutter run
```

## Estrutura do repositório

```text
lib/         # código do app (arquitetura por feature)
test/        # testes, espelhando lib/
firebase/    # regras do Firestore e Cloud Functions (futuro)
docs/adr/    # registros de decisão de arquitetura
```
