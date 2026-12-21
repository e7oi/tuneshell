# HOWTO — TuneShell

Procédures pratiques. Ajouter une section à chaque nouvelle procédure validée.

---

## 1. Préparer l'environnement de développement

**Commun**
- Installer le [SDK Flutter](https://docs.flutter.dev/get-started/install) et vérifier avec `flutter doctor`.

**Android**
- Android Studio + SDK Android + un appareil réel (recommandé pour tester l'audio en arrière-plan) ou un émulateur.

**Windows 11**
- Visual Studio 2022 avec la charge de travail « Développement Desktop en C++ ».
- Activer la cible : `flutter config --enable-windows-desktop`

**macOS**
- Un Mac avec Xcode et CocoaPods est requis pour compiler et signer (ou un runner CI macOS).
- Activer la cible : `flutter config --enable-macos-desktop`

---

## 2. Créer le projet

Le projet de production est un seul package Flutter **à la racine du dépôt** (ADR-001, MPL-017) ; il a été créé avec :

```bash
flutter create --org net.trtl3 --platforms=android --project-name musicplayer <dossier temporaire>
```

(nom de travail de l'époque ; paquet renommé `tuneshell` par MPL-039, ADR-007), puis seuls `android/` et `.metadata` ont été repris à la racine. Les commandes se lancent depuis la racine du dépôt :

```bash
flutter --version      # doit afficher la version épinglée dans pubspec.yaml (environment.flutter)
flutter pub get --enforce-lockfile
flutter gen-l10n       # après toute modification des fichiers ARB de lib/l10n/
```

Avant un commit : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test`. `dart analyze` exécute en plus le plugin `riverpod_lint`, que `flutter analyze` ignore.

> L'identifiant d'organisation `net.trtl3` est acté (D7). Il est difficile à changer après publication. L'identifiant Android est `net.trtl3.tuneshell` depuis MPL-039 (ADR-007) : TuneShell s'installe à côté de l'ancienne application `net.trtl3.musicplayer` (identifiant partagé par le prototype et les builds d'avant MPL-039), à désinstaller à part (`adb uninstall net.trtl3.musicplayer`).

---

## 3. Lancer l'application

```bash
flutter run -d windows
flutter run -d macos
flutter run -d <id_appareil_android>   # liste : flutter devices
```

---

## 4. Valider le prototype audio (MPL — Épique « Lecture locale »)

Sur chacune des 3 plateformes :
1. Sélectionner un fichier local (MP3 et FLAC au minimum).
2. Lire, mettre en pause, déplacer le curseur (seek).
3. Redémarrer l'app et vérifier que le dossier choisi reste accessible.
4. Sur Android : mettre l'app en arrière-plan et écran verrouillé, **téléphone débranché**, vérifier que la lecture continue.
5. Sur macOS : vérifier les entitlements si l'accès disque échoue sans erreur visible.

Consigner le résultat réel (OK / KO + détails) avant toute fermeture d'item au backlog.

---

## 5. Environnement testé pour MPL-002 (macOS, Android)

Versions réellement utilisées : Flutter 3.47.6 / Dart 3.13.5, JDK 17, Android SDK 36 (build-tools 36.0.0, NDK 28.2).

```bash
brew install --cask flutter
brew install openjdk@17 cocoapods
brew install --cask android-commandlinetools
export JAVA_HOME=/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
export ANDROID_HOME=/opt/homebrew/share/android-commandlinetools
sdkmanager "platform-tools" "platforms;android-36" "build-tools;36.0.0" "ndk;28.2.13676358"
flutter config --android-sdk "$ANDROID_HOME" --jdk-dir "$JAVA_HOME"
flutter doctor
```

Pièges rencontrés :
- Le build Android télécharge `libmpv` depuis github.com (réseau requis au build, pas à l'exécution).
- `permission_handler` 13 est incompatible avec l'AGP actuel (exige `compileSdk 37`) : la permission audio est gérée en natif.
- macOS : Xcode complet requis (les Command Line Tools ne suffisent pas).
- Windows : activer le mode développeur (symlinks des plugins).

Fichiers de test audio (7 formats, 20 s, générés localement, non versionnés) : `./tools/gen_test_audio.sh`.
Protocole de test réel par plateforme : voir §8.

---

## 6. Valider en build release

Toujours valider un item en build release (`flutter run --release`) avant de le fermer : le build debug masque des défauts propres à la réduction des ressources.

- Tout test d'arrière-plan se fait **téléphone débranché**.
- Écrire « non testé » plutôt que « OK » quand ce n'est pas vérifié.
- Un item ne se ferme qu'après confirmation explicite de l'utilisateur.

---

## 7. Compiler et installer une build release (Android)

```bash
tool/build-release.sh
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

Le script ajoute à la build son identité : commit court, « modifié » si l'arbre a des changements non commités, date (FR-034, ADR-025). L'écran À propos la montre ; une build faite sans le script (`flutter build apk --release` nu, `flutter run`) affiche « build locale » et ne compte pas pour un test réel (D14). Les arguments du script vont à `flutter build` (par exemple `--no-pub`). Avant chaque test, vérifier que le commit affiché est celui de la PR testée ; vérifier aussi qu'après une modification non commitée la mention « modifié » apparaît, et qu'une build nue affiche « build locale » (le script n'a pas de test automatique).

Variante directe : `flutter run --release -d <id_appareil_android>` (`flutter devices` donne l'id).

Vérifier les permissions de l'APK (la build release ne doit pas déclarer `INTERNET` ; `ACCESS_NETWORK_STATE`, ajoutée par une dépendance, est tolérée) :

```bash
$ANDROID_HOME/build-tools/36.0.0/aapt2 dump permissions build/app/outputs/flutter-apk/app-release.apk
```

Ne pas lancer `flutter build apk` à la main avec `TUNESHELL_KEYSTORE_FILE` défini : Gradle prendrait l'identifiant publié alors que l'application attend `.dev` (le script le refuse). Cette build est une build de **développement** : signée avec la clé debug, identifiant `net.trtl3.tuneshell.dev`, nom « TuneShell dev ». Elle s'installe à côté de la version publiée sans la toucher (ADR-028) ; les données des deux applications sont séparées. La version publiée se fait par la CI (§29). Le keystore de production n'est **jamais** commité.

---

## 8. Protocole de test réel et Auto-test

Préparation (une fois) :
```bash
brew install lame flac opus-tools vorbis-tools        # macOS uniquement, pour générer les fichiers
./tools/gen_test_audio.sh                             # crée test-audio/ (7 fichiers de 20 s)
```
Sous Windows, copier simplement `test-audio/` depuis le Mac sur la machine, ou utiliser ses propres fichiers.

**Règles de l'Auto-test**
- Avant de lancer l'Auto-test : **vider la recherche et ne sélectionner aucun format** (aucun filtre actif = tous les formats). L'échantillon est tiré de la liste filtrée, à raison de 1 à 2 pistes par format, 20 au plus.
- Tester **chaque moteur** (sélecteur `just_audio` / `media_kit` en haut de l'écran principal).
- **Ne pas toucher à l'app pendant le test** : le harnais verrouille le lecteur.
- Build release, téléphone débranché.
- Le WMA est attendu en échec avec `just_audio` (D16, accepté).

**Accès à l'Auto-test :** écran principal → icône « Tests et journal » (fiole) → onglet « Résultats » → boutons **Auto-test échantillon**, **Tout (N)** (liste filtrée, avec confirmation et durée estimée), **Rejouer les échecs (k)**, **Arrêter**, **Config moteur**. Résultats exportables par **Copier**, **.txt**, **.csv** ; onglet « Journal » pour le journal d'événements.

### Android — Pixel 10 Pro
1. Copier `test-audio/*` dans `Musique/` du téléphone (câble USB) ; ouvrir une appli musicale ou attendre l'indexation.
2. `cd musicplayer && flutter run --release -d <id>` (`flutter devices` donne l'id).
3. Appuyer sur **Scanner MediaStore**, accepter la permission → 7 pistes attendues.
4. Pour chaque moteur : lancer l'**Auto-test échantillon** (voir les règles ci-dessus) et lire le journal. Écouter chaque piste : la tonalité monte toutes les 5 s ; les boutons Début / Milieu / Fin −2 s doivent la déplacer audiblement.
5. **Redémarrage** : fermer complètement l'app, la rouvrir → « accès restauré sans nouvelle sélection ».
6. **Arrière-plan** : lancer une piste, écran verrouillé 10 min (ou playlist de 7 pistes), **téléphone débranché** → la lecture doit continuer ; `media_kit` en particulier.
7. **Contrôles** : depuis l'écran de verrouillage / la notification : pause, reprise, suivant, précédent, glisser la barre de seek.

### Windows 11 *(en pause)*
1. `flutter config --enable-windows-desktop`, Visual Studio 2022 (C++), mode développeur activé.
2. `cd musicplayer && flutter run -d windows`.
3. **Choisir un dossier** (idéalement sur un **disque USB/externe**) → pistes listées.
4. Auto-test pour chaque moteur ; noter les formats KO (OGG/OPUS en particulier avec `just_audio`).
5. Fermer / rouvrir : le dossier doit être restauré. Débrancher le disque : un message d'erreur clair doit s'afficher, pas un plantage.
6. Vérifier le réseau : `tools/check_libmpv_license.sh musicplayer/build/windows/x64/runner/Release` (Git Bash) pour la licence ; capture réseau/pare-feu pendant la lecture pour confirmer **aucune** requête sortante.

### macOS *(en pause)*
1. Installer Xcode complet (App Store), puis :
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```
2. `cd musicplayer && flutter run -d macos`.
3. **Choisir un dossier** (idéalement sur un disque externe) → pistes listées ; l'app est sandboxée (entitlements : `docs/sprints/sprint-1/RESULTS.md` §8).
4. Auto-test pour chaque moteur ; noter si `just_audio` échoue sur OGG/OPUS (hypothèse : `docs/sprints/sprint-1/RESULTS.md` §2.3).
5. **Quitter complètement (⌘Q) et relancer** : « accès restauré » attendu. Si le message « ÉCHEC accès … » s'affiche, c'est le problème de bookmark/entitlement (jamais silencieux par conception).
6. Touches média du clavier / Centre de contrôle : `audio_service` doit afficher la piste et réagir.
7. Licence : `tools/check_libmpv_license.sh musicplayer/build/macos/Build/Products/Release/musicplayer.app` (build `flutter build macos --release`).

Consigner les résultats (OK / KO / non testé, voir §6) et signaler les échecs.

---

## 9. Flux Git et contrôles avant merge

- **Branches de travail :** push libre ; un correctif = un commit annulable.
- **`main` :** protégée, uniquement par pull request avec contrôles au vert (D17). Jamais de push direct.
- **Contrôles requis** *(mise en place progressive : CI documentaire MPL-024 **en place** — workflow `docs-ci`, jobs `markdown-lint`, `links`, `secrets`, `repo-checks`, voir `.github/workflows/docs-ci.yml` ; ruleset `protect-main` actif depuis le 08/10/2026 : PR obligatoire, contrôles `markdown-lint`, `links`, `secrets`, `repo-checks`, push forcé et suppression bloqués ; CI code minimale en place depuis MPL-017 — workflow `code-ci`, job `code-checks` (format, traductions à jour, analyse, tests), contrôle requis de `protect-main` ; MPL-026 la complète)* :
  1. `dart format --set-exit-if-changed .`
  2. `flutter analyze` sans avertissement
  3. `flutter test`
  4. Détection de secrets (`gitleaks`)
  5. Vulnérabilités et licences des dépendances
  6. Liste blanche des permissions du manifest de la build release
  7. Documentation à jour
- **Tests fonctionnels :** sur appareil réel, en build release (§6), avant la fermeture d'un item.
- **Snapshots de sprint :** dans `docs/sprints/`.
- **Méthodologies :** dans le dépôt privé `ai-tools`, hors de ce dépôt.

---

## 10. Tester le contrat du moteur audio sur appareil (MPL-017)

La suite `test/contract/audio_engine_contract.dart` tourne en CI contre le fake ; sur appareil, elle tourne contre l'adaptateur `media_kit`. Le test génère lui-même un fichier WAV d'une seconde et un fichier illisible : aucun fichier personnel n'est nécessaire (D27).

1. Brancher le Pixel (ou `adb connect` en Wi-Fi) ; `ANDROID_SERIAL=<id>` s'il y a plusieurs appareils (`flutter devices`).
2. Depuis la racine du dépôt, en mode profile, compilé en natif (AOT) comme la release. `flutter drive` refuse la release (« Flutter Driver (non-web) does not support running in release mode ») et `flutter test integration_test` ne compile qu'en debug. Le lancement de l'application elle-même se valide à part, en build release (D14, §7).

   ```bash
   flutter drive --profile --driver=test_driver/integration_test.dart \
     --target=integration_test/media_kit_audio_engine_test.dart
   ```

   Avec plusieurs appareils, ajouter `-d <id>` (`flutter devices`).

   L'application de test remplace l'application installée.
3. Résultat attendu : `All tests passed.` (8 tests dont 2 ignorés : descripteurs, couverts par MPL-035).
4. Consigner le résultat (OK / KO + sortie) ; ne rien coller de plus que la sortie du test.

---

## 11. Tester la bibliothèque du stockage interne (MPL-018)

Build release (D14), Pixel branché ou en Wi-Fi, quelques fichiers audio dans `Music/` et au moins un autre dossier qui contient de la musique (par exemple un MP3 copié dans `Download/`). Les sonneries ne comptent pas : MediaStore ne les marque pas comme musique.

1. Désinstaller l'application pour repartir d'un premier lancement : `adb uninstall net.trtl3.tuneshell`. Cela efface aussi la bibliothèque enregistrée.
2. `flutter build apk --release && adb install build/app/outputs/flutter-apk/app-release.apk`, puis ouvrir l'application.
3. **Autorisation refusée :** refuser l'accès. Attendu : message d'explication et bouton « Autoriser l'accès ». Le toucher, refuser encore. Attendu : le bouton devient « Ouvrir les réglages » ; le toucher montre d'abord la demande d'Android si elle s'affiche encore, sinon la fiche de l'application. Fermer puis rouvrir l'application : elle ne redemande pas l'accès d'elle-même.
4. **Autorisation accordée :** l'accorder dans les réglages et revenir. Attendu : la liste des dossiers, avec `Music` coché et le nombre de fichiers de chacun.
5. **Indexation :** valider. Attendu : seules les pistes des dossiers cochés apparaissent, sans blocage de l'écran.
6. **Lecture :** toucher une piste. Attendu : la lecture démarre ; la barre du bas montre la piste ; pause, suivante et précédente fonctionnent.
7. **Ajout :** copier un fichier dans `Music/`, attendre quelques secondes (indexation de MediaStore), toucher « Actualiser ». Attendu : la piste apparaît. Sans recherche dans la liste, utiliser un fichier dont le nom se classe en tête (par exemple `000-test.wav`). Un fichier copié par `adb push` n'est marqué comme musique qu'après une analyse : `adb shell content call --uri content://media --method scan_file --arg /storage/emulated/0/Music/000-test.wav`.
8. **Suppression :** supprimer ce fichier, toucher « Actualiser ». Attendu : la piste disparaît.
9. **Dossiers :** toucher « Dossiers », cocher un autre dossier, valider. Attendu : ses pistes apparaissent ; le décocher : elles disparaissent.
10. **Retrait de l'autorisation :** la retirer dans les réglages, revenir dans l'application. Android redémarre alors l'application. Attendu : le message d'explication, sans nouvelle demande automatique ; une fois l'accès rendu, la bibliothèque est intacte.
11. **Retour arrière pendant la lecture :** lancer une piste, faire le geste de retour (ou la touche), attendre quelques secondes, rouvrir l'application. Attendu : pas de plantage, la lecture a continué, la barre montre la piste et une seule piste joue ; recommencer deux fois, puis changer de piste. Sans service au premier plan (MPL-036), Android peut arrêter l'application en arrière-plan : la lecture s'arrête alors, sans plantage. Compter les sorties audio : `adb shell dumpsys audio | grep 'u/pid:<uid>/' | grep -c state:started`.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).


## 12. Tester la lecture en arrière-plan et les contrôles du système (MPL-036)

Build release (D14), installée par-dessus la précédente (`adb install -r`), bibliothèque déjà indexée. Téléphone **débranché** pour les étapes 2 et 9 (`adb` en Wi-Fi si besoin). Un casque Bluetooth et un second téléphone pour l'appel.

1. **Notification :** lancer une piste. Attendu : notification « Lecture » avec titre, artiste ou album, précédent, pause, suivant, arrêt et barre de progression ; même lecteur dans les réglages rapides.
2. **Écran verrouillé :** verrouiller le téléphone 15 minutes. Attendu : la lecture continue et enchaîne les pistes ; l'écran verrouillé montre la piste et ses commandes, qui fonctionnent.
3. **Commandes du système :** depuis la notification, toucher suivant, précédent (avant puis après 3 s de lecture), pause, lecture, et déplacer la barre de progression. Attendu : l'écran de l'application suit (FR-001).
4. **Touches média :** avec le casque Bluetooth, lecture/pause, piste suivante, piste précédente. Attendu : comme à l'étape 3.
5. **Appel :** application en arrière-plan et écran verrouillé, se faire appeler pendant la lecture, décrocher, parler plus d'une minute, raccrocher sans rien toucher. Attendu : pause pendant l'appel, reprise à la fin, notification toujours là ; aucune `ForegroundServiceStartNotAllowedException` dans `adb logcat`. Recommencer en touchant « lecture » deux fois dans la notification pendant l'appel (l'application est déjà en pause : la notification n'offre pas « pause ») : la musique ne joue pas par-dessus l'appel et ne reprend pas au raccrochage (BR-005, règles 1 et 3). Puis, application en arrière-plan, toucher « lecture » dans la notification : la lecture repart et `dumpsys activity services <paquet>` montre `isForeground=true`.
6. **Autre application :** lancer une vidéo ou une autre application de musique. Attendu : pause, sans reprise à la fermeture de l'autre application.
7. **Atténuation :** lancer un guidage GPS (Google Maps) pendant la lecture. Attendu : le volume baisse pendant l'annonce, la lecture continue (BR-005, règle 4). Si le volume ne baisse pas, le noter : la règle 4 devient une ligne « À valider ».
8. **Casque :** débrancher ou déconnecter le casque pendant la lecture. Attendu : pause, sans reprise au rebranchement.
9. **Fermeture :** pendant la lecture, geste de retour, puis retirer l'application des applications récentes. Attendu : la lecture continue, la notification reste ; la toucher rouvre l'application sur la piste en cours. Mettre en pause, retirer encore l'application des récentes : la notification disparaît.
10. **Arrêt :** relancer une piste, toucher arrêt dans la notification. Attendu : la lecture s'arrête et la notification disparaît. Laisser la file arriver à sa fin : même résultat. Puis : lancer une piste, geste de retour, toucher arrêt dans la notification, attendre 10 s, rouvrir l'application. Attendu : l'application redémarre normalement ; aucun `Fatal signal` dans `adb logcat`.
11. **Changement de piste :** pendant la lecture, toucher une autre piste dans la liste. Attendu : la notification et l'écran verrouillé changent de piste sans disparaître ni clignoter.
12. **Touche média à froid :** mettre en pause, retirer l'application des récentes, attendre que le processus ait disparu (`adb shell pidof net.trtl3.tuneshell` vide), puis appuyer sur lecture du casque Bluetooth. Attendu : rien ne joue (la file n'est pas conservée) et aucun message « l'application s'est arrêtée » ; noter toute `ForegroundServiceDidNotStartInTimeException` dans `adb logcat`. Si le processus reste en cache après le retrait des récentes, le terminer avec `adb shell am kill net.trtl3.tuneshell` ; fermer d'abord toute autre application dont la session média est active (`dumpsys media_session`, « Sessions Stack » vide), sinon elle reçoit la touche. Puis ouvrir l'application depuis son icône sans la tuer. Attendu : la bibliothèque s'affiche (pas d'écran de chargement bloqué) et une piste se lance ; aucune `MissingPluginException` dans `adb logcat`.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27). Vérifications par adb : `dumpsys activity services <paquet>` (`isForeground=true`, type `0x2`), `dumpsys media_session` (état de la session), `dumpsys audio` (« Audio Focus stack »).
13. **Détails et pochette (MPL-057) :** lancer une piste avec étiquettes et pochette, ouvrir la notification et verrouiller l'écran. Attendu : titre, artiste, album et pochette, pas le nom du fichier ; `adb shell dumpsys media_session` montre le titre et l'artiste. Puis une piste sans étiquettes ni pochette : le nom du fichier, sans image et sans erreur. Puis, juste après un lancement à froid, lancer une piste avant la fin de la lecture des étiquettes : la notification passe du nom du fichier au titre quand elles arrivent.

## 13. Tester la bibliothèque d'un disque amovible, les tags et les pochettes (MPL-037)

Build release (D14), installée par-dessus la précédente (`adb install -r`). Un SSD USB-C formaté en exFAT, `adb` en Wi-Fi puisque le port USB-C est pris (`ANDROID_SERIAL` s'il y a plusieurs appareils). Aucun titre de piste, nom de fichier, chemin ni identifiant de volume dans le dépôt ni dans les comptes rendus (D27) : les exports restent hors du dépôt.

**Jeu d'essai synthétique.** Générer le jeu hors du dépôt, avec `ffmpeg`, puis le copier sur le SSD. Les fichiers contiennent des tags et une pochette fabriqués, jamais de musique personnelle :

```bash
mkdir -p ~/tuneshell-fixtures && cd ~/tuneshell-fixtures
ffmpeg -f lavfi -i "color=c=red:s=600x600:d=1" -frames:v 1 cover-a.png
ffmpeg -f lavfi -i "color=c=blue:s=300x300:d=1" -frames:v 1 cover-b.png
for i in $(seq 1 200); do
  cover=cover-a.png; [ $((i % 2)) -eq 0 ] && cover=cover-b.png
  ffmpeg -loglevel error -f lavfi -i "sine=frequency=$((200 + i)):duration=3" -i "$cover" \
    -map 0 -map 1 -c:a libmp3lame -c:v mjpeg -id3v2_version 3 \
    -metadata title="Fixture $i" -metadata artist="Artist $((i % 20))" \
    -metadata album="Album $((i % 10))" -metadata track="$i" "base-$i.mp3"
done
```

Pour le test à 10 000 pistes, copier chacun des 200 fichiers 50 fois, sous des noms différents, dans 100 sous-dossiers du SSD (`TuneShellTest/d00` à `d99`). Pour les cas particuliers, ajouter dans un dossier à part : un fichier `._x.mp3`, un sous-dossier `.cache` avec un MP3, un sous-dossier avec un fichier `.nomedia`, un fichier MP3 vide (illisible), un MP3 sans tags ni pochette.

**Mesures à consigner pendant le test (ADR-008, ADR-009).** Elles n'ont pas été faites avant la livraison de MPL-037 : le code suppose que l'UUID se déduit du dossier choisi et que 2 lectures en parallèle conviennent.

- **Étape 0, UUID du volume :** avec le SSD branché, `adb shell sm list-volumes all` donne le volume public et son UUID (ne pas le consigner dans le dépôt, D27). Après l'étape 1, vérifier que le disque s'affiche avec le nom du volume, qu'il passe « Non connecté » quand on le débranche, et qu'une piste se lit ; si le SSD ne se laisse pas identifier, arrêter et revenir à `/cadrer` (ADR-008).
- **Étape 0b, débit des tags :** noter le temps de lecture des tags de 1 000 pistes avec 1, 2 et 4 lectures en parallèle (`parallelism` de `TagIndexer`, changé le temps de la mesure sur un build de mesure), puis l'effet sur une lecture en cours. La plus petite valeur qui tient le débit visé devient la limite de BR-006.4 ; si ce n'est pas 2, changer la valeur par défaut. Consigner chiffres et choix dans ADR-009.

**Étapes.**

1. **Ajout d'un dossier :** ouvrir l'écran des disques (icône USB), « Ajouter un dossier », choisir `TuneShellTest/d00` dans le sélecteur d'Android, accorder l'accès. Attendu : le disque apparaît avec le nom du volume, « Connecté » ; ses pistes apparaissent tout de suite avec le nom de fichier comme titre, sans attendre les tags (FR-006.7). Choisir un dossier du téléphone : message « Ce dossier est dans le stockage du téléphone… ».
2. **Droit conservé :** arrêt forcé de l'application, puis redémarrage du téléphone, SSD branché. Attendu : les pistes du SSD sont disponibles sans nouveau choix de dossier.
3. **Tags et pochettes :** observer la bande de progression « Lecture des étiquettes : x / y ». Attendu : titres, artistes et pochettes remplacent peu à peu les noms de fichiers ; l'écran reste fluide ; lancer une piste du SSD pendant la lecture des tags ne la coupe pas ; deux pistes du même album n'enregistrent qu'une image (compter les fichiers : `adb shell run-as` est impossible en release, compter sur une build debug ou s'en tenir à la taille du dossier de données dans les réglages d'Android).
4. **Lecture et enchaînement :** lancer une piste du SSD, enchaîner dix pistes, écran verrouillé, application en arrière-plan. Attendu : lecture normale ; notification et écran verrouillé affichent le titre ; aucun message d'erreur.
5. **Descripteurs (build debug) :** sur une build **debug**, `adb shell run-as net.trtl3.tuneshell ls -l /proc/self/fd` n'est pas utilisable (il liste le processus de `ls`) ; utiliser `PID=$(adb shell pidof net.trtl3.tuneshell); adb shell "run-as net.trtl3.tuneshell sh -c 'ls -l /proc/$PID/fd'"` (les guillemets imbriqués sont indispensables : sans eux `sh -c` ne reçoit que `ls`) et compter les lignes qui pointent vers un fichier du volume (le nom du fichier en cours y apparaît). Attendu : le nombre revient à son niveau de départ après dix pistes enchaînées puis un arrêt (BR-006.2). Ce comptage n'est possible qu'en build debug : il ne remplace pas le test en release des autres étapes.
6. **Disque absent :** retirer le SSD, ouvrir l'application. Attendu : ses pistes sont grisées et restent dans la bibliothèque ; l'écran des disques indique « Non connecté » ; une file qui les rencontre les saute avec un message (BR-001). Rebrancher, revenir dans l'application. Attendu : les pistes sont de nouveau disponibles sans nouveau choix de dossier.
7. **Accès à renouveler :** Android ne retire pas un droit de dossier sans action de l'utilisateur, et effacer les données de l'application efface aussi la base : pas de moyen simple de le provoquer. Noter « non testé » pour FR-006.11 (la logique est couverte par les tests automatisés) sauf si un moyen apparaît.
8. **Fichiers ignorés :** choisir le dossier des cas particuliers. Attendu : ni `._x.mp3`, ni le sous-dossier caché, ni le dossier à `.nomedia` ; le MP3 vide est listé (nom de fichier) et lisible par le moteur uniquement s'il l'est, sinon la lecture signale l'échec (BR-003) ; le MP3 sans tags garde son nom de fichier et l'image de remplacement.
9. **Actualiser :** ajouter, supprimer et modifier un fichier sur le SSD, toucher « Actualiser ». Attendu : la piste ajoutée apparaît, la supprimée disparaît, la modifiée est relue ; les autres gardent leur identité.
10. **Parcours coupé :** débrancher le SSD pendant l'actualisation. Attendu : un message signale l'échec et la bibliothèque est gardée. Sans MPL-035, Android peut tuer l'application à ce moment (ADR-008) : le noter ; le parcours reprend au lancement suivant.
11. **Lecture des tags reprise :** avec une lecture de tags en cours (10 000 pistes), fermer l'application puis la rouvrir. Attendu : seules les pistes encore en attente sont lues.
12. **Décocher un dossier :** avec deux dossiers du SSD, retirer l'un. Attendu : ses pistes disparaissent, l'autre reste ; le droit d'accès est libéré (vérifier avec `adb shell dumpsys package net.trtl3.tuneshell`, section des permissions d'URI).
13. **Pochettes du stockage interne :** laisser la lecture se terminer sur le téléphone. Attendu : les pistes du téléphone qui ont une pochette l'affichent dans la liste et la barre de lecture.
14. **10 000 pistes :** ajouter `TuneShellTest` entier. Noter : durée du parcours, durée de la lecture des tags, fluidité du défilement, taille des données de l'application avant et après (pochettes), mémoire (`adb shell dumpsys meminfo net.trtl3.tuneshell`).

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 14. Tester les fondations du design (MPL-016)

Build release (D14) installée par-dessus la précédente (`adb install -r`), bibliothèque déjà indexée, SSD branché pour l'étape 5. La page de démonstration n'existe pas en release : elle se teste avec une build **profile** (étape 7).

1. **Thème :** dans les réglages d'Android, passer du thème clair au thème sombre, application ouverte. Attendu : l'application change de thème sans redémarrer ; titres en Manrope, texte en Inter ; barre de navigation et listes lisibles dans les deux thèmes.
2. **Quatre onglets :** toucher Albums, Artistes, Réglages, puis Pistes. Attendu : Albums et Artistes affichent « Cette vue arrive bientôt. » ; Réglages aussi (en release) ; Pistes retrouve la liste à la même position.
3. **Retour système :** depuis Albums, faire le geste Retour. Attendu : Pistes s'affiche ; un second Retour quitte l'application.
4. **Paysage :** lancer une piste, faire pivoter le téléphone. Attendu : la barre du bas devient un rail à gauche ; la lecture, l'onglet courant et la position de la liste ne changent pas.
5. **Écrans existants :** `HOWTO.md` §12 (étapes 1 et 12) et §13 (étapes 1, 4 et 6). Attendu : bibliothèque, disques et lecture comme avant ; la barre de lecture reste au-dessus de la navigation dans chaque onglet ; une indexation en échec montre un bandeau au-dessus de la liste, jamais par-dessus.
6. **Réseau :** `aapt2 dump permissions app-release.apk`. Attendu : pas de `INTERNET`.
7. **Page de démonstration (profile) :** `flutter build apk --profile`, `adb install -r build/app/outputs/flutter-apk/app-profile.apk`, Réglages › Galerie de composants. Comparer chaque section aux captures (`docs/design/screens/png/composants-clair.jpg` et `-sombre.jpg`) en clair et en sombre : lignes de piste, repères de source, cartes de disque, bandeaux, pochettes, bouton « En cours ».
8. **Index sur 5 000 lignes (profile) :** « Open the 5,000-row list ». Attendu : poignée fine au bord droit ; un défilement normal n'ouvre pas l'index ; un glissé depuis la poignée ouvre la colonne « # A–Z », la lettre sous le doigt grossit avec ses voisines, une bulle indique la lettre et le nombre, la liste suit en temps réel, une vibration légère à chaque lettre, les lettres vides (Q, X, Y) sont grisées et sautées, la colonne disparaît 600 ms après le lâcher. Un toucher sans glisser sur la poignée ouvre la grille « Go to letter » (textes en anglais : la galerie n'est pas traduite). Avec l'interrupteur de la barre, l'index passe à gauche.
9. **Index et geste Retour :** en navigation par gestes, glisser horizontalement depuis le bord droit **sur la poignée** : la page reste ; depuis le bord droit **ailleurs** : Retour s'exécute.
10. **Rotation avec l'index :** ouvrir la liste de 5 000 lignes, faire pivoter le téléphone, puis glisser depuis la poignée à sa nouvelle place. Attendu : l'index répond et le Retour reste exclu sur la poignée (le rectangle d'exclusion suit la rotation).
11. **Fluidité :** faire défiler la liste de 5 000 lignes au doigt et à la volée ; noter toute saccade. `adb shell dumpsys gfxinfo` ne compte pas les images de Flutter : le jugement est visuel (60 i/s visés).
12. **TalkBack :** activer TalkBack ; la poignée de la galerie annonce « Go to letter » (« Aller à la lettre » dans l'application, quand l'index y sera branché) ; ses gestes d'ajustement changent de lettre ; chaque bouton-icône annonce un libellé. Texte agrandi à 200 % : pas de texte coupé dans les onglets et la galerie.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 15. Tester la liste de pistes (MPL-045)

Build release (D14) installée par-dessus la précédente (`adb install -r`) : la base passe de la version 2 à la version 3 au premier lancement. Bibliothèque réelle déjà indexée (plus de 5 000 pistes), SSD d'abord branché. Les étapes 1 à 4 se font en clair puis en sombre.

1. **Migration :** lancer l'application installée par-dessus l'ancienne. Attendu : la liste s'affiche, aucune piste perdue (le nombre de la ligne de compte est celui d'avant), le SSD a un repère (forme colorée) ; les pistes du téléphone ont un cercle neutre.
2. **En-tête :** « Pistes », une loupe grisée (infobulle « Rechercher (bientôt) »), puis les pastilles Actualiser, Dossiers et Disques. Attendu : rien ne recouvre la liste ; la ligne de compte dit « N pistes » et « Titre A→Z » à droite.
3. **Repères :** chaque ligne a son repère avant l'artiste. Attendu : cercle pour le téléphone, forme colorée pour le SSD, lisibles en clair et en sombre ; une piste sans artiste dit « Artiste inconnu ».
4. **Tri :** un titre qui commence par « É » est rangé parmi les E ; les titres qui commencent par un chiffre ou un symbole sont en tête.
5. **Bandeau, SSD débranché :** débrancher le SSD. Attendu : « N pistes ignorées : `nom` absent » avec « Voir » ; la pastille Disques porte « 1 absent » ; les pistes du SSD sont grisées avec l'icône de prise ; la ligne de compte ajoute « · N indisponibles ». « Voir » ouvre l'écran des disques.
6. **Masquer :** toucher la croix du bandeau. Attendu : il disparaît ; rebrancher puis débrancher le SSD le fait revenir.
7. **Piste grisée :** toucher une piste du SSD absent. Attendu : un message « Branche `nom` pour lire cette piste » ; rien ne se lance, aucune erreur de lecture.
8. **Lecture qui saute :** lancer une piste du téléphone avec des pistes du SSD absent dans la suite. Attendu : le message court « N pistes ignorées : disque absent » existe toujours.
9. **Index :** rebrancher le SSD. Poignée fine au bord droit ; un glissé depuis la poignée ouvre « # A–Z » avec la bulle ; la liste suit en temps réel ; les lettres sans titre sont grisées et sautées ; un toucher sur la poignée ouvre la grille « Aller à la lettre ». Le geste Retour, depuis la poignée, ne quitte pas l'application ; depuis le bord droit ailleurs, il agit. Aller dans Réglages puis revenir : l'exclusion suit la vue au premier plan.
10. **Bouton « En cours » :** lancer une piste, faire défiler loin d'elle. Attendu : « En cours » apparaît avec la flèche vers la piste, se replie en icône pendant le défilement ; le toucher centre la ligne et l'éclaire un instant ; il disparaît quand la ligne est visible. Arrêter la lecture sans quitter : la piste jouée reste proposée sous « Dernière jouée ».
11. **Progression :** « Actualiser » après avoir modifié des fichiers, ou une première indexation : « Recherche des fichiers audio… » avec des lignes en squelette, puis « Lecture des étiquettes : N / M » au-dessus de la liste, sans masquer aucune ligne.
12. **États vides :** retirer tous les dossiers : « Aucun dossier choisi » et « Choisir des dossiers ». Choisir un dossier sans audio : « Ta bibliothèque est vide » avec « Choisir des dossiers » et « Actualiser ».
13. **Paysage :** pivoter le téléphone. Attendu : rail à gauche, en-tête et bandeaux lisibles, première piste visible et touchable, index et bouton en place.
14. **Fluidité (profile) :** `flutter build apk --profile`, installer, faire défiler la bibliothèque réelle au doigt et à la volée. Noter toute saccade (60 i/s visés) ; la dernière ligne reste atteignable sous le bouton.
15. **TalkBack et texte à 200 % :** une ligne se lit « titre, artiste, durée, état, source `nom` » ; la poignée annonce « Aller à la lettre ». À 200 %, aucune ligne n'est coupée (les lignes grandissent).

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 16. Tester le premier lancement et le choix des dossiers (MPL-044)

Build release (D14) installée par-dessus la précédente. Un « premier lancement » demande d'effacer les données de l'application : cela supprime la base (la bibliothèque est reconstruite par l'indexation) et retire l'accès accordé. Effacer les données : Réglages d'Android › Applications › TuneShell › Stockage › Effacer les données (ou `adb shell pm clear net.trtl3.tuneshell`). SSD branché pour l'étape 8. Chaque étape se fait en clair puis en sombre si le temps le permet.

1. **Accueil :** lancer l'application après l'effacement. Attendu : logo, « Bienvenue dans TuneShell », « Ta musique, chez toi. », trois promesses, deux points d'étape, bouton « Commencer » ; aucun dialogue d'Android.
2. **Explication :** toucher « Commencer ». Attendu : « Étape 2 sur 2 », « Autoriser l'accès à ta musique », deux garanties, « Autoriser l'accès », « Pas maintenant » ; toujours aucun dialogue.
3. **Refus simple :** « Autoriser l'accès », puis « Ne pas autoriser » dans le dialogue d'Android. Attendu : retour à l'explication avec le bandeau « Accès refusé… » ; le bouton dit « Réessayer ».
4. **Refus définitif :** « Réessayer », puis refuser de nouveau (Android peut afficher « Ne plus demander »). Attendu : « L'accès est bloqué », les quatre étapes, « Ouvrir les réglages », « Choisir un dossier à la place » et la note sur les disques amovibles.
5. **Retour des réglages :** « Ouvrir les réglages », accorder « Musique et audio », revenir dans l'application. Attendu : l'écran des dossiers s'affiche sans autre geste.
6. **Dossiers :** « Music » est coché, chaque ligne dit « N fichiers audio », le résumé du bas dit « 1 dossier · N fichiers » et suit les cases ; toute la ligne se coche. Tout décocher : « Continuer » est grisé et le message « Coche au moins un dossier pour continuer. » remplace le résumé.
7. **Continuer :** cocher « Music », « Continuer ». Attendu : la bibliothèque s'affiche et l'indexation démarre.
8. **Choisir un dossier à la place :** reprendre à l'étape 4 (effacer les données, refuser deux fois), SSD branché, toucher « Choisir un dossier à la place », choisir un dossier du SSD. Attendu : la bibliothèque affiche la musique du SSD. Choisir un dossier du téléphone : le message « Ce dossier est dans le stockage du téléphone… » et l'écran bloqué reste.
9. **Pas maintenant :** effacer les données, « Commencer », « Pas maintenant ». Attendu : la bibliothèque montre « Accès à ta musique non accordé » et « Autoriser l'accès », sans indexation ; ce bouton ramène à l'explication. Quitter puis relancer : l'accueil revient (accès jamais demandé).
10. **Modifier plus tard :** depuis la bibliothèque, pastille « Dossiers ». Attendu : même écran, flèche de retour et geste Retour qui ramènent à la liste sans changement, bouton « Valider » (et non « Continuer »).
11. **Aucun fichier audio / erreur :** difficile à provoquer sur l'appareil ; couverts par les tests de widgets (HOWTO : non testé sur appareil).
12. **Paysage, texte à 200 %, TalkBack :** sur l'accueil, l'explication, l'écran bloqué et les dossiers : rien n'est coupé, les boutons restent atteignables en faisant défiler, tous les boutons sont lus avec leur libellé, « Étape N sur 2 » est lu.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 17. Tester la lecture : mini-lecteur, lecteur, file d'attente (MPL-047)

> Les essais TalkBack et texte à 200 % de cette section sont reportés à MPL-049 (décision du 2026-10-24) : ne pas les faire ici.

Build release (D14) installée par-dessus la précédente. Bibliothèque réelle (plus de 5 000 pistes) déjà indexée, SSD branché pour les étapes 9 et 10. Chaque étape se fait en clair puis en sombre si le temps le permet. La notification et l'écran verrouillé ne changent pas : les rejouer avec `HOWTO.md` §12 (étapes 1, 2, 4 et 5), car le contrôleur de lecture a changé.

1. **Mini-lecteur :** lancer une piste. Attendu : un mini-lecteur de 64 dp au-dessus de la navigation, avec pochette, titre, repère de source puis artiste, trois boutons, une fine barre qui avance ; il reste en changeant d'onglet. « Pause » et « Lecture » alternent au même endroit.
2. **Sans étiquettes :** lancer un fichier sans titre ni pochette. Attendu : nom du fichier tronqué, « Artiste inconnu », tuile neutre.
3. **Ouvrir et fermer le lecteur :** toucher la partie gauche du mini-lecteur ; recommencer en glissant vers le haut. Attendu : la pochette grandit en transition. Fermer par « Réduire », puis par un glissé vers le bas, puis par le geste Retour : la vue et sa position sont retrouvées. Pivoter le téléphone lecteur ouvert : il reste ouvert, sur deux colonnes en paysage.
4. **Informations :** « Lecture depuis Pistes · Titre A→Z », le titre, « artiste · album », le repère suivi du nom de la source et des étiquettes connues ; une piste sans étiquettes donne le format et le dossier ; le cœur est grisé.
5. **Curseur :** déplacer le curseur et relâcher : la lecture reprend à cet endroit, une seule fois. Avec TalkBack, avancer et reculer par pas de 5 s ; la valeur lue est « 1:38 sur 4:18 ».
6. **Aléatoire :** l'activer au milieu de la liste. Attendu : la piste en cours ne change pas, un point apparaît sous l'icône, les pistes suivantes sont mélangées (le bouton « À suivre » le montre). Le désactiver : l'ordre de la liste revient, la piste en cours reste la même.
7. **Répéter :** trois appuis : toutes les pistes, une piste, désactivé (icône « une piste », point). Laisser finir une piste en mode « une piste » : elle recommence. En mode « toutes », laisser finir la dernière piste d'une courte file : la lecture reprend au début.
8. **File d'attente :** « À suivre · N pistes ». Attendu : la feuille dit « N pistes · durée », montre « En cours » puis « À suivre » ; ouverture sans attente avec la bibliothèque réelle, défilement fluide. Glisser une poignée : la piste est jouée à sa nouvelle place ; glisser une ligne sur le côté : la piste est retirée, un message le dit ; toucher une ligne la lit ; « Vider la suite » ne laisse que la piste en cours, qui s'arrête à sa fin.
9. **Disque absent :** débrancher le SSD pendant la lecture d'une piste du téléphone, avec des pistes du SSD dans la suite : elles sont grisées « non connecté, sera ignorée » et la lecture les saute.
10. **Source perdue :** lire une piste du SSD, le débrancher. Attendu : la lecture s'arrête ; le mini-lecteur dit « Arrêt : `nom` débranché » avec l'icône de prise, la pochette est atténuée ; le lecteur ouvert montre le bandeau « Lecture arrêtée : `nom` débranché ». Rebrancher : rien ne reprend, le message reste jusqu'à ce que « Lecture » soit touché.
11. **Fichier illisible :** lancer un fichier endommagé, lecteur ouvert. Attendu : la lecture passe à la suivante ; un bandeau dit « Impossible de lire « … » : fichier endommagé. Piste suivante lancée. » avec une croix, sans message en bas de l'écran. Fermé, le lecteur laisse le message en bas de l'écran comme avant.
12. **Menu d'appui long :** dans la liste, appui long sur une piste. Attendu : « Lire ensuite » et « Ajouter à la file », avec un message de confirmation. Sans lecture en cours, la piste démarre. Vérifier l'ordre dans la file.
13. **Bouton « En cours » :** inchangé dans la liste (HOWTO §15, étape 10) ; le seul nouveau cas est une piste en cours qui n'est plus dans la liste (dossier retiré pendant la lecture) : le bouton ouvre alors le lecteur.
14. **TalkBack, texte à 200 %, paysage :** les boutons du mini-lecteur et du lecteur sont lus avec leur libellé ; aléatoire et répéter annoncent leur état ; les poignées de la file sont lues « Déplacer `titre` » et la file offre « Retirer de la file », « Monter », « Descendre ». À 200 %, rien n'est coupé et le lecteur défile.
15. **Pochette :** regarder la grande pochette (348 dp) d'une piste dont la pochette vient d'un fichier : noter si elle est floue (images de 512 pixels au plus, FR-007).

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 18. Tester les albums et les artistes (MPL-048)

> Les essais TalkBack et texte à 200 % de cette section sont reportés à MPL-049 (décision du 2026-10-24) : ne pas les faire ici.

Build release (D14) installée par-dessus la précédente. Bibliothèque réelle (plus de 5 000 pistes) déjà indexée, SSD branché pour les étapes 4 et 11. Chaque étape se fait en clair puis en sombre si le temps le permet. Consigner les comptes (albums, artistes) sans noms (D27).

1. **Grille d'albums :** ouvrir « Albums ». Attendu : « N albums » et « Album A→Z » ; une grille de pochettes sur deux colonnes (plus en paysage), triée par titre ; chaque carte avec titre, repère de source puis « artiste · année » et « N pistes » sur une troisième ligne ; l'album inconnu est en tête.
2. **Regroupement :** un album du téléphone et du SSD n'a qu'une carte avec ses repères ; un même titre chez deux artistes fait deux cartes ; une compilation sans artiste d'album se découpe par artiste de piste (limite connue, BR-010) : noter combien de cartes d'une piste cela donne.
3. **Détail d'un album :** toucher une carte. Attendu : le détail s'ouvre dans l'onglet, la navigation et le mini-lecteur restent ; pochette, titre, artiste en couleur, « année · genre », « N disques · N pistes · durée » ; pistes numérotées, sous « Disque 1 », « Disque 2 » seulement s'il y a plusieurs disques. **Vérifier l'ordre disque puis piste** sur un album qui a des numéros dans le désordre dans ses fichiers.
4. **Disque absent :** débrancher le SSD. Attendu : ses albums et artistes sont grisés avec l'icône de prise ; leur détail s'ouvre ; toucher une piste dit « Branche … pour lire cette piste » et ne lance rien.
5. **Lire, Aléatoire :** « Lire » lance l'album dans l'ordre ; le lecteur dit « Lecture depuis Album · … » ; l'aléatoire est éteint. « Aléatoire » le rallume et mélange la file. Toucher la 3e piste : la lecture démarre sur elle, avec l'album pour file, dans l'ordre disque puis piste.
6. **Retour :** depuis un détail, le geste Retour ramène à la grille, au même endroit ; un second Retour ramène à Pistes, un troisième quitte l'application. La flèche du détail fait comme le premier Retour.
7. **Index :** glisser depuis la poignée sur Albums puis sur Artistes : la grille ou la liste suit la lettre en temps réel, les lettres sans élément sont grisées. Le geste Retour reste exclu sur la poignée de la vue au premier plan seulement : depuis le bord droit de Pistes, la poignée n'est plus protégée quand Albums est affiché.
8. **Artistes :** ouvrir « Artistes ». Attendu : « N artistes · regroupés par artiste de l'album », avatars à initiale en deux teintes, « N albums · N pistes », intercalaires de lettres, « Artiste inconnu » sous « # ».
9. **Détail d'un artiste :** avatar, « N albums · N pistes · durée », « Tout lire » et « Aléatoire », carrousel d'albums, puis toutes les pistes album par album. Toucher un album du carrousel ouvre son détail, Retour revient à l'artiste. « Tout lire » lance dans l'ordre des albums ; le lecteur dit « Artiste · … ».
10. **Ajouter à la file :** appui long sur une carte d'album et sur une ligne d'artiste. Attendu : « Lire ensuite » et « Ajouter à la file » ; l'album arrive après la piste en cours ou à la fin, dans l'ordre disque puis piste ; le message dit « Lecture ensuite : … » ou « Ajouté à la file : … ». Ouvrir la file d'attente pour vérifier l'ordre.
11. **Piste en cours :** pendant la lecture d'un album, la piste porte ▶ et la ligne est surlignée dans le détail de l'album et dans celui de l'artiste.
12. **Paysage, TalkBack, texte à 200 % :** en paysage la grille a plus de colonnes et le rail est à gauche ; avec TalkBack une carte se lit « titre, artiste · année » (et « indisponible : … non connecté » si grisée), une ligne d'artiste « nom, N albums · N pistes », une piste « Piste 3, titre, durée, en lecture » ; à 200 %, rien n'est coupé.
13. **Fluidité (profile) :** `flutter build apk --profile`, faire défiler la grille et la liste d'artistes de la bibliothèque réelle au doigt et à la volée ; noter toute saccade (60 i/s visés) et le temps d'ouverture de l'onglet Albums.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 19. Tester les réglages (MPL-051)

Build release (D14) installée par-dessus la précédente : la base passe de la version 3 à la version 4 au premier lancement (rien ne doit être perdu : la bibliothèque, les repères, les pochettes). Bibliothèque réelle déjà indexée, SSD branché pour les étapes 6 et 9. Les essais TalkBack et texte à 200 % sont reportés à MPL-049 (décision du 2026-10-24) : ne pas les faire ici.

1. **Migration :** lancer l'application installée par-dessus l'ancienne. Attendu : la liste des pistes s'affiche comme avant ; Réglages montre les valeurs par défaut (thème Système, couleurs du fond d'écran éteintes, index à droite, pause au débranchement et actualisation au démarrage allumées).
2. **Écran :** ouvrir « Réglages ». Attendu : quatre sections (Bibliothèque, Apparence, Lecture, À propos), pas de « Reprendre là où j'en étais » ni de « Ignorer les fichiers courts ». La galerie de composants n'est pas là en release.
3. **Thème :** choisir « Sombre » : tout l'application devient sombre aussitôt, lecteur et feuilles compris ; « Clair » ; « Système » suit le téléphone en direct (basculer le thème d'Android). Fermer l'application par les récentes et la rouvrir : le thème choisi est retenu, sans passer un instant par l'autre.
4. **Couleurs du fond d'écran :** les allumer sur Android 17. Attendu : les couleurs de l'application suivent le fond d'écran ; les repères de source gardent leurs couleurs. Changer de fond d'écran Android : l'application suit. Les éteindre : le menthe revient.
5. **Index à gauche :** allumer. Attendu : la poignée et la colonne de l'index sont à gauche dans Pistes, Albums et Artistes, la bulle de la lettre à droite du doigt ; le geste Retour depuis le bord gauche ne quitte pas l'application sur la poignée ; depuis le bord droit il agit. Éteindre : retour à droite.
6. **Dossiers de musique :** la ligne dit « N dossiers · … ». La toucher : le choix s'ouvre dans l'onglet avec une flèche de retour et le mini-lecteur visible ; cocher ou décocher un dossier puis « Valider » : retour sur Réglages, la bibliothèque se réindexe (bandeau dans Pistes). Le Retour du système et la flèche ramènent sur Réglages sans rien changer. Sans accès aux fichiers audio (retirer l'autorisation dans les réglages d'Android) : la ligne ramène à l'explication d'accès.
7. **Pistes sans pastilles :** l'en-tête de Pistes ne montre que « Pistes » et la loupe grisée. Les pastilles Actualiser, Dossiers et Disques n'existent plus. Avec une bibliothèque vide ou sans dossier, « Choisir des dossiers » ouvre le même choix en page.
8. **Tirer pour actualiser :** copier un fichier audio sur le téléphone, puis tirer la liste de Pistes vers le bas, au sommet : le cercle tourne, la bibliothèque se réindexe, le fichier apparaît. Même geste sur Albums et Artistes. Un second geste pendant l'indexation ne relance rien. « Actualiser maintenant » (Réglages) fait pareil et se grise pendant l'indexation.
9. **Disques amovibles :** la ligne dit le nom du disque et son état. Débrancher le SSD : « non connecté » et le badge « 1 absent » ; la toucher ouvre l'écran des disques dans l'onglet. Le bandeau « Voir » de Pistes y mène toujours.
10. **Actualiser au démarrage :** éteindre, ajouter un fichier audio, fermer l'application par les récentes, la rouvrir : le fichier n'est pas dans la liste ; « Actualiser maintenant » le fait apparaître. Rallumer le réglage : au lancement suivant, le nouveau fichier apparaît seul.
11. **Casque :** lecture dans un casque filaire puis Bluetooth. Avec « Pause si le casque est débranché » allumé : débrancher ou déconnecter met en pause. Éteint : la lecture continue (sur le haut-parleur) ; rien d'autre ne change (un appel met toujours en pause).
12. **À propos :** « TuneShell 0.1.0 » ouvre la page : version, « © 2026 Eloi BERTIN », licence GPL-3.0-or-later, adresse du code source (texte sélectionnable), « Licences des composants » : la liste contient TuneShell (GPL), Manrope, Inter et les paquets.
13. **Confidentialité :** la page dit qu'aucune donnée n'est collectée, ce qui reste sur le téléphone et ce que l'application demande à Android.
14. **Retour :** depuis chaque sous-page, le Retour du système revient sur Réglages, puis sur Pistes, puis quitte l'application.
15. **Réglages retenus :** changer plusieurs réglages, arrêter l'application de force (Réglages d'Android › Applications › Forcer l'arrêt), la rouvrir : tous les réglages sont ceux choisis.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 20. Tester la recherche (MPL-055)

Build release (D14) installée par-dessus la précédente, bibliothèque réelle (plus de 7 500 pistes si possible), SSD branché pour l'étape 9. TalkBack et texte à 200 % : à l'étape 12 seulement (reportés sinon à MPL-049).

1. **Ouvrir :** dans Pistes, toucher la loupe. Attendu : le titre est remplacé par un champ avec la flèche de retour, le clavier s'ouvre. Même chose dans Albums et Artistes (suggestions « Rechercher une piste / un album / un artiste »).
2. **Frappe :** taper quelques lettres d'un titre. Attendu : la liste se réduit à chaque lettre, sans saccade (60 i/s visés sur toute la bibliothèque), « N résultats » remplace le compte, l'index alphabétique disparaît.
3. **Casse, accents, mots :** chercher « ecris » pour une piste accentuée ; chercher deux mots d'un même album et artiste dans l'ordre inverse. Attendu : les pistes sont trouvées.
4. **Champs :** chercher un nom d'artiste, puis un nom d'album (Pistes), puis une partie d'un titre d'album ou d'un artiste (Albums, Artistes). « inconnu » ne trouve pas les pistes sans étiquette.
5. **Aucun résultat :** taper une suite absurde. Attendu : « Aucun résultat pour « … » » et « Effacer la recherche » ; le toucher ferme la recherche et rend la liste entière.
6. **Lancer un résultat :** toucher le deuxième résultat. Attendu : il se lance ; ouvrir la file d'attente : elle contient les résultats dans leur ordre ; le lecteur dit « Recherche · … ».
7. **Entre les vues :** laisser une recherche ouverte dans Pistes, aller dans Albums puis revenir : la recherche est intacte. Dans Albums, ouvrir un album d'un résultat, revenir : résultats et texte intacts, le clavier ne se rouvre pas. Fermer l'application par les récentes et la rouvrir : plus aucune recherche.
8. **Clavier :** la touche « rechercher » ferme le clavier et garde les résultats ; faire défiler la liste ferme le clavier ; changer d'onglet ferme le clavier.
9. **Disque absent :** SSD débranché, chercher une de ses pistes. Attendu : la ligne est grisée, la toucher explique quoi brancher et ne lance rien.
10. **Retour :** avec une recherche ouverte, le Retour du système ferme d'abord le clavier (Android), puis la recherche (la liste complète revient), puis fait le Retour habituel. Avec un détail ouvert depuis un résultat, Retour ferme le détail, puis la recherche.
11. **Bandeaux et actualisation :** pendant une recherche, le bandeau de source absente reste en haut ; tirer la liste vers le bas actualise toujours la bibliothèque.
12. **Paysage, TalkBack, texte à 200 % :** en paysage le champ garde sa largeur ; avec TalkBack le champ est annoncé avec son suggestion et le nombre de résultats est dit environ une demi-seconde après la dernière frappe ; à 200 %, rien n'est coupé.

Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

## 21. Tester la reprise de la lecture (MPL-053)

Build release (D14) installée par-dessus la précédente, bibliothèque réelle (plus de 7 500 pistes si possible), SSD branché pour l'étape 7. Ne pas toucher à l'application pendant les attentes. Consigner le résultat (OK / KO + détails) de chaque étape, sans titre de piste ni nom de fichier (D27).

1. **Réglage :** Réglages, section Lecture. Attendu : « Reprendre là où j'en étais » existe, activé, avec « Restaure la file d'attente au démarrage ».
2. **Enregistrer :** lancer un album, laisser jouer, passer à la piste suivante, aller vers la mi-piste, activer l'aléatoire puis la répétition « toutes », mettre en pause. Noter la piste, la position et le contenu de la file.
3. **Retrait des récentes, en pause :** retirer l'application des applications récentes, la rouvrir. Attendu : le mini-lecteur apparaît en pause sur la même piste, avec la progression à la même position ; la file du lecteur est la même ; aléatoire et répétition sont actifs ; aucune notification, aucun son.
4. **Premier « Lecture » :** toucher lecture. Attendu : la piste repart au plus près de la position (à une ou deux secondes), puis la file continue ; la notification apparaît seulement maintenant.
5. **Retrait des récentes, en lecture :** la lecture continue (FR-005) ; arrêter ensuite la lecture par la notification, retirer l'application, la rouvrir : la piste et la position sont celles de l'arrêt.
6. **Mort du processus :** lancer une lecture, forcer l'arrêt de l'application (Réglages d'Android, Informations sur l'appli, Forcer l'arrêt) ou redémarrer le téléphone, rouvrir. Attendu : la file et la piste sont retrouvées, la position retarde de 10 secondes au plus.
7. **Disque absent :** file contenant des pistes du SSD, SSD débranché, application fermée puis rouverte. Attendu : les pistes du SSD sont grisées dans la file ; lecture : elles sont sautées avec le message habituel.
8. **Pistes disparues :** supprimer ou déplacer un fichier de la file en dehors de l'application, rouvrir. Attendu : la piste n'est plus dans la file ; si c'était la piste courante, la suivante est courante, au début.
9. **Désactiver le réglage :** le désactiver, fermer et rouvrir. Attendu : rien n'est restauré. Le réactiver, lancer une file, fermer, rouvrir : la file revient.
10. **Aléatoire :** après un redémarrage avec l'aléatoire actif, le désactiver. Attendu : la file retrouve son ordre d'origine.
11. **Vitesse :** avec une file de plusieurs milliers de pistes, chronométrer l'ouverture jusqu'au mini-lecteur. Attendu : le premier écran n'est pas retardé ; noter le délai avant l'apparition du mini-lecteur.
12. **File vidée :** vider la file (ou retirer toutes les pistes), fermer, rouvrir. Attendu : pas de mini-lecteur.

## 22. Tester l'identité visuelle (MPL-049)

Build release (D14) installée par-dessus la précédente. Thème du lanceur d'Android 13 et plus : une fois « Icônes à thème » activées, une fois désactivées. Consigner le résultat de chaque étape (testé / non testé).

1. **Icône du lanceur :** ouvrir la liste des applications. Attendu : l'emblème TuneShell (demi-carapace, demi-haut-parleur, note au centre) sur fond bleu nuit, lisible dans le masque du lanceur, sans bord coupé.
2. **Icône à thème :** activer les icônes à thème (fond d'écran, Style et thèmes). Attendu : l'icône de TuneShell prend la couleur du thème, formes reconnaissables.
3. **Applications récentes :** attendu : même icône, nette.
4. **Notification de lecture :** lancer une piste, ouvrir le volet de notifications et l'écran verrouillé. Attendu : la silhouette blanche de l'emblème en petite icône, pas un carré blanc ni l'ancienne icône de Flutter.
5. **Démarrage à froid :** forcer l'arrêt (Réglages d'Android, Informations sur l'appli), puis ouvrir. Attendu : fond bleu nuit avec l'emblème, puis la liste, sans flash blanc ; en thème clair comme en thème sombre.
6. **Premier lancement :** effacer les données de l'application, ouvrir. Attendu : l'écran d'accueil montre le même emblème en couleur.
7. **Paysage et texte à 200 % :** l'écran d'accueil reste lisible (essais reportés à MPL-059).

## 23. Tester Android Auto dans la voiture (MPL-060)

Build release (D14) installée, bibliothèque réelle, Android Auto installé sur le Pixel et branché à la voiture. TuneShell ne vient pas du Play Store : dans les réglages d'Android Auto, activer le mode développeur (toucher dix fois la version), puis « Sources inconnues » dans les paramètres développeur, et redémarrer Android Auto. Consigner le résultat de chaque étape (testé / non testé) et, pour les étapes 3 et 8, le temps ressenti.

1. **Présence :** ouvrir les applications multimédia de la voiture. Attendu : TuneShell, avec son icône.
2. **Racine :** ouvrir TuneShell. Attendu : « Albums », « Artistes », « Pistes », et en premier la piste courante si une lecture a eu lieu.
3. **Vitesse :** noter le délai d'affichage de la racine, puis de « Pistes » (plusieurs milliers de pistes), servie par pages (MPL-074). Attendu : la liste s'affiche vite ; en arrivant en bas, soit la suite se charge toute seule, soit une dernière ligne « Suite… » apparaît et ouvre les pistes suivantes. Noter lequel des deux se produit, car cela dit si la voiture pagine. Faire de même pour Albums et Artistes.
4. **Album :** Albums, un album, la troisième piste. Attendu : elle joue, la file est l'album à partir de cette piste ; le lecteur du téléphone n'affiche plus de provenance.
5. **Artiste :** Artistes, un artiste, un album, une piste. Attendu : lecture de l'album.
6. **Pochettes :** noter si elles s'affichent dans les listes et sur l'écran de lecture. Sinon : ADR-020, risque 2.
7. **Commandes :** pause, suivant, précédent, position dans la piste, au volant et à l'écran. Attendu : comme la notification du téléphone.
8. **Téléphone verrouillé, application fermée :** forcer l'arrêt de l'application, verrouiller le téléphone, rebrancher la voiture, choisir une piste. Attendu : la liste s'affiche et la piste joue.
9. **Reprendre :** lecture en cours, couper et rebrancher la voiture, ouvrir TuneShell. Attendu : la piste courante est en premier ; la choisir la reprend sans changer la file.
10. **Disque absent :** SSD débranché, application fermée puis voiture branchée (démarrage à froid : les disques sont lus par la requête de la voiture). Attendu : ses pistes, albums et artistes seuls n'apparaissent pas, et « Reprendre » n'est pas proposé si la piste courante y était. **Non testé** tant que cela n'a pas été vu en voiture.
11. **Bibliothèque vide :** données effacées. Attendu : un seul message demandant d'ouvrir TuneShell sur le téléphone.
12. **Aléatoire et répétition (MPL-063) :** sur l'écran de lecture de la voiture, toucher le bouton aléatoire puis le bouton répétition (trois états : aucune, tout, une piste). Attendu : l'icône suit l'état, le lecteur du téléphone affiche le même état. **Non testé** tant que cela n'a pas été vu en voiture.
13. **Aléatoire sur toute la collection :** dans Pistes, choisir une piste sous une lettre, puis activer l'aléatoire. Attendu : la file contient toute la bibliothèque (et non la lettre) et la lecture suivante en est tirée. **Non testé** tant que cela n'a pas été vu en voiture.
14. **File d'attente :** sur l'écran de lecture de la voiture, ouvrir la file : les pistes précédentes et suivantes apparaissent (une fenêtre de 20 avant et 80 après la piste courante) ; en toucher une la joue. Avec l'aléatoire actif, la liste commence par la piste en cours (MPL-064). **Non testé** tant que cela n'a pas été vu en voiture.
15. **Appel et navigation vocale :** pendant la lecture. Attendu : interruptions comme sur le téléphone (BR-005).

## 24. Tester les favoris et l'historique (MPL-065)

Build release (D14) installée par-dessus la précédente : la base passe de la version 5 à la version 6 sans perdre la bibliothèque ni la session. Consigner le résultat de chaque étape (testé / non testé).

1. **Migration :** ouvrir l'application. Attendu : la liste de pistes est intacte, la reprise de lecture aussi.
2. **Cœur du lecteur :** lancer une piste, ouvrir le lecteur plein écran, toucher le cœur. Attendu : cœur plein, léger retour haptique ; le toucher à nouveau le retire. TalkBack annonce « Ajouter aux favoris » puis « Retirer des favoris ».
3. **Appui long :** garder le doigt sur une ligne de Pistes. Attendu : « Ajouter aux favoris » (ou « Retirer… ») dans le menu, avec une confirmation.
4. **Pastille Favoris :** sous le titre de Pistes, toucher « Favoris ». Attendu : seules les pistes favorites, dans l'ordre de la liste, avec l'index ; toucher une piste la lance et met en file la liste filtrée. Sans favori : message vide.
5. **Écoute comptée :** jouer une piste 35 s sans toucher l'écran, puis une autre piste seulement 5 s. Ouvrir « Récentes ». Attendu : la première en tête, la seconde absente, pas d'index alphabétique.
6. **Recherche et pastille :** ouvrir la recherche avec « Favoris » choisi. Attendu : la recherche ne parcourt que les favoris.
7. **Disque absent :** marquer une piste du SSD, retirer le SSD. Attendu : la piste reste dans « Favoris », grisée, avec le message habituel au toucher.
8. **Réglages :** dans « Lecture », éteindre « Enregistrer l'historique d'écoute », jouer 35 s une nouvelle piste. Attendu : « Récentes » ne change pas. Rallumer le réglage.
9. **Effacer l'historique :** toucher la ligne, annuler, puis recommencer et confirmer. Attendu : « Récentes » vide, favoris intacts.
10. **Redémarrage :** forcer l'arrêt et rouvrir. Attendu : favoris et historique conservés.
11. **Texte à 200 % et paysage :** les pastilles restent lisibles et à 48 dp. **Non testé** tant que cela n'a pas été vu sur le Pixel.

## 25. Tester les liens du lecteur (MPL-076) et la voiture (MPL-078)

Build release (D14). Consigner le résultat de chaque étape (testé / non testé).

1. **Lien d'artiste :** lancer une piste dont l'artiste est connu, ouvrir le lecteur plein écran, toucher le nom de l'artiste. Attendu : le lecteur se réduit, l'onglet Artistes s'ouvre sur le détail de cet artiste, la lecture continue.
2. **Lien d'album :** même chose avec le nom de l'album. Attendu : l'onglet Albums ouvre le détail, la piste en cours est surlignée. Retour ramène à la grille.
3. **Sans lien :** piste sans album, ou « Artiste inconnu ». Attendu : texte simple, sans soulignement.
4. **Détail déjà ouvert :** ouvrir un autre album dans l'onglet, puis passer par le lien du lecteur. Attendu : le détail demandé remplace l'ancien ; Retour mène à la grille.
5. **Invité :** piste dont l'artiste est « A feat. B » avec l'artiste d'album « A ». Attendu : le lien ouvre « A ».
6. **TalkBack :** les liens sont annoncés « Ouvrir l'artiste … » et « Ouvrir l'album … ». **Non testé** tant que cela n'a pas été vu sur le Pixel.
7. **200 % et paysage :** le texte passe à la ligne sans couper les zones tactiles. **Non testé** tant que cela n'a pas été vu sur le Pixel.
8. **Voiture (MPL-078) :** piste en cours, ouvrir la racine. Attendu : « Reprendre », « Album en cours », « Artiste en cours », puis Albums, Artistes, Pistes. « Album en cours » liste les pistes de l'album ; en choisir une met l'album en file. Sans piste en cours ou avec un album inconnu : les deux dossiers sont absents.

## 26. Tester les lettres et la recherche de la voiture (MPL-075)

Build release (D14), téléphone branché à Android Auto (ou émulateur). Consigner le résultat de chaque étape (testé / non testé).

1. **Pistes par lettre :** ouvrir « Pistes ». Attendu : une ligne par lettre (« A », « B »…), pas une liste de plusieurs milliers ; ouvrir une lettre donne ses pistes, ou des lettres plus fines (« BE ») si elle est grosse.
2. **Albums et Artistes :** attendu : toujours des listes entières avec leurs pochettes, défilables, sans dossiers de lettres.
3. **Lire sous une lettre :** choisir une piste. Attendu : elle joue, la file est toute la bibliothèque (BR-013, règle 5).
4. **Recherche :** toucher le bouton de recherche d'Android Auto, taper ou dire un mot (sans accent, casse libre). Attendu : albums, artistes et pistes de toute la bibliothèque, quel que soit le dossier ouvert avant, groupés sous les titres « Albums », « Artistes », « Pistes ». Noter si Android Auto affiche les titres de groupe dans la recherche (sinon l'ordre seul).
5. **Jouer un résultat :** choisir une piste trouvée. Attendu : elle joue ; suivant passe à la piste trouvée suivante. Un album ou artiste trouvé s'ouvre comme dans les listes.
6. **Aucun résultat :** attendu : une liste vide.
7. **Délai :** noter le temps d'affichage de « Pistes » et d'une recherche à 7 500 pistes.

## 27. Tester l'accueil (MPL-079)

Build release (D14), bibliothèque d'au moins quelques centaines de pistes dont un disque amovible. Consigner le résultat de chaque étape (testé / non testé).

1. **Démarrage :** lancer l'application. Attendu : l'onglet Accueil d'abord, cinq destinations, « Pistes oubliées » (trois lignes) et « Albums oubliés » (deux cartes) ; le mini-lecteur porte la dernière piste, en pause. Noter le délai d'affichage à 7 500 pistes.
2. **Stabilité :** changer d'onglet, tourner l'écran, ouvrir et fermer le lecteur. Attendu : la sélection ne change pas.
3. **Autres suggestions :** toucher le bouton. Attendu : d'autres pistes et albums, différents des précédents.
4. **Lire une piste :** toucher la deuxième ligne. Attendu : elle joue ; dans la file, la bibliothèque entière par artiste, album, numéro de piste ; le lecteur affiche l'origine « Accueil ».
5. **Ouvrir un album :** toucher une carte. Attendu : onglet Albums, détail de l'album ; Retour ramène à la grille.
6. **Disque retiré :** éjecter le disque amovible. Attendu : ses éléments disparaissent de l'accueil sans remplaçant, et reviennent avec le disque.
7. **Retour système :** depuis Réglages, Albums, Artistes puis Pistes, Retour ramène sur Accueil ; depuis Pistes avec la recherche ouverte, Retour ferme d'abord la recherche ; depuis Accueil, Retour quitte l'application.
8. **Redémarrage :** fermer et relancer. Attendu : un nouveau tirage.
9. **Paysage et texte à 200 % :** pistes à gauche, albums à droite ; aucune zone coupée.

## 28. Tester les albums rattachés (MPL-082)

Build release (D14), stockage interne avec des bandes originales rangées un dossier par album. Consigner le résultat de chaque étape (testé / non testé).

1. **Un seul exemplaire :** dans l'onglet Albums, chercher chacune des bandes originales citées dans la demande du ticket (liste hors dépôt, D27). Attendu : un seul album chacune, avec toutes ses pistes, sous-titre « Artistes divers » ; deux volumes d'une même série (titres différents) restent deux albums.
2. **Détail :** ouvrir un de ces albums. Attendu : l'interprète de chaque piste sous son titre, l'ordre par numéro de piste.
3. **Artistes :** l'entrée « Artistes divers » est la deuxième de la liste (après « Artiste inconnu »), avec tous ces albums.
4. **Lecteur :** lire une piste d'une bande originale, ouvrir le lecteur. Attendu : le lien d'album ouvre l'album entier ; le nom de l'artiste n'est pas un lien.
5. **Non-régression :** un album normal (artiste d'album renseigné) et deux albums de même titre dans deux dossiers restent séparés ; les favoris et l'historique sont intacts.
6. **Accueil :** une bande originale tirée est une seule carte, sous-titre « Artistes divers ».
7. **Voiture :** Albums et Artistes montrent la bande originale une fois ; « Album en cours » existe, « Artiste en cours » est absent. Les dossiers mémorisés par la voiture avant la mise à jour reviennent à la racine (attendu, ADR-026).
8. **Délai :** à 7 500 pistes, noter le délai d'affichage des onglets (cible : moins de deux secondes de calcul).
9. **Recherche d'albums :** dans l'onglet Albums, ouvrir la recherche et taper le nom d'un interprète ou le titre d'une chanson d'une bande originale. Attendu : l'album apparaît ; taper « divers » ne ramène rien.

## 29. Publier une version et l'installer sur les téléphones (MPL-085)

La CI compile, signe et publie l'APK dans les Releases GitHub à chaque tag `vMAJEUR.MINEUR.CORRECTIF` posé sur un commit de `main` (ADR-028). Mineur et correctif restent sous 100 ; `v0.2.0` donne `versionName` 0.2.0 et `versionCode` 200.

### Une seule fois : la clé de production

À faire sur ta machine, jamais dans le dépôt ni dans une conversation.

1. Créer la clé (Java 17 ou plus) ; choisir un mot de passe long et le garder dans un gestionnaire de mots de passe :

   ```bash
   keytool -genkeypair -v -storetype PKCS12 -keystore tuneshell-release.p12 \
     -alias tuneshell -keyalg RSA -keysize 4096 -validity 10950 \
     -dname "CN=TuneShell"
   ```

   Avec PKCS12, le mot de passe de la clé est celui du fichier.
2. **Sauvegarder** `tuneshell-release.p12` et son mot de passe hors ligne (deux supports). Sans eux, aucune mise à jour n'est plus possible : il faudrait désinstaller l'application partout.
3. Relever l'empreinte du certificat : taper le mot de passe demandé, puis lire la ligne `SHA256:` sous « Certificate fingerprints » (pas de `| grep` : il masque la demande de mot de passe) :

   ```bash
   keytool -list -v -keystore tuneshell-release.p12 -alias tuneshell
   ```

4. Sur GitHub : Settings → Environments → New environment `release`. Deployment branches and tags : « Selected branches and tags », règle de tag `v*`. Puis ajouter les secrets de l'environnement :
   - `RELEASE_KEYSTORE_BASE64` : sortie de `base64 -w0 tuneshell-release.p12` (macOS : `base64 -i tuneshell-release.p12`) ;
   - `RELEASE_KEYSTORE_PASSWORD` et `RELEASE_KEY_PASSWORD` : le mot de passe ;
   - `RELEASE_KEY_ALIAS` : `tuneshell`.

   Et la variable de l'environnement `RELEASE_CERT_SHA256` : l'empreinte de l'étape 3 (avec ou sans les deux-points). Le workflow refuse de publier sans elle, ou si l'APK est signé par un autre certificat.
5. Protéger les tags : Settings → Rules → Rulesets → New tag ruleset, cible `v*`, règles « Restrict creations », « Restrict updates » et « Restrict deletions », toi seul dans la liste de contournement.

### À chaque version

1. Attendre que la PR de la version soit fusionnée dans `main` et que sa CI soit verte (Claude ne propose le tag qu'à ce moment-là), puis taguer `origin/main` et non le `main` local, qui peut être en retard :

   ```bash
   git fetch origin
   git log --oneline -1 origin/main
   git tag -a v0.2.0 -m "TuneShell 0.2.0" origin/main
   git push origin v0.2.0
   ```

   La deuxième commande doit afficher le commit de la fusion attendu. Un tag posé sur un commit sans `release.yml` ne déclenche rien.

2. Suivre le workflow `release` (onglet Actions) : tag, contrôles, puis compilation, vérification et publication. Un tag mal formé ou hors de `main`, ou un contrôle rouge : rien n'est publié ; supprimer le tag (`git push origin :refs/tags/v0.2.0`), corriger, recommencer.
3. La Release `v0.2.0` contient `tuneshell-v0.2.0.apk` et `tuneshell-v0.2.0.apk.sha256`.

### Installer et mettre à jour un téléphone

1. **Première fois seulement** : désinstaller l'ancienne TuneShell (signée avec une clé debug). Réglages, favoris, historique, file et dossiers choisis sont perdus une fois ; la bibliothèque se réindexe.
2. Installer [Obtainium](https://f-droid.org/packages/dev.imranr.obtainium.fdroid/), « Ajouter une application », coller `https://github.com/e7oi/tuneshell`, valider. Obtainium télécharge l'APK de la dernière Release ; Android demande d'autoriser l'installation depuis Obtainium.
3. Ensuite, Obtainium signale chaque nouvelle Release et l'installe d'un toucher, par-dessus, sans perte de données.

Sans Obtainium : ouvrir la page Releases du dépôt dans le navigateur du téléphone et installer l'APK à la main.

### Test (D14)

Consigner le résultat de chaque étape (testé / non testé).

1. **Première installation :** désinstaller, installer la Release par Obtainium. Attendu : nom « TuneShell » ; À propos montre « 0.2.0 · commit du tag · date », sans « modifié ».
2. **Lecture :** donner l'accès, indexer, lire une piste, notification et touches média.
3. **Coexistence :** installer une build de développement (§7). Attendu : « TuneShell dev » à côté de « TuneShell », chacune avec ses données ; les pochettes s'affichent dans les deux (notification et voiture), ainsi que les icônes des onglets Albums, Artistes et Pistes de la voiture dans la build de développement (adresse `android.resource://` avec l'identifiant `.dev`, non vérifiée).
4. **Mise à jour :** ajouter un favori, publier la version suivante, la mettre à jour par Obtainium. Attendu : installation par-dessus, favori conservé, nouvelle version dans À propos.
5. **Voiture :** Android Auto montre TuneShell installée hors Play Store (D6). Si elle n'apparaît pas, activer « Sources inconnues » dans les paramètres pour développeurs d'Android Auto (§23), puis redémarrer Android Auto. Constaté le 2026-12-21 avec la v0.2.0 installée par Obtainium : le réglage était nécessaire, l'appli est ensuite visible et fonctionne.

