# ADR-027 — Barrière qualité : commande `verify`, couverture du domaine et limite de complexité

**Statut :** Active (validée le 2026-12-08) · **Date :** 2026-12-08 · **Ticket :** MPL-084 · **Décisions :** D30 · **Complète :** ADR-003

## Contexte

La CI code (ADR-003) vérifie le format, la localisation, le code Drift, l'analyse et les tests, mais ni la couverture, ni la complexité. La méthode AI-tools (`quality-gate-methodology.md` v1.3) demande une commande unique qui décide, avec un seuil de couverture sur la logique et une barrière contre les fonctions complexes mal testées. Le code est surtout écrit par Claude : ce qu'un outil peut vérifier ne doit pas dépendre de la mémoire du modèle. Audit du 2026-12-08, écart 1.

## Options considérées

| Volet | Option | Pour | Contre |
|---|---|---|---|
| Complexité | **A. Score C.R.A.P.** | Combine complexité et couverture par fonction | Aucun outil natif en Dart : script à écrire et maintenir |
| Complexité | **B. Limite de complexité cyclomatique par fonction** | Simple ; la couverture et la mutation couvrent déjà le « peu testé » | Ne pondère pas par la couverture |
| Outil B | B1. `dart_code_linter` (CLI `metrics`, paquet de développement) | Prêt à l'emploi, rapport par fonction | Dépendance de plus ; compatibilité avec l'`analyzer` épinglé à vérifier |
| Outil B | B2. Petit script Dart sur `package:analyzer` dans `tool/` | Aucune dépendance nouvelle à risque | Code à tester et maintenir |
| Couverture | `flutter test --coverage` + script de seuil dans `tool/` | Natif, sans dépendance | Script de lecture de `lcov.info` à écrire |

## Décision

- **B. Limite de complexité** à la place du C.R.A.P. (choix du propriétaire du 2026-12-08), valeur **10** par fonction (validée par le propriétaire le 2026-12-08), sur `lib/domain/` et les notifiers de `lib/features/`. Outil : **B1** si compatible avec la version d'`analyzer` épinglée, sinon **B2**.
- **Couverture** : seuil sur `lib/domain/` (lignes), mesuré d'abord puis fixé au niveau atteint arrondi à l'inférieur, monté ensuite (méthode §5). Le reste de `lib/` n'a pas de seuil.
- **Commande unique** `tool/verify.sh` : format, analyse (`flutter analyze`, `dart analyze`), tests avec couverture, seuil de couverture, limite de complexité. La CI (`code-checks`) l'appelle au lieu de répéter les étapes ; les étapes de génération (l10n, Drift) restent dans la CI.
- Fonctions au-dessus de la limite au départ : listées nommément dans la configuration avec ce ticket comme justification, puis découpées au fil des tickets qui les touchent. Jamais de relèvement sans décision écrite.

## Conséquences

- `CLAUDE.md` (Définition de « terminé », point 3, et Outillage) cite `tool/verify.sh` au lieu des quatre commandes.
- Le mutation testing (`quality-gate-methodology.md` §2.3) et le script de traçabilité (§4) restent hors de ce ticket.

## As-built

MPL-084, 2026-12-09.

- `tool/verify.sh` : `dart format`, `flutter analyze --fatal-infos`, `dart analyze --fatal-infos`, `flutter test --coverage`, `tool/quality/check_coverage.dart` (seuil **94 %** des lignes de `lib/domain/`, mesuré à 94,5 %), `dart_code_linter:metrics` puis `tool/quality/check_complexity.dart` (limite **10**). Environ 3 minutes en local. La CI (`code-checks`) garde la vérification des traductions et du code Drift, puis appelle `tool/verify.sh`.
- Outil **B1** : `dart_code_linter` 4.4.5 (licence MIT) en dépendance de développement, compatible avec l'`analyzer` 14.5.0 épinglé ; 6 paquets transitifs ajoutés (`ansicolor`, `csslib`, `html`, `petitparser`, `pub_updater`, `xml`). `pub_updater` interroge pub.dev à chaque analyse pour signaler une mise à jour ; une erreur réseau est ignorée, et la release n'est pas concernée (D15, D26).
- Fichier « de logique » sous `lib/features/` : un fichier qui n'importe ni `package:flutter/material.dart`, ni `widgets.dart`, ni `cupertino.dart` (notifiers, modèles, regroupements). La règle se maintient seule quand un fichier est ajouté.
- `operator ==` et `copyWith` ne sont pas comptés : un `&&` ou un `??` par champ mesure la taille de la classe, pas des décisions.
- Exceptions : 15 fonctions au-dessus de 10 à la mise en place, listées dans `tool/quality/complexity_exceptions.txt`. La commande échoue aussi sur une ligne devenue inutile (fonction découpée ou supprimée) : la liste ne fait que diminuer.
- Un fichier de `lib/domain/` qu'aucun test n'importe compterait comme absent du rapport plutôt que non couvert : `tool/verify.sh` génère avant les tests `test/coverage_helper_test.dart` (non versionné, supprimé après) qui importe tous les fichiers du domaine.
- Les scripts de seuil sont des fonctions pures testées dans `test/tool/` (16 tests).

