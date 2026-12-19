# ADR-028 — Publication de l'APK dans les Releases GitHub : CI sur tag, clé de production, version tirée du tag

**Statut :** Active (validée le 2026-12-19) · **Date :** 2026-12-19 · **Ticket :** MPL-085 · **Décisions :** D1, D5, D14, D15, D26, D27, D30 · **Fiches :** FR-026, FR-034 · **Complète :** ADR-025

## Contexte

Le propriétaire veut installer et mettre à jour TuneShell sur ses téléphones depuis GitHub (demande du 2026-12-19). Aujourd'hui :

- la release est signée avec la clé debug (`android/app/build.gradle.kts`) ; D5 l'interdit pour toute distribution ;
- la version est `0.1.0+1` et ne change jamais : un installateur ne peut pas détecter une version plus récente ;
- la CI (`code-ci.yml`) ne compile pas d'APK ; `tool/build-release.sh` compile en local (ADR-025).

Choix du propriétaire le 2026-12-19 (cartes de décision) : compilation et signature par la CI sur un tag ; numéro de version tiré du tag ; désinstallation unique acceptée sur chaque téléphone pour passer à la nouvelle clé.

## Décision

- **Déclencheur.** Un nouveau workflow `release.yml` se lance au push d'un tag `vMAJEUR.MINEUR.CORRECTIF` (sans préversion). Il refuse un tag dont le commit n'est pas sur `main` (`git merge-base --is-ancestor`). Le propriétaire est seul à pousser des tags.
- **Mêmes contrôles que la PR.** Le job relance format, analyses et tests (mêmes étapes que `code-checks`) avant de compiler : rien n'est publié depuis un arbre non vérifié.
- **Compilation.** Le workflow appelle `tool/build-release.sh` (ADR-025), qui reçoit en plus `--build-name` et `--build-number` et un `--dart-define=BUILD_VERSION`. Un APK universel (pas de découpage par ABI : un seul fichier à suivre).
- **Version.** `v0.2.0` → `versionName` 0.2.0, `versionCode` = MAJEUR × 10 000 + MINEUR × 100 + CORRECTIF (200). MINEUR et CORRECTIF restent sous 100 (le workflow le vérifie). La version affichée dans l'application vient de `BUILD_VERSION` ; sans elle (build locale), du `pubspec.yaml` comme aujourd'hui.
- **Signature.** Une clé de production (keystore PKCS12, RSA 4096, validité 30 ans), créée par le propriétaire sur sa machine avec `keytool`, jamais par Claude ni dans le dépôt. Elle est donnée à la CI par quatre secrets d'un environnement GitHub `release` restreint aux tags `v*` : `RELEASE_KEYSTORE_BASE64`, `RELEASE_KEYSTORE_PASSWORD`, `RELEASE_KEY_ALIAS`, `RELEASE_KEY_PASSWORD`. Le propriétaire garde une sauvegarde hors ligne : sa perte interdit toute mise à jour future. `build.gradle.kts` signe avec cette clé quand les variables sont présentes, sinon avec la clé debug (builds locales et tests sur le Pixel inchangés). Le keystore décodé vit dans le dossier temporaire du runner et n'est jamais journalisé.
- **Publication.** `gh release create` (préinstallé sur le runner, pas d'action tierce) avec `tuneshell-vX.Y.Z.apk` et son `.sha256`. Permissions : `contents: read` par défaut, `contents: write` seulement pour le job de publication. Notes de version : générées par GitHub, plus un rappel de licence (GPL-3.0-or-later, source au tag ; libmpv et FFmpeg sous LGPL).
- **Mise à jour sur les téléphones.** Recommandée, hors dépôt : Obtainium (F-Droid) qui suit les Releases du dépôt public et installe d'un toucher. L'application elle-même reste sans réseau (D15, D26) ; MPL-070 reste bloqué.

## Conséquences

- Désinstallation unique sur chaque téléphone au passage à la clé de production : réglages, favoris, historique, file et dossiers choisis perdus une fois (accepté le 2026-12-19).
- Une build locale (clé debug) ne pourrait pas s'installer par-dessus la version publiée : elle prend l'identifiant `.dev` (voir « Tranché le 2026-12-19 »).
- L'APK publié est public (dépôt public) ; il ne contient aucune donnée privée (D27).
- libmpv est encore téléchargé à la compilation sans contrôle d'empreinte (MPL-026) : l'APK publié hérite de ce risque jusqu'à MPL-026.
- La version du `pubspec.yaml` n'est plus la source des builds publiées : FR-026.5 et FR-034.3 révisées, FR-034.7 ajoutée.

## Alternatives examinées

- **Compiler et signer sur la machine du propriétaire** : la clé ne quitte pas sa machine, mais chaque publication dépend de son poste et l'arbre peut être « modifié ». Écartée par le propriétaire.
- **Version dans `pubspec.yaml`, vérifiée contre le tag** : une PR de plus par publication. Écartée par le propriétaire.
- **Rotation de clé depuis la clé debug (schéma v3)** : évite la désinstallation mais lie la lignée de signature à une clé debug. Écartée par le propriétaire.
- **Action tierce de publication** (`softprops/action-gh-release`) : une dépendance de plus à épingler pour ce que `gh` fait déjà. Écartée.
- **Mise à jour dans l'application** : exige le réseau (MPL-070, D26). Hors périmètre.

## Risques à vérifier sur le Pixel

- L'APK de la Release s'installe après désinstallation, démarre, lit, et À propos affiche la version du tag et son commit.
- Obtainium détecte la Release suivante et l'installe par-dessus sans perte de données.
- Android Auto accepte l'application installée hors Play Store (D6).

## Tranché le 2026-12-19 (PO)

- **Builds de test et version publiée sur le même Pixel** : les builds sans clé de production prennent l'identifiant `net.trtl3.tuneshell.dev` (nom « TuneShell dev ») et s'installent à côté de la version publiée, toujours en release (D14). L'autorité du fournisseur de pochettes suit l'identifiant (`${applicationId}.artwork`), sinon les deux applications ne pourraient pas coexister.
- **FR-026.5 et FR-034.3 révisées, FR-034.7 ajoutée** : version du tag pour une build publiée, du `pubspec.yaml` sinon ; un test vérifie chaque cas.
- **D5 tranchée** avec la rédaction proposée.

## Écarts d'implémentation (MPL-085)

- La CI ne duplique pas les contrôles : `release.yml` appelle `code-ci.yml` (`workflow_call`).
- Variables d'environnement lues par Gradle : `TUNESHELL_KEYSTORE_FILE`, `TUNESHELL_KEYSTORE_PASSWORD`, `TUNESHELL_KEY_ALIAS`, `TUNESHELL_KEY_PASSWORD` ; le workflow les remplit depuis les secrets `RELEASE_*`. Le script refuse une clé sans `--version` et une `--version` sans clé, pour que Gradle et l'application voient le même identifiant.
- Le workflow vérifie l'APK avant de publier : identifiant, `versionCode`, `versionName`, pas de clé debug, empreinte du certificat égale à la variable `RELEASE_CERT_SHA256` (obligatoire). `v0.0.0` est refusé (`versionCode` 0).
- Les tags `v*` sont protégés par une règle GitHub que le propriétaire crée (HOWTO §29, étape 5).
- Risque : avec l'identifiant `.dev`, l'adresse `android.resource://net.trtl3.tuneshell.dev/drawable/…` des icônes d'onglets de la voiture n'est pas vérifiée (paquet des ressources = `namespace`).
