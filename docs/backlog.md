# Backlog — TuneShell
Préfixe : MPL · Prochaine clé : MPL-086 · Dernière MAJ : 2026-12-20

> Importé le 2026-10-14 depuis `docs/sprints/sprint-2/SPRINT-2-START.md` v5 (§3 snapshot du backlog, §4 registre des décisions), copie fidèle du tableau, des détails de MPL-029 et du registre : aucun libellé reformulé, seuls les icônes de type et de priorité sont remplacées par du texte. Le snapshot de sprint reste figé ; ce fichier est désormais la référence vivante, écrite par Claude Code, relue et validée par le propriétaire. Format : `backlog-methodology.md` §13 (dépôt AI-tools). MPL-032 est absent du snapshot : sa clé reste réservée.
> Statuts : À faire → En cours → À tester → Terminé (+ Bloqué). Un ticket n'est « Terminé » que sur l'ordre « validé » du propriétaire, après un test réel en build release sur le Pixel (D14), et après le merge de sa PR.

## Actifs
Ordre de travail proposé (réorganisation du 2026-11-01) : épiques, puis les tickets dans l'ordre de priorité ; les idées et les éléments parqués sont dans leurs sections.

| Clé | Type | Prio | Titre | Statut | Parent | Bloqué par |
|---|---|---|---|---|---|---|
| MPL-001 | Épique | P0 | Épique « Lecture locale » | En cours | — | — |
| MPL-072 | Épique | P1 | Épique « Disques amovibles » : éjection native (MPL-035), réassociation et retrait (MPL-038), design lot 3 (MPL-046), désactivation d'un disque (MPL-056) ; regroupement du 2026-11-01 | À faire | — | — |
| MPL-064 | Bug | P1 | Android Auto : avec l'aléatoire, la liste de la file commence par la piste en cours ; listes (Albums, Artistes, Pistes) affichées entières, sans dossiers par lettres (demandes du propriétaire après usage en voiture, 2026-11-01) | À tester | — | — |
| MPL-074 | Bug | P1 | Android Auto : la liste Pistes (plusieurs milliers de lignes) ne s'affiche pas ou trop lentement ; listes servies par pages, sans dossiers par lettres (demande du propriétaire, 2026-11-02) | À tester | — | — |
| MPL-075 | Récit | P1 | Android Auto : liste Pistes de nouveau en dossiers par lettre (Albums et Artistes restent entiers, pochettes visibles), avec une recherche globale dans toute la bibliothèque (demande du propriétaire, 2026-11-12, après l'essai de MPL-074) ; fiches BR-015 et ADR-023 Active (validées le 2026-11-12) | À tester | MPL-001 | MPL-074 |
| MPL-078 | Récit | P2 | Android Auto : dossiers « Album en cours » et « Artiste en cours » à la racine de l'arbre média, après « Reprendre » (ex-partie B de MPL-076, sortie à la demande du propriétaire le 2026-11-12) ; code livré avec la PR de MPL-076, à tester en voiture | À tester | MPL-001 | — |
| MPL-082 | Bug | P1 | Albums scindés : un même album apparaît plusieurs fois, avec une ou quelques chansons chacun (bandes originales, un interprète par chanson) ; clé d'album normalisée, rattachement des albums sans artiste d'album et artiste « Artistes divers » (demande du propriétaire, 2026-11-14) ; à cadrer, fiches en Brouillon | À tester | MPL-001 | — |
| MPL-035 | Tâche technique | P1 | Retrait du stockage amovible pendant la lecture : écouteur natif d'éjection puis `stop()` et fermeture du descripteur dans `PlayerController` (indépendant du moteur) ; vérifier la marge sous charge et avec d'autres descripteurs ouverts ; retirer le récepteur `ACTION_MEDIA_*` ; pas de reprise au rebranchement (décidé le 2026-10-15) ; descripteur proxy gardé comme alternative non testée. Voir `docs/sprints/sprint-2/RESULTS-PROTOTYPE-ANDROID.md` §4.3 🔗 MPL-017, D25. Depuis le 2026-10-15 : MPL-017 livre le port `VolumeEvents` et la réaction du contrôleur (BR-002) ; ce ticket livre l'adaptateur natif et le test sur le Pixel. À couvrir aussi (2026-10-15) : mesurer sur le Pixel le temps entre l'annonce d'éjection et la fermeture du fichier par mpv ; décider si l'éjection doit passer avant la commande en cours (elle attend aujourd'hui dans la file de `PlayerController`) ; garder le descripteur proxy comme plan B si la marge d'environ 1 s ne suffit pas | À faire | MPL-072 | — |
| MPL-050 | Bug | P1 | Deux cartes de TuneShell dans les applications récentes : toucher la notification de lecture (action `NOTIFICATION_CLICK` d'`audio_service`, drapeau « nouvelle tâche ») crée une seconde tâche, car `MainActivity` a `taskAffinity=""` (réglage par défaut de Flutter) et Android ne retrouve pas la tâche ouverte ; plus de deux cartes possibles. Pistes : retirer `taskAffinity=""` ou passer en `launchMode="singleTask"` ; à retester avec `HOWTO.md` §12 (étapes 9 et 12). **Ordre voulu par le propriétaire le 2026-10-23 : juste après le design complet (MPL-044 à MPL-049).** Origine : MPL-036. À cadrer le moment venu | À faire | MPL-001 | — |
| MPL-056 | Récit | P1 | Désactiver un disque amovible et ses sous-dossiers, comme les dossiers du téléphone (choix des dossiers, FR-003, FR-015) : décocher un disque ou un sous-dossier sans le retirer ; un disque désactivé et absent n'affiche plus l'alerte « disque absent » (bandeau, badge « N absent » de la pastille Disques, messages) ; au branchement d'un disque désactivé, proposer de le réactiver ; **décidé le 2026-10-24 :** les pistes, albums et artistes d'un emplacement restent affichés tant qu'il est sélectionné et sont masqués dès qu'il ne l'est plus, que le disque soit présent ou absent (un emplacement sélectionné mais absent reste grisé, BR-008) ; reste à trancher : l'effet sur la file en cours et sur les compteurs, et si une désélection retire les pistes de la base ou les masque seulement. **Constaté le 2026-10-27 :** on ne peut pas retirer un dossier d'un disque amovible tant que celui-ci n'est pas connecté (aujourd'hui le retrait relance un parcours des dossiers restants et échoue sans disque, FR-006.2) ; décocher doit marcher disque absent. Recoupe MPL-046 (écran Disques) et MPL-038 (retrait d'un disque). Demande du propriétaire du 2026-10-24. À cadrer | À faire | MPL-072 | — |
| MPL-038 | Récit | P1 | Réassociation d'un nouveau disque dont les chemins relatifs correspondent à ceux d'un disque absent (D23) et retrait d'un disque externe de la bibliothèque (demande du propriétaire du 2026-10-15 ; sort des playlists, favoris et statistiques du disque à trancher au cadrage). Repris de MPL-018 le 2026-10-15 | À faire | MPL-072 | — |
| MPL-046 | Récit | P1 | Design lot 3 — Disques amovibles : écran 4 refait (4a–4e), repère de source modifiable, détection du branchement en direct, parcours dans un service au premier plan avec notification et « Arrêter » ; recoupe MPL-035 et MPL-038. À cadrer après MPL-016 | À faire | MPL-072 | MPL-045 |
| MPL-020 | Épique | P0 | Épique « Qualité, CI et documentation » | En cours | — | — |
| MPL-026 | Tâche technique | P1 | CI code Flutter : format, analyse, tests, vulnérabilités, licences, **liste blanche des permissions** du manifest, vérification de l'empreinte de libmpv 🔗 | À faire | MPL-020 | — |
| MPL-027 | Tâche technique | P1 | Tests fonctionnels `integration_test` + procédure appareil réel 🔗 | À faire | MPL-020 | — |
| MPL-028 | Tâche technique | P1 | Fraîcheur des docs (en-têtes, modèle de PR, étape `/endSprint`) | À faire | MPL-020 | — |
| MPL-052 | Récit | P2 | Design lot 5 — Paysage et écrans larges (écran 6e) : panneau lecteur permanent de 280 dp à droite (pochette, contrôles, file d'attente) à partir de 840 dp, liste au centre, sans mini-lecteur ; panneau repliable de 600 à 839 dp ; réutilise les éléments du lecteur plein écran (FR-017). Découpé de MPL-048 le 2026-10-23. À cadrer | À faire | MPL-001 | — |
| MPL-054 | Récit | P2 | Ignorer les fichiers courts (moins de 30 s : sonneries, notes vocales) : réglage de l'indexation ; à cadrer (durée connue tout de suite pour MediaStore, seulement après la lecture des étiquettes sur un disque ; pistes déjà indexées ; effet sur les listes et les compteurs ; seuil réglable ou fixe). Idée du design (écran 8e), découpée de MPL-048 le 2026-10-23 | À faire | MPL-001 | — |
| MPL-059 | Tâche technique | P2 | Design lot 6b — Finitions : liste de contrôle d'accessibilité (TalkBack, texte à 200 %), profilage. Reçoit les essais TalkBack et texte à 200 % de tous les lots de design (décision du 2026-10-24, auparavant dans MPL-049). À cadrer le moment venu | À faire | MPL-001 | MPL-052 |
| MPL-010 | Bug | P2 | Avertissements de décodage `media_kit` sans effet audible constaté : FLAC avec étiquettes ID3 ; MP3 avec données non-MPEG après la dernière trame (MP3 A, MP3 B ; voir `docs/sprints/sprint-2/RESULTS-PROTOTYPE-ANDROID.md` §4.5) — (origine des octets et fréquence dans la bibliothèque non établies ; pas de changement de code) | À faire | — | — |
| MPL-015 | Tâche technique | P2 | Revoir dialogue et bandeau de permission ⚠️ un seul appareil testé | À faire | — | — |
| MPL-031 | Tâche technique | P2 | Test négatif de la CI dans un dépôt privé jetable | À faire | MPL-020 | — |
| MPL-034 | Tâche technique | P2 | Auto-test : davantage de MP3 dans l'échantillon (92 % de la bibliothèque), un MP3 illisible gardé comme témoin, pistes en erreur signalées (« flaggées ») dans l'interface — (possible depuis MPL-003) | À faire | MPL-020 | — |
| MPL-073 | Tâche technique | P2 | Mises à jour des dépendances : Dependabot hebdomadaire, test rapide sur appareil des versions majeures de `media_kit`, `audio_service`, Gradle et AGP, revue de `docs/dependency-exceptions.md` (D30) ; à cadrer | À faire | MPL-020 | — |
| MPL-004 | Épique | P1 | Épique « Expérience de type streaming » (gelée tant que D20 et D26 sont ouvertes) | À faire | — | — |
| MPL-019 | Récit | P2 | Normalisation du volume (ReplayGain, préampli) | À faire | MPL-004 | — |
| MPL-029 | Récit | P2 | Enrichissement en ligne opt-in (pochettes, paroles, métadonnées manquantes) 🔗 ⚠️ | Bloqué | MPL-004 | D20, MPL-018 |
| MPL-033 | Récit | P2 | Lecture de web-radio (France Info, Radio-Canada, France Inter, Radio Nova, CBC...), Phase 2 🔗 | Bloqué | MPL-004 | D26 |
| MPL-070 | Récit | P2 | Mises à jour dans l'application : téléchargement en arrière-plan et installation d'un toucher ; exige la variante de build en ligne (D15, D26) et une source de distribution (D5) ; à cadrer | Bloqué | MPL-004 | D26, D5 |

## Idées à cadrer
Idées sans fiche ni `/cadrer` : à cadrer le moment venu, sans ordre.

| Clé | Type | Prio | Titre | Statut | Parent | Bloqué par |
|---|---|---|---|---|---|---|
| MPL-040 | Récit | P2 | Doublons de la bibliothèque : repérer les pistes présentes plusieurs fois (même morceau sur le téléphone et sur le SSD, copies d'un même fichier) pour les filtrer ou les nettoyer ; à cadrer (critère de doublon, effet sur playlists et statistiques). Demandé par le propriétaire le 2026-10-23 après le test de MPL-037 (7 562 pistes, nombreux doublons) | À faire | MPL-001 | MPL-037 |
| MPL-058 | Récit | P2 | Gestion « améliorée » de la file enregistrée et de la liste de lecture, si le besoin se confirme à l'usage (idée du propriétaire du 2026-10-28, à propos de MPL-053) ; à cadrer le moment venu | À faire | MPL-001 | — |
| MPL-077 | Bogue | P2 | « Précédent » suit la file affichée (voisin dans la file, aléatoire compris) au lieu de rejouer le titre réellement écouté avant (retour du propriétaire, 2026-11-10) ; à cadrer : touche FR-001, lien possible avec l'historique de MPL-065 | À faire | MPL-001 | — |
| MPL-066 | Récit | P2 | Suggestions : « Mix du soir », « Pour vous maintenant », à partir de l'historique, sans réseau ; « Redécouvrir » est passé dans MPL-079 (2026-11-13) ; à cadrer | À faire | MPL-001 | MPL-065 |
| MPL-080 | Récit | P2 | Playlists : manuelles (créées par l'utilisateur) et automatiques (par mood, période, activité…), accessibles depuis l'accueil de MPL-079 ; idée du propriétaire du 2026-11-13, à cadrer le moment venu (modèle de données, identité des pistes BR-004, voiture, lien avec MPL-066) | À faire | MPL-001 | MPL-079 |
| MPL-067 | Récit | P2 | Éditeur de tags : modifier titre, artiste, album des fichiers ; à cadrer (écriture SAF sur le SSD, aucune perte de données) | À faire | MPL-001 | — |
| MPL-068 | Récit | P2 | Liste noire : exclure des morceaux de la bibliothèque et de la lecture ; à cadrer | À faire | MPL-001 | — |
| MPL-069 | Récit | P2 | Paroles synchronisées mot à mot, voix d'accompagnement sous la ligne qu'elles suivent ; à cadrer : tags intégrés seulement, ou en ligne (D15, D20, D26) | À faire | MPL-004 | D20 |
| MPL-071 | Récit | P2 | Thème « Flou » : la pochette en fond, floutée et en mouvement lent, sous le lecteur ; à cadrer avec le design (couleurs, performances, accessibilité du contraste) | À faire | MPL-001 | — |

## Parqué, hors périmètre
Pas engagé : D10 (Android d'abord).

| Clé | Type | Prio | Titre | Statut | Parent | Bloqué par |
|---|---|---|---|---|---|---|
| MPL-014 | Tâche technique | P2 | Prototype audio Windows et macOS (en pause) | À faire | — | — |
| MPL-030 | Récit | P2 | Support Linux (desktop) — nice to have, non engagé 🔗 | Bloqué | — | D2 |

## Détails
### MPL-061
**Description.** Depuis Albums, Artistes ou Réglages, le geste Retour du système ramenait à l'écran de bienvenue (bouton « Commencer ») au lieu de la liste des pistes (FR-009, exigence 7). Cause : l'onglet Pistes reste construit sous les autres et son `PopScope` est prévenu de chaque Retour par la route ; il appelait `backToWelcome()` sans vérifier qu'il en était la raison ni que l'onglet était visible. Correctif : `backToWelcome()` seulement pour l'explication de l'accès ; l'onglet Pistes n'agit sur le Retour (explication, recherche ouverte) que lorsqu'il est visible, ce que `HomeShell` lui dit en coupant les `TickerMode` des onglets cachés (ce qui arrête aussi leurs animations). La recherche reste surveillée même cachée, sinon elle serait oubliée.

**Exclusions.** Aucun changement de comportement du Retour dans l'onglet Pistes lui-même ni dans les navigateurs des autres onglets.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Retour depuis un autre onglet

  Scénario: Retour depuis Albums, Artistes ou Réglages
    Soit la bibliothèque affichée et l'onglet Réglages ouvert
    Quand j'utilise le geste Retour du système
    Alors la liste des pistes s'affiche, sans écran de bienvenue

  Scénario: Une recherche ouverte dans Pistes n'est pas fermée depuis un autre onglet
    Soit une recherche ouverte dans Pistes puis l'onglet Albums
    Quand j'utilise le geste Retour
    Alors l'onglet Pistes s'affiche et la recherche y est toujours ouverte
```

**Fiches liées.** FR-009 (exigence 7, inchangée), FR-014, FR-027.

#### Livraison — 2026-10-28
Statut : ⚠️ partiel
Résumé : l'onglet Pistes ne réagit plus au Retour des autres onglets ; un test de widget reproduisait le défaut (écran de bienvenue affiché) et passe maintenant ; les onglets cachés ont leurs animations coupées.
Fiches touchées : aucune (FR-009 inchangée).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 944 tests passés (`test/features/library/library_page_test.dart` : FR-009.7, FR-027 ; `test/features/shell/home_shell_test.dart` : `TickerMode` des onglets).
Test appareil (Pixel, release) : non testé (lecture en cours sur le téléphone du propriétaire, pas de réinstallation sans son accord).
Revue QA : non requise (correctif court d'une condition de Retour) — Non vérifié : tout le comportement sur appareil.
Description de PR : fix(ui): keep Back in other tabs from reopening the welcome screen (MPL-061). What: the Tracks tab only acts on Back while it is visible (HomeShell turns the tickers of hidden tabs off), and goes back to the welcome screen only to leave the access explanation. Why: the route notifies every PopScope of the window, so Back from Albums, Artists or Settings also triggered the welcome screen. How tested: a widget test that fails before the fix, 944 tests green; device not tested. Known gaps: none known beyond the missing device test.
Décisions prises en route : branche empilée sur MPL-049 (le backlog des deux tickets modifie les mêmes lignes) ; PR avec la branche de MPL-049 pour base.
À valider (PO) : aucun.

### MPL-060
**Description.** Android Auto : TuneShell apparaît dans la voiture, se parcourt (Reprendre, Albums, Artistes, Pistes) et se commande au volant, y compris téléphone verrouillé et application jamais ouverte depuis le démarrage. L'interface est celle d'Android Auto ; TuneShell fournit l'arbre média (BR-013) et la lecture (le même `PlayerController`). Cadrage du 2026-10-28, sur demande du propriétaire.

**Inclus.**
- Déclaration d'application multimédia d'Android Auto (manifeste, `automotive_app_desc.xml`), sans permission (FR-029).
- Arbre média : logique pure testée d'abord dans `domain/`, identifiants stables, découpage alphabétique des longues listes, pistes absentes masquées (BR-013).
- Le gestionnaire répond à la navigation et à `playFromMediaId` (ADR-020) ; « Reprendre » rejoue la session enregistrée (BR-012).
- Pochettes dans la voiture si Android Auto sait les lire (ADR-020, risque 2).
- Textes en français et en anglais dans les ARB ; protocole dans `HOWTO.md` (connexion à la voiture, sources inconnues).

**Exclusions.** Recherche et commandes vocales ; Android Automotive OS ; CarPlay ; publication Play Store (D6) ; écrans personnalisés ; actions aléatoire et répétition dans la voiture ; émulateur DHU (test en voiture seulement, décision du propriétaire).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Écouter dans la voiture avec Android Auto

  Scénario: TuneShell apparaît dans la voiture
    Soit le Pixel connecté à la voiture avec Android Auto et les sources inconnues autorisées
    Quand j'ouvre les applications multimédia de la voiture
    Alors TuneShell est proposée avec son icône

  Scénario: Parcourir et lire un album
    Soit une bibliothèque indexée
    Quand je choisis Albums puis un album puis sa troisième piste
    Alors la troisième piste joue et la file est l'album, de cette piste à la dernière

  Scénario: Reprendre la dernière lecture
    Soit une session enregistrée
    Quand j'ouvre TuneShell dans la voiture et je choisis Reprendre
    Alors la piste courante reprend à la position enregistrée

  Scénario: Application jamais ouverte
    Soit le téléphone redémarré, TuneShell non ouverte et l'écran verrouillé
    Quand je connecte la voiture et choisis une piste
    Alors la liste s'affiche et la piste joue

  Scénario: Liste longue
    Soit une bibliothèque de plusieurs milliers de pistes
    Quand j'ouvre Pistes
    Alors j'atteins n'importe quelle piste par groupes alphabétiques, sans liste tronquée

  Scénario: Disque absent
    Soit un disque amovible débranché
    Quand je parcours la bibliothèque dans la voiture
    Alors ses pistes ne sont pas proposées

  Scénario: Commandes du volant
    Soit une piste qui joue
    Quand j'utilise suivant, précédent et pause au volant
    Alors la lecture suit, comme avec la notification du téléphone

  Scénario: Bibliothèque vide
    Soit aucune piste indexée
    Quand j'ouvre TuneShell dans la voiture
    Alors un message demande d'ouvrir TuneShell sur le téléphone
```

**Fiches liées.** UC-012, FR-029, BR-013 (Active), ADR-020 (Active) ; lisent FR-005, BR-001, BR-002, BR-004, BR-009, BR-010, BR-012.

**Risques.** Démarrage sans interface assez rapide pour Android Auto, pochettes en `content://`, limite de taille des listes (ADR-020) : à mesurer avant de coder le reste. Le test réel exige la voiture (D14).

#### Livraison — 2026-10-28
Statut : ✅ fait (voiture testée le 2026-10-28 ; une limite connue : pas de pochettes dans les listes)
Résumé : TuneShell déclare Android Auto et répond à la navigation (`getChildren`, `getMediaItem`) et à `playFromMediaId` à partir d'un arbre média pur (`LibraryMediaTree`, BR-013) : Reprendre, Albums, Artistes, Pistes, listes longues découpées par lettres, pistes d'un disque absent masquées. Démarrage sans interface couvert par `TuneShellApplication`.
Fiches touchées : FR-029 (as-built), BR-013 (règles 1, 2 et 4 reformulées pour coller à ce qui est construit), ADR-020 (résultats) ; HOWTO §23.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 979 tests verts ; `.github/scripts/check-repo.sh` → vert.
Test appareil (Pixel, release) : testé en voiture le 2026-10-28 (HOWTO §23). Étapes 1 à 5, 8 et 9 : OK. Étape 6 : pochettes OK sur l'écran de lecture et le tableau de bord, absentes des listes (ADR-020, risque 2 : `file://` lu pour la lecture, pas pour les listes). Étape 7 : OK, la voiture n'a pas de touches lecture/pause/arrêt au volant. Étape 12 : le guidage Google Maps baisse le volume de la musique ; un appel entrant ou sortant arrête la musique, qui reprend après raccrochage (comportement attendu, BR-005). Étapes 10 (pas de SSD) et 11 : non testées, non bloquantes. Corrections faites en voiture le même jour : pochettes et icônes par type dans les listes, image de repli dans les lecteurs, icônes des onglets (vues et validées par le propriétaire). Plein écran : disposition d'Android Auto, hors du contrôle de l'application. Aléatoire et répétition : ajoutés ensuite comme actions du lecteur (MPL-063), non testés en voiture. File d'attente (pistes précédentes et suivantes) publiée à la session pour l'écran de lecture de la voiture : ajoutée en fin de test, non testée. Une piste choisie dans la liste Pistes met toute la bibliothèque en file (BR-013, règle 5), pour que l'aléatoire de la voiture mélange toute la collection : demandé par le propriétaire, non testé.
Revue QA : ✅ après un tour de corrections (clés de tri cohérentes avec `trim`, disques amovibles lus au démarrage à froid, chaînes de dossiers à voie unique compressées, caches de clés et mémo de l'arbre, « Reprendre » omis si le disque est absent, identifiants mal formés sans exception) — Non vérifié : tout ce qui dépend d'Android Auto lui-même.
Description de PR : `feat(android): browse and play from Android Auto (MPL-060)` ; voir le résumé ci-dessus ; limites : voiture non testée.
Décisions prises en route : le titre d'un dossier de lettres est le préfixe commun en majuscules ; l'arbre est mémoïsé jusqu'à un changement de bibliothèque, de disques, de piste courante ou de langue.
À valider (PO) : BR-013 règle 4 reformulée (dossiers par préfixe commun plutôt que A à Z et « # ») ; règle 2 (« Reprendre » en premier) et règle 6 (disque absent masqué) : « Reprendre » disparaît aussi si la piste courante est sur un disque absent.

### MPL-074
**Description.** Le test en voiture du 2026-11-02 montre que la liste Pistes entière (plusieurs milliers de lignes) ne s'affiche pas ou beaucoup trop lentement. Les listes (Pistes, Albums, Artistes) sont servies par pages : la voiture en demande une de plus en bas de liste si elle sait paginer ; sinon les 400 premières lignes puis une ligne « Suite… ». Pas de dossiers par lettres.

**Exclusions.** Recherche dans la voiture ; changement de la file mise en place par un choix de piste (BR-013, règle 5).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Longues listes dans la voiture

  Scénario: La liste Pistes s'affiche vite
    Soit une bibliothèque de plusieurs milliers de pistes
    Quand j'ouvre Pistes dans la voiture
    Alors la liste s'affiche sans attente notable

  Scénario: Charger la suite
    Soit la liste Pistes ouverte
    Quand j'arrive en bas de la liste
    Alors la suite se charge, ou une ligne « Suite… » ouvre les pistes suivantes

  Scénario: Lire une piste de la suite
    Soit une piste affichée dans la suite
    Quand je la choisis
    Alors elle joue, avec toute la bibliothèque en file
```

**Fiches liées.** BR-013 (règle 4 remplacée, À valider), FR-029, ADR-020 (risque 3).

#### Livraison — 2026-11-02
Statut : ⚠️ partiel (voiture non testée)
Résumé : `getChildren` du gestionnaire honore `EXTRA_PAGE` et `EXTRA_PAGE_SIZE` ; sans ces extras, 400 lignes au plus par réponse et une ligne « Suite… » (`more|<décalage>|<liste>`). Les listes courtes restent entières. Texte `carMore` en français et en anglais.
Fiches touchées : BR-013 (règle 4 réécrite), HOWTO §23 (étape 3).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 995 tests verts ; `.github/scripts/check-repo.sh` → vert.
Test appareil (Pixel, release) : non testé en voiture. On ignore si Android Auto envoie les extras de pagination ; l'étape 3 du HOWTO §23 le dit.
Revue QA : non requise (réponse de navigation, sans lecture, stockage ni permission) — Non vérifié : comportement d'Android Auto.
Description de PR : `fix(android): page the long lists of the car browser (MPL-074)`.
Décisions prises en route : seuil de 400 lignes sans pagination ; la lecture d'une piste de la suite met toujours en file toute la bibliothèque.
À valider (PO) : BR-013 règle 4 remplacée (pages au lieu de listes entières) ; la ligne « Suite… » est le repli si la voiture ne pagine pas.

### MPL-075
**Description.** Après l'essai en voiture de MPL-074, la liste des titres reste trop longue à faire défiler, sans accès rapide, et « A–Z » ne couvre que la page chargée. Le propriétaire demande de rendre le regroupement par lettre et d'ajouter une recherche globale. Cadrage du 2026-11-12.

**Inclus.**
- Dossiers par lettre pour la liste Pistes seulement, au-delà de 100 entrées par niveau ; Albums et Artistes restent des listes entières paginées (choix du propriétaire) ; la pagination de MPL-074 reste le filet (BR-015, règles 1 à 3).
- Recherche déclarée à Android Auto, toujours globale (Android Auto ne donne pas le dossier ouvert), résultats en sections albums, artistes, pistes, règles de BR-011, file des pistes trouvées provisoire (BR-015, règles 4 à 6 ; ADR-023).

**Exclusions.** Commande vocale « joue X » (`playFromSearch`, gardée pour plus tard), classement par pertinence, changement de la file mise en place sous une lettre (BR-013, règle 5).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Listes par lettre et recherche dans la voiture

  Scénario: Une longue liste s'ouvre par lettres
    Soit une bibliothèque de plusieurs milliers de pistes
    Quand j'ouvre « Pistes » dans la voiture
    Alors je vois un dossier par lettre existante, du premier niveau
    Et chaque dossier s'ouvre sur ses pistes ou sur des lettres plus fines

  Scénario: Une courte liste reste à plat
    Soit une bibliothèque de plusieurs centaines d'albums
    Quand j'ouvre « Albums » dans la voiture
    Alors les albums sont listés sans dossier de lettres, avec leurs pochettes

  Scénario: Chercher dans toute la bibliothèque
    Soit un dossier de lettre ouvert dans la voiture
    Quand je cherche « ecris moi » dans la recherche d'Android Auto
    Alors les albums, artistes et pistes de toute la bibliothèque qui contiennent ces mots s'affichent, groupés par type (Albums, Artistes, Pistes)

  Scénario: Jouer un résultat
    Soit des résultats de recherche affichés
    Quand je choisis la deuxième piste trouvée
    Alors la lecture démarre sur elle et la file est la liste des pistes trouvées

  Scénario: Aucun résultat
    Quand je cherche un texte qu'aucune piste ne contient
    Alors la liste est vide
```

**Fiches liées.** BR-015 (Active), ADR-023 (Active) ; remplacent BR-013 règle 4 pour la liste Pistes, touchent FR-029 exigence 6 et UC-012 ; lisent BR-010, BR-011, BR-013, ADR-020.

#### Livraison — 2026-11-12
Statut : ✅ fait
Résumé : la liste Pistes de la voiture est de nouveau découpée par lettres (au-delà de 100 entrées par niveau) ; Albums et Artistes restent entiers avec leurs pochettes. La racine déclare la recherche à Android Auto : toujours globale, résultats groupés par type (titres « Albums », « Artistes », « Pistes »), 100 au plus par groupe, correspondance de BR-011 ; une piste trouvée met en file les pistes trouvées (provisoire).
Fiches touchées : BR-015 et ADR-023 (as-built), BR-013 règle 4, FR-029, UC-012 complétées.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout vert, 1067 tests (lettres de Pistes seulement, recherche : mots, accents, blancs, requête longue, `|` et `%`, disque absent, limite de 100, lecture d'un résultat ; gestionnaire ; Albums et Artistes entiers au-delà de 100) ; `.github/scripts/check-repo.sh` vert.
Test appareil (Pixel, release) : non testé en voiture (HOWTO §26) : affichage du bouton de recherche, délai de Pistes et d'une recherche à 7 500 pistes, seuil de 100.
Revue QA : ⚠️ → corrigée (sous-agent, aucun bloquant). Corrigé : requête coupée à 100 caractères et aux blancs comme le téléphone, tests d'identifiants avec `|` et `%`, test des listes entières, ADR-023 alignée sur le code, BR-013 règle 4 sans contradiction. Dette : pas de test commun entre la correspondance de l'interface et celle de l'arbre ; recherche recalculée à chaque `node`/`action` d'une piste trouvée (cache de la dernière requête si la mesure l'exige) ; pas de test du dossier de lettre paginé au-delà de 400. Non vérifié : Android Auto réel (bouton, `onSearch`).
Description de PR : `feat(android): browse tracks by letter and search from the car (MPL-075)`.
Décisions prises en route : la recherche est toujours globale, car Android Auto ne dit pas le dossier ouvert (écart à la demande « section active », consigné dans BR-015) ; résultats groupés par titre de groupe à la demande du propriétaire (2026-11-13) : si Android Auto ignore les titres dans la recherche, seul l'ordre reste.
À valider (PO) : file d'une piste trouvée (provisoire, à redéfinir) ; seuil de 100 entrées à mesurer en voiture.

### MPL-076
**Description.** Depuis le lecteur plein écran, toucher le nom de l'artiste ou de l'album ouvre son détail dans l'onglet correspondant, pour enchaîner les titres. La partie voiture, d'abord prévue ici, est le ticket MPL-078.

**Inclus.**
- Deux liens dans la ligne « artiste · album » du lecteur ; navigation par une demande lue par la coquille (ADR-022) ; libellés TalkBack ; ARB fr/en.

**Exclusions.** Liens depuis le mini-lecteur, la file ou les lignes de piste ; invités d'un morceau ; retour vers le lecteur.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Liens du lecteur vers l'album et l'artiste

  Scénario: Ouvrir l'album de la piste en cours
    Soit une piste dont l'album existe dans la bibliothèque, en cours dans le lecteur plein écran
    Quand je touche le nom de l'album
    Alors le lecteur se réduit
    Et l'onglet Albums ouvre le détail de cet album
    Et la piste en cours est en surbrillance et la lecture continue

  Scénario: Ouvrir l'artiste de la piste en cours
    Soit une piste en cours dans le lecteur plein écran
    Quand je touche le nom de l'artiste
    Alors l'onglet Artistes ouvre le détail de cet artiste

  Scénario: Pas de lien sans groupe
    Soit une piste sans album ni artiste connus
    Quand j'ouvre le lecteur plein écran
    Alors « Artiste inconnu » n'est pas un lien

  Scénario: Retour après un lien
    Soit le détail d'un album ouvert depuis le lecteur
    Quand je fais Retour
    Alors la grille des albums s'affiche
```

**Fiches liées.** FR-032 (Active), ADR-022 (Active) ; FR-017.4 et UC-007 complétées.

#### Livraison — 2026-11-12
Statut : ✅ fait
Résumé : le nom de l'artiste et celui de l'album du lecteur plein écran sont des liens qui réduisent le lecteur et ouvrent le détail dans l'onglet (demande de navigation lue par la coquille, ADR-022). La partie voiture est sortie dans MPL-078.
Fiches touchées : FR-032 et ADR-022 (as-built écrit), FR-017.4 et UC-007 complétées.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout vert, 1050 tests (groupes d'une piste, demande de navigation de la coquille, liens du lecteur, `TextLink`) ; `.github/scripts/check-repo.sh` vert.
Test appareil (Pixel, release) : partiel, 2026-11-12. HOWTO §25 : étapes 1 à 3 (lien d'artiste, lien d'album, texte simple sans lien) confirmées par le propriétaire ; étape 4 (voiture) déplacée dans MPL-078 ; détail déjà ouvert, invité, TalkBack, 200 % et paysage non vus.
Revue QA : ⚠️ → corrigée (sous-agent, aucun bloquant ; la partie voiture est dans la dette de MPL-078). Corrigé : « Artiste inconnu » n'est jamais un lien, même avec un artiste d'album ; tests ajoutés (`TextLink`). Dette : pas de test de bout en bout lecteur → coquille (câblage `app.dart`), ni de lien vers un groupe grisé (disque absent). Non vérifié : TalkBack, glissé vers le bas du lecteur avec `maybePop`.
Description de PR : `feat(ui): link player names, add car folders (MPL-076, MPL-078)` ; liens du lecteur et dossiers de la voiture (code des deux dans la même PR) ; testé par les tests automatiques, « not tested » sur appareil ; limites : voir la dette ci-dessus.
Décisions prises en route : lien d'artiste = artiste de l'album, sans lien si l'artiste de la piste est inconnu ; la demande vide la pile de l'onglet avant d'ouvrir le détail.
À valider (PO) : aucun

### MPL-085
**Description.** Installer et mettre à jour TuneShell sur les téléphones directement depuis GitHub. Demande du propriétaire du 2026-12-19. Aujourd'hui la release est signée avec la clé debug (D5 ouverte), la version reste `0.1.0+1` et la CI ne compile pas d'APK.

**Recommandation.** Un workflow sur tag `vX.Y.Z` vérifie, compile avec `tool/build-release.sh`, signe avec une clé de production gardée en secrets GitHub et publie l'APK dans une Release (ADR-028). Les téléphones suivent les Releases avec Obtainium : TuneShell reste sans réseau (D15, D26). Tranché par le propriétaire le 2026-12-19 : CI sur tag, version tirée du tag, désinstallation unique acceptée.

**Inclus.**
- `.github/workflows/release.yml` : tag sur `main` seulement, mêmes contrôles que `code-checks`, compilation, signature, `gh release create` avec l'APK et son empreinte SHA-256, actions épinglées par SHA.
- `android/app/build.gradle.kts` : configuration de signature lue dans l'environnement, clé debug en repli.
- `tool/build-release.sh` : version et numéro de build en paramètres, `BUILD_VERSION` ; `BuildInfo` lit la version (test d'abord).
- `HOWTO.md` : créer la clé et la sauvegarder, renseigner les secrets et l'environnement `release`, publier une version, installer avec Obtainium, première installation après désinstallation.
- FR-034 et FR-026 (as-built) selon les écarts validés ; ADR-028.

**Exclusions.** Mise à jour dans l'application (MPL-070), Google Play et F-Droid (D5, D6), découpage par ABI, préversions, journal des modifications rédigé à la main, empreinte de libmpv et liste blanche des permissions (MPL-026), variante en ligne (D26).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Publication de l'APK dans les Releases GitHub

  Scénario: Publication d'une version
    Soit un commit de main au vert
    Quand le propriétaire pousse le tag « v0.2.0 » sur ce commit
    Alors une Release « v0.2.0 » contient « tuneshell-v0.2.0.apk » et son empreinte SHA-256
    Et l'APK est signé avec la clé de production
    Et son versionName est « 0.2.0 » et son versionCode 200

  Scénario: Tag hors de main
    Soit un commit absent de main
    Quand un tag « v0.2.1 » est poussé sur ce commit
    Alors le workflow échoue sans publier de Release

  Scénario: Contrôles en échec
    Soit un commit de main dont les tests échouent
    Quand le tag est poussé
    Alors aucune Release n'est publiée

  Scénario: Tag mal formé
    Quand un tag « v0.2 » ou « v0.2.0-beta » est poussé
    Alors aucune Release n'est publiée

  Scénario: Version affichée
    Soit l'APK de la Release « v0.2.0 » installé
    Quand j'ouvre la page À propos
    Alors je lis « 0.2.0 » et le commit du tag, sans « modifié »

  Scénario: Mise à jour sans perte
    Soit la version « v0.2.0 » installée depuis la Release, avec des favoris
    Quand j'installe la Release « v0.2.1 » par-dessus
    Alors l'installation réussit et mes favoris sont conservés

  Scénario: Build locale inchangée
    Soit une build compilée par le script sans les secrets de signature
    Alors elle est signée avec la clé debug et la compilation réussit
```

**Test appareil (Pixel, release).** Désinstaller TuneShell, installer l'APK de la première Release, lancer, lire, vérifier À propos ; ajouter le dépôt dans Obtainium ; publier une seconde Release et l'installer par Obtainium sans perte ; Android Auto en voiture (D6). HOWTO §29 à écrire à la livraison.

**Fiches liées.** ADR-028 (Active, 2026-12-19) ; FR-026.5 et FR-034.3 révisées, FR-034.7 ajoutée (choix du propriétaire du 2026-12-19). Voir aussi ADR-025, D5, D6, D14, D15, D26, MPL-026, MPL-070.

**Préalable du propriétaire.** Créer la clé de production sur sa machine, en garder une sauvegarde hors ligne, et renseigner les quatre secrets de l'environnement `release` (procédure livrée dans `HOWTO.md`). Claude ne voit jamais la clé.

#### Livraison — 2026-12-19
Statut : ⚠️ partiel (workflow de publication jamais lancé sur un vrai tag : il attend la clé et les secrets du propriétaire ; protocole appareil non fait)
Résumé : un tag `vX.Y.Z` sur `main` relance `code-ci`, compile avec `tool/build-release.sh --version`, signe avec la clé de production de l'environnement `release`, vérifie l'APK (identifiant, `versionCode`, `versionName`, certificat égal à `RELEASE_CERT_SHA256`) et le publie avec son SHA-256. Sans clé, la build est « TuneShell dev » (`net.trtl3.tuneshell.dev`, clé debug) et s'installe à côté de la version publiée. La version affichée est celle du tag dans une build publiée.
Fiches touchées : ADR-028 (Active, écarts d'implémentation), FR-034 (exigences 1 et 3 révisées, 7 ajoutée, as-built), FR-026 (exigences 1 et 5 révisées, as-built), D5 tranchée.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 1 165 tests passés ; `check-repo.sh` et markdownlint au vert. Workflow temporaire sur un runner GitHub (retiré avant la PR) : build de développement → `net.trtl3.tuneshell.dev`, « TuneShell dev », autorité `net.trtl3.tuneshell.dev.artwork`, clé debug ; build publiée avec une clé jetable → `net.trtl3.tuneshell`, `versionCode` 200, `versionName` 0.2.0, « TuneShell », autorité `net.trtl3.tuneshell.artwork`, certificat `CN=TuneShell`, contrôle d'empreinte OK, arbre non « modifié ». Scénarios « tag hors de main », « contrôles en échec », « tag mal formé » : logique du workflow relue, non exécutée ; `gh release create` non exécuté.
Test appareil (Pixel, release) : fait par le propriétaire le 2026-12-20 sur la Release v0.2.0 (HOWTO §29) : étape 1 (installation par Obtainium après désinstallation, `net.trtl3.tuneshell`, versionCode 200, certificat de production, identité « 0.2.0 · de82093 · 2026-12-20 ») et étape 2 (lecture, notification) OK. Non testés : étape 3 (coexistence avec « TuneShell dev »), étape 4 (mise à jour sans perte, à la prochaine version), étape 5 (voiture). Premier run du workflow : échec de Gradle sur un 429 de Maven Central, relancé une fois, vert.
Revue QA : ⚠️ → corrigée (sous-agent, aucun bloquant). Corrigé : bloc Livraison, empreinte du certificat obligatoire, `v0.0.0` refusé, règle de protection des tags documentée, `trap` posé avant le décodage de la clé, renvois « À valider » de l'ADR, FR-034.1, as-built de FR-026, test de widget de la version publiée, avertissement contre `flutter build` nu avec la clé. Dette : `_packageName` et `artworkAuthority` (`app/system_playback.dart`) sans test (câblage) ; Gradle ne vérifie pas lui-même la cohérence avec `BUILD_VERSION` (seul le script). Non vérifié : icônes d'onglets de la voiture dans la build `.dev` (`android.resource://` avec l'identifiant `.dev`), `--generate-notes` combiné à `--notes`, premier vrai tag.
Description de PR : `ci(android): publish the signed APK in GitHub releases on tags (MPL-085)` ; quoi : workflow `release.yml`, signature de production par l'environnement, identifiant `.dev` des builds locales, version du tag dans l'application, HOWTO §29 ; pourquoi : installer et mettre à jour les téléphones depuis GitHub (D5) ; testé : suite complète, deux builds sur un runner GitHub ; limites : workflow jamais lancé sur un vrai tag, appareil non testé.
Décisions prises en route : `release.yml` appelle `code-ci.yml` (`workflow_call`) au lieu de dupliquer les contrôles ; l'autorité du fournisseur de pochettes suit l'identifiant (sinon les deux applications ne peuvent pas coexister).
À valider (PO) : aucun

### MPL-082
**Description.** Un même album apparaît plusieurs fois, chaque exemplaire avec une ou quelques chansons, « comme si les métadonnées avaient des différences invisibles » (demande du propriétaire du 2026-11-14). Exemples cités, vraisemblablement des bandes originales de films : douze albums (dont deux volumes de la même série, qui sont des titres réellement différents). Aucune donnée réelle dans le dépôt (D27).

**Diagnostic (code, sans données).** La clé d'un album est `artiste de l'album` + `titre`, repliés (`LibraryGroups.build`, `lib/features/browse/library_groups.dart`) ; l'artiste de l'album est l'étiquette `albumArtist`, sinon l'`artist` de la **piste**. Une bande originale sans étiquette « artiste de l'album » et avec un interprète par chanson donne donc un album par interprète : cause la plus probable (BR-010 l'avait notée comme « limite connue »). Causes secondaires : étiquette d'artiste de l'album sur une partie des pistes seulement, écritures qui paraissent identiques mais que le repli ne ramène pas (accents combinants, apostrophe courbe, « … », espaces insécables ou de largeur nulle), deux sources étiquetées différemment (MediaStore et lecteur du fichier). Détail dans BR-017.

**Recommandation.** (1) clé normalisée plus complète, pour l'album seulement ; (2) rattachement des albums de **même titre dans le même dossier du même disque** quand l'artiste de l'album vient de l'artiste de piste (ou « divers ») ; (3) l'album rattaché a pour artiste « Artistes divers ». **Pas** de regroupement par titre seul (fusionnerait tous les « Greatest Hits »), **pas** de réglage manuel de fusion dans ce ticket (schéma 7, écran, clés stables : lourd ; à rouvrir si le diagnostic laisse des albums), **pas** de changement de la recherche ni des lettres. Aucun schéma, aucun code natif.

**Procédure de diagnostic (propriétaire, hors dépôt, D27). Non exécutée par Claude, à valider.**
1. Dans un dossier hors dépôt (par exemple `~/diag-albums/`), exporter ce que MediaStore connaît du stockage interne, téléphone branché, `ANDROID_SERIAL` si besoin :
   ```bash
   adb shell content query --uri content://media/external/audio/media \
     --projection album:album_artist:artist:year:disc_number:cd_track_number:_data \
     > ~/diag-albums/internal.txt
   ```
2. Pour le disque amovible, qui n'est pas dans MediaStore, lister les fichiers puis les étiquettes avec `ffprobe` sur le Mac, dans le même dossier hors dépôt, par exemple `adb pull` d'un sous-ensemble des albums suspects, ou me donner le nom de dossier à analyser.
3. Me dire dans quelle session déposer les fichiers (le dossier reste hors dépôt, D27) ; l'analyse produit : albums à clé normalisée commune mais clés d'origine différentes, albums de même titre avec plusieurs artistes d'album, répartition par dossier (un dossier par album, ou un dossier par artiste, ou plat), présence de l'étiquette d'artiste de l'album, caractères invisibles ou combinants détectés. Seuls des **comptages** et des cas **génériques** reviennent dans les fiches.
4. D'après les chiffres : choix (a) dossier obligatoire ou (b) titre seul, option dossier parent commun (BR-017, À valider).

**Résultat du diagnostic, stockage interne (2026-11-14, Pixel en USB, export hors dépôt ; le disque amovible n'est pas diagnostiqué).** 1 622 pistes, toutes avec un titre d'album, 1 045 avec l'étiquette « artiste de l'album ». Regroupement actuel : 389 albums, dont 253 d'une seule piste. 20 titres d'album sont répartis sur plusieurs artistes ; 17 d'entre eux, sans étiquette « artiste de l'album » et dans un seul dossier, sont des bandes originales (de 2 à 23 pistes, jusqu'à 16 artistes différents). Les onze albums cités par le propriétaire (sauf un, absent du stockage interne) sont tous dans ce cas : un dossier par album, aucune étiquette « artiste de l'album ». **La normalisation renforcée de la clé ne change rien sur ces données** (0 album fusionné par elle) : la cause est uniquement l'artiste de piste. Simulation du garde-fou (a), même titre et même dossier : 17 albums rattachés pour 206 pistes, aucun faux rapprochement repéré parmi les 20 titres (les trois autres titres partagés sont de vrais albums distincts : un même titre chez des artistes qui ne partagent pas de dossier). Le titre seul (b) donne les mêmes 17 groupes ; il n'apporte rien ici et garde le risque. Conclusion : **(a) retenu** ; l'option « dossier parent commun » est inutile sur ces données.

**Inclus.**
- `albumKeyText` (normalisation dédiée à l'album), second passage de rattachement dans `LibraryGroups.build`, indicateur `variousArtists`, artiste « Artistes divers » (ADR-026).
- Vues : Albums, détail (interprète sur chaque ligne), Artistes, lecteur (pas de lien artiste pour un album « divers »), voiture (identifiants de dossiers changés une fois), Accueil, recherche d'albums (FR-035).
- Textes ARB fr/en ; tests d'abord (`library_groups_test.dart`, cas synthétiques de BR-017) ; protocole sur le Pixel dans `HOWTO.md`.

**Exclusions.** Réglage manuel de fusion (idée à rouvrir), éditeur d'étiquettes (MPL-067), lecture du drapeau « compilation », fusion entre disques par le dossier, doublons de pistes (MPL-040), titres qui diffèrent visiblement (« vol.1 », « volume 1 »), recherche et lettres (BR-011, FR-013), schéma de base, scanner et code natif.

**Fiches liées.** BR-017, FR-035, ADR-026 (`Active`, validées le 2026-11-14) ; complète à la validation BR-010, UC-008, FR-020, FR-021, FR-029, FR-032, FR-033, BR-013 (`Active`, non modifiées pour l'instant).

**Décision proposée (le propriétaire attribue le Dn).** « Un album est identifié par sa clé normalisée ; les albums sans artiste d'album et de même titre dans le même dossier d'un même disque sont rattachés sous l'artiste « Artistes divers » ; le réglage manuel de fusion est écarté pour l'instant. » : à passer dans la section Décisions après validation.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Albums rattachés

  Scénario: Bande originale sans artiste d'album
    Soit quatre pistes de l'album « Album A », d'artistes 1 à 4, sans artiste d'album, dans le même dossier
    Quand la bibliothèque est groupée
    Alors un seul album « Album A » de quatre pistes est affiché
    Et son artiste est « Artistes divers »

  Scénario: Une piste étiquetée « Various Artists »
    Soit trois pistes d'« Album A » sans artiste d'album et une étiquetée « Various Artists », dans le même dossier
    Quand la bibliothèque est groupée
    Alors un seul album de quatre pistes est affiché, sous « Artistes divers »

  Scénario: Un seul interprète
    Soit trois pistes d'« Album A » du même artiste sans artiste d'album, dans le même dossier
    Quand la bibliothèque est groupée
    Alors l'album reste à cet artiste, non « Artistes divers »

  Scénario: Même titre dans deux dossiers
    Soit « Album A » d'artiste 1 dans un dossier et « Album A » d'artiste 2 dans un autre, sans artiste d'album
    Quand la bibliothèque est groupée
    Alors deux albums sont affichés

  Scénario: L'étiquette du propriétaire fait foi
    Soit « Album A » étiqueté « Artiste 1 » et « Album A » étiqueté « Artiste 2 » comme artiste d'album, dans le même dossier
    Quand la bibliothèque est groupée
    Alors deux albums sont affichés

  Scénario: Écritures invisiblement différentes
    Soit des titres d'album qui ne diffèrent que par la forme de l'accent, de l'apostrophe, des points de suspension, des espaces ou des caractères invisibles
    Quand la bibliothèque est groupée
    Alors ils forment un seul album
    Et l'écriture affichée est la plus fréquente

  Scénario: Titres réellement différents
    Soit « Album A vol.1 » et « Album A volume 1 »
    Quand la bibliothèque est groupée
    Alors deux albums sont affichés

  Scénario: Un seul exemplaire de l'album partout
    Soit un album rattaché
    Quand je consulte l'onglet Albums, l'onglet Artistes, l'accueil et la voiture
    Alors il n'apparaît qu'une fois, avec toutes ses pistes, et l'entrée « Artistes divers » le contient

  Scénario: Lecteur plein écran
    Soit une piste d'un album « Artistes divers » en cours
    Quand j'ouvre le lecteur
    Alors le lien d'album ouvre l'album complet
    Et le nom de l'artiste n'est pas un lien

  Scénario: Les favoris et l'historique restent
    Soit une piste favorite d'un album qui devient rattaché
    Quand la bibliothèque est groupée
    Alors la piste reste favorite et son historique est intact

  Scénario: Taille
    Soit 7 500 pistes
    Quand la bibliothèque est groupée
    Alors le calcul prend moins de deux secondes
```

#### Livraison — 2026-11-14
Statut : ✅ fait (test appareil en attente)
Résumé : un album dont chaque chanson a son interprète n'est plus scindé : les pistes sans artiste d'album, de même titre dans le même dossier du même disque, forment un seul album « Artistes divers » ; la clé d'album est normalisée (accents combinants, apostrophes, tirets, « … », espaces invisibles). Albums, détail (interprète par ligne), Artistes, lecteur (pas de lien artiste), voiture et Accueil suivent ; la recherche d'albums trouve aussi par titre et artiste des pistes.
Fiches touchées : BR-017, FR-035, ADR-026 (as-built et écarts ajoutés) ; renvois ajoutés dans BR-010, UC-008, FR-020, FR-021, FR-029, FR-032, FR-033, BR-013.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout au vert (1 158 tests, dont `album_key_text_test`, groupe BR-017 de `library_groups_test`, arbre voiture, vues). Lancé avec le Flutter 3.47.9 installé et un pin local provisoire, rétabli : le dépôt épingle 3.47.7.
Test appareil (Pixel, release) : testé par Claude le 2026-11-14 en USB sur une build release du commit 3508454, avec un pin Flutter local non commité (la build se déclare « modifiée »), stockage interne seulement, en attente de la confirmation du propriétaire (D14). Vu : onze bandes originales citées, un seul album chacune (nombres de pistes du diagnostic, « vol.1 » et « volume 2 » restent deux albums) ; Artistes : entrée « Artistes divers » en tête après « Artiste inconnu » (17 albums) ; détail avec interprète par ligne ; recherche par titre et artiste de piste, « divers » ne ramène rien ; lecteur : pas de lien artiste, lien d'album ouvre l'album. Non testé : voiture, Accueil sur une bande originale, favoris et historique, délai à 7 500 pistes, disque amovible, TalkBack, paysage et texte à 200 %.
Revue QA : ✅ après un tour — bloquants corrigés : deux dossiers rattachés de même titre fusionnaient (identité par dossier ajoutée, test), titre réel dans `HOWTO.md` (D27). Non vérifié : rendu réel (TalkBack, ligne à deux lignes), disque amovible, faux positifs de « VA » et « Divers ».
Description de PR : `fix(library): group albums split by track artist (MPL-082)` ; clé d'album normalisée, rattachement par dossier, artiste « Artistes divers » ; testé : suite complète, appareil non testé ; limites : album en plusieurs dossiers non rattaché, disque amovible non diagnostiqué.
Décisions prises en route : aucune.
À valider (PO) : aucun ; le tri en tête de l'onglet Artistes et la recherche d'albums par titre et artiste des pistes ont été validés par le propriétaire le 2026-11-14 (ADR-026, BR-011, FR-027, FR-035.8).

### MPL-078
**Description.** Depuis la voiture, retrouver les autres titres de ce qui joue : « Album en cours » et « Artiste en cours » à la racine de l'arbre média, après « Reprendre ». Android Auto dessine son propre lecteur, sans liens (FR-032.7). Sortie de MPL-076 à la demande du propriétaire le 2026-11-12 ; le code est dans la même PR, le test en voiture reste à faire.

**Exclusions.** Liens dans le lecteur de la voiture (impossibles) ; changement de contenu en direct quand la piste change.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Album et artiste en cours dans la voiture

  Scénario: Album en cours
    Soit une piste en cours et la racine de la voiture affichée
    Quand j'ouvre « Album en cours »
    Alors les pistes de son album s'affichent dans l'ordre disque puis numéro
    Et choisir l'une d'elles met l'album en file

  Scénario: Artiste en cours
    Soit une piste en cours et la racine de la voiture affichée
    Quand j'ouvre « Artiste en cours »
    Alors les albums de son artiste s'affichent

  Scénario: Rien à proposer
    Soit aucune piste en cours, ou un album ou un artiste inconnu
    Quand la racine de la voiture s'affiche
    Alors les deux dossiers sont absents
```

**Fiches liées.** FR-032 (exigence 7), BR-013 règle 1, FR-029, UC-012 (Active) ; HOWTO §25 étape 8.

#### Livraison — 2026-11-12
Statut : ⚠️ partiel (non testé en voiture)
Résumé : `LibraryMediaTree` ajoute les dossiers `current|album` et `current|artist` après « Reprendre » ; leurs enfants sont ceux du groupe réel, donc une piste se joue en file d'album (BR-013 règle 5). Même icône et même image de repli que Albums et Artistes.
Fiches touchées : FR-032 (as-built), BR-013 règle 1, FR-029, UC-012 complétées.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout vert, 1050 tests (arbre : dossiers présents, absents sans piste, album ou artiste inconnu, disque absent, type inconnu vide, lecture en file d'album ; gestionnaire : liste et lecture par `current|album`).
Test appareil (Pixel, release) : non testé en voiture (HOWTO §25 étape 8). Le propriétaire testera plus tard et rouvrira si cela ne fonctionne pas.
Revue QA : ⚠️ → corrigée (sous-agent, aucun bloquant). Dette : `_currentTarget` parcourt les albums à chaque requête de la voiture ; pas de `notifyChildrenChanged` quand la piste courante change (la voiture peut garder l'ancien contenu des deux dossiers jusqu'à une nouvelle navigation) ; pas de test de pagination sur ces dossiers. Non vérifié : Android Auto réel.
Description de PR : dans la PR de MPL-076.
Décisions prises en route : validé par le propriétaire le 2026-11-12 sans test en voiture, qui reviendra si cela ne fonctionne pas.
À valider (PO) : aucun

### MPL-081
**Description.** Savoir quelle build est installée sur le Pixel. Aujourd'hui `appVersion = '0.1.0'` est écrite en dur (`lib/domain/settings/app_info.dart`) et ne change jamais, alors que D14 demande de tester une build précise. Demande du propriétaire du 2026-11-14.

**Recommandation.** Valeurs de compilation (`--dart-define`) calculées par un script `tool/build-release.sh` : commit court, « modifié », date. Pas de `package_info_plus` (ADR-017) : il ne donnerait que `0.1.0+1`, identique à chaque build. Pas de numéro de build affiché : il ne change pas.

**Inclus.**
- `BuildInfo` (domaine, test d'abord) et son libellé ; affichage sur la page À propos et la ligne de Réglages ; texte copiable.
- `tool/build-release.sh` et `HOWTO.md` §7 mis à jour.
- Textes ARB fr/en ; FR-034 (as-built) ; FR-026 et ADR-017 restent inchangées.

**Exclusions.** Mise à jour automatique, journal des modifications, numéro de build autoincrémenté, signature de production, compilation par la CI (MPL-026).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Identité de la build

  Scénario: Build faite par le script
    Soit une build release compilée par le script sur un arbre propre au commit a1b2c3d
    Quand j'ouvre la page À propos
    Alors je lis la version, « a1b2c3d » et la date de compilation
    Et aucune mention « modifié »

  Scénario: Arbre modifié
    Soit une build compilée par le script avec des modifications non commitées
    Quand j'ouvre la page À propos
    Alors je lis aussi « modifié »

  Scénario: Build sans identité
    Soit une build lancée sans le script
    Quand j'ouvre la page À propos
    Alors je lis « build locale » et aucun commit

  Scénario: Même identité dans Réglages
    Quand j'ouvre l'onglet Réglages
    Alors la ligne « TuneShell » montre la même identité que la page À propos

  Scénario: Version juste
    Quand les tests tournent
    Alors la version affichée est celle du `pubspec.yaml`

  Scénario: Identité copiable
    Quand j'appuie longuement sur l'identité
    Alors je peux la copier
```

**Fiches liées.** FR-034 (Active), ADR-025 (Active) ; écarts à FR-026 et ADR-017 (Actives) listés en « À valider ». Voir aussi UC-009, D14.

#### Livraison — 2026-11-14
Statut : ⚠️ partiel (script de build non testé automatiquement : exception au test d'abord, procédure dans HOWTO §7, à vérifier sur le Pixel)
Résumé : l'application affiche son identité de build : « 0.1.0 · a1b2c3d · modifié · 2026-11-14 », ou « 0.1.0 · build locale » sans le script. Commit, état de l'arbre et date arrivent par `--dart-define` calculés par `tool/build-release.sh` ; `BuildInfo` (domaine) valide ce qu'il reçoit. Aucune dépendance, permission ni code natif.
Fiches touchées : FR-034 (as-built), ADR-025 (écarts d'implémentation) ; FR-026 et ADR-017 inchangées (la version reste celle de `pubspec.yaml`, testée).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout vert, 1 123 tests (BuildInfo : local, commit court, valeurs mal formées ; libellé ; Réglages et À propos) ; `.github/scripts/check-repo.sh` vert ; `tool/build-release.sh` compile l'APK.
Test appareil (Pixel, release) : non testé (HOWTO §7 : compiler avec le script, lire À propos).
Revue QA : ⚠️ → corrigée (sous-agent, aucun bloquant). Corrigé : message clair du script hors dépôt Git, tests des cas limites (hash entier, dirty, blancs, date seule), `@implements`, ADR-025 (écarts d'implémentation consignés), FR-034 « tranché ». Dette : pas de test de rendu à 200 % ni en sombre ; `_isoDay` n'accepte que la forme d'une date ; le script n'a pas de test (exception). Non vérifié : `--dart-define` réel sur appareil ; la build du script laisse l'arbre inchangé.
Description de PR : `feat(ui): show the exact build in the about page (MPL-081)`.
Décisions prises en route : un commit ou une date mal formés donnent « build locale » plutôt qu'une valeur douteuse ; la page des licences de Flutter reçoit aussi l'identité ; les fichiers non suivis comptent pour « modifié ».
À valider (PO) : aucun

### MPL-079
**Description.** Arriver sur une page d'accueil vivante : trois pistes et deux albums « à redécouvrir », tirés une fois par démarrage et refaits sur demande. Demande du propriétaire du 2026-11-13 (« dernier titre, album, artiste joué » et redécouvertes). Cadrage : l'historique de MPL-065 (`play_events`) existe déjà ; ni schéma, ni dépendance, ni permission, seulement une méthode de plus sur `ListeningStore` (ADR-024).

**Décisions du propriétaire (2026-11-13 et 2026-11-14, après la maquette Claude Design).**
- L'accueil est un nouvel onglet en première place et onglet de départ.
- Pas de carte « dernier joué » : elle faisait doublon avec le mini-lecteur, qui porte déjà la piste courante restaurée (BR-012). Sa place est donnée à trois pistes à redécouvrir.
- Deux albums seulement (quatre serraient la page).
- Une piste ou un album indisponible (disque absent) n'est jamais tiré et n'apparaît pas sur l'accueil ; un album est disponible dès qu'une de ses pistes l'est.
- Toucher une piste lit la file complète de la bibliothèque, par artiste, album et numéro de piste, à partir d'elle.
- Tirage au démarrage et sur « Autres suggestions » (bouton dans l'en-tête), pas à chaque affichage de l'onglet.
- Pas de lien avec MPL-077 : le bogue du « Précédent » demande une trace de lecture en ordre, distincte de `play_events`.

**Inclus.**
- Onglet Accueil (cinq destinations), états de chargement et vide, Retour vers Accueil.
- Section « Pistes à redécouvrir » (trois lignes) et section « Albums à redécouvrir » (deux cartes), bouton « Autres suggestions ».
- `ListeningStore.lastPlayedAt()`, service `Rediscovery` (domaine, test d'abord), notifier du tirage gardé en mémoire.
- Textes ARB fr/en ; protocole sur le Pixel dans `HOWTO.md`.

**Exclusions.** Playlists (MPL-080), suggestions par moment (MPL-066), carte « dernier joué », voiture, statistiques, « Récemment écoutés », tirer-pour-actualiser sur l'accueil, tirage enregistré.

**Maquette.** Validée le 2026-11-14 (Claude Design, canevas « TuneShell — Onglet Accueil », états 9a à 9h) ; sources dans `docs/design/screens/source/` (`Accueil`, `Lot7-Accueil-clair`, `Lot7-Accueil-sombre`) ; brief initial dans `docs/design/BRIEF-MPL-079-accueil.md` (dépassé). Sections « Pistes oubliées » et « Albums oubliés ».

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Accueil

  Scénario: Ouverture sur l'accueil
    Soit une bibliothèque lue
    Quand j'ouvre l'application
    Alors l'onglet Accueil est affiché en premier, avec quatre autres destinations

  Scénario: Le dernier joué est le mini-lecteur
    Soit une file restaurée dont la piste courante est connue
    Quand l'accueil s'affiche
    Alors le mini-lecteur montre cette piste, en pause, et aucun son ne démarre
    Et l'accueil n'a pas de carte « dernier joué »

  Scénario: Trois pistes et deux albums
    Soit assez de pistes et d'albums éligibles
    Quand l'accueil s'affiche
    Alors trois pistes et deux albums sont proposés, sans doublon

  Scénario: Éligibilité
    Soit des pistes et des albums dont certains ont été écoutés il y a moins de 30 jours
    Quand le tirage est fait
    Alors ceux-ci ne sont pas tirés, ni la piste ou l'album de la piste en cours

  Scénario: Indisponible jamais tiré
    Soit une piste et un album d'un disque absent
    Quand le tirage est fait
    Alors ils ne sont pas tirés et n'apparaissent pas sur l'accueil

  Scénario: Disque retiré pendant la session
    Soit un album tiré et affiché dont le disque est éjecté
    Quand l'accueil se met à jour
    Alors la carte disparaît, sans remplaçant
    Et elle revient si le disque revient et que le tirage n'a pas été refait

  Scénario: Un album est disponible dès qu'une piste l'est
    Soit un album dont une piste est sur un disque absent et une autre disponible
    Quand le tirage est fait
    Alors cet album peut être tiré
    Et son détail grise la piste absente

  Scénario: Priorité aux éléments déjà aimés
    Soit assez d'éléments éligibles écoutés il y a plus de 30 jours ou en favori
    Quand le tirage est fait
    Alors ils sont tirés avant les éléments jamais écoutés

  Scénario: Complément par les jamais écoutés
    Soit moins d'éléments de premier niveau que la place disponible
    Quand le tirage est fait
    Alors la place restante est complétée par des éléments jamais écoutés

  Scénario: Petite bibliothèque
    Soit une bibliothèque sans album éligible mais avec des pistes éligibles
    Quand l'accueil s'affiche
    Alors la section des albums est absente et celle des pistes s'affiche

  Scénario: Lire une piste
    Soit les trois pistes affichées
    Quand je touche la deuxième
    Alors la file est la bibliothèque entière par artiste, album puis numéro de piste
    Et la lecture démarre sur la deuxième piste

  Scénario: Ouvrir un album
    Soit un album affiché sur l'accueil
    Quand je le touche
    Alors l'onglet Albums ouvre son détail

  Scénario: Tirage stable pendant la session
    Soit des pistes et des albums affichés
    Quand je change d'onglet, je tourne l'écran ou je reviens du lecteur
    Alors la sélection est la même

  Scénario: Autres suggestions
    Soit une sélection affichée
    Quand je touche « Autres suggestions »
    Alors de nouvelles pistes et de nouveaux albums s'affichent, qui évitent si possible les précédents

  Scénario: Nouveau tirage au démarrage
    Soit une sélection affichée, l'application fermée puis relancée
    Quand l'accueil s'affiche
    Alors un nouveau tirage est fait

  Scénario: Rien à montrer
    Soit une bibliothèque sans élément éligible
    Quand l'accueil s'affiche
    Alors un état vide indique quoi faire

  Scénario: Retour système
    Soit l'onglet Réglages affiché
    Quand j'utilise le geste Retour
    Alors l'onglet Accueil s'affiche
```

**Fiches liées.** UC-014, BR-016, ADR-024, FR-033 (Active) ; FR-009 (exigences 1 et 7) et UC-004 révisées le 2026-11-14 ; écarts à FR-009.10 inchangé. Voir aussi UC-013, BR-014, BR-012, FR-016, FR-032, ADR-021, ADR-022, MPL-066, MPL-077, MPL-080.

**À valider (PO).** Voir « À valider » de BR-016 et FR-033 : niveau 2 = jamais écoutés, détail du tri de la file, Retour d'un détail vers la grille d'Albums, Accueil comme onglet de départ, titres de section.

#### Livraison — 2026-11-14
Statut : ✅ fait
Résumé : onglet Accueil en première place et onglet de départ (cinq destinations) : trois pistes et deux albums oubliés, tirés une fois par démarrage et sur « Autres suggestions », jamais indisponibles ; toucher une piste met en file toute la bibliothèque (artiste, album, numéro) sur elle ; toucher un album ouvre son détail dans Albums. Le port `ListeningStore` gagne `lastPlayedAt()` (aucun schéma) ; le choix est fait par le service de domaine `Rediscovery`.
Fiches touchées : UC-014, BR-016, FR-033 (as-built écrit), ADR-024 ; FR-009 et UC-004 (déjà révisées au cadrage).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout vert, 1 116 tests (service `Rediscovery` : niveaux, 30 jours, indisponible, album courant, graine ; `lastPlayedAt` Drift ; ordre `tracksByArtist` ; notifier du tirage ; écran : sections, lecture, album, autres suggestions, disque absent, vide, large ; coquille à cinq onglets) ; `.github/scripts/check-repo.sh` vert.
Test appareil (Pixel, release) : non testé (HOWTO §27).
Revue QA : ⚠️ → corrigée (sous-agent, aucun bloquant). Corrigé : course au démarrage entre le tirage, la restauration de session et la lecture des disques amovibles (le tirage est refait une fois si un élément tiré n'est finalement pas éligible ; test ajouté pour la restauration), jeton `TsSize.homeTrackColumn`, tags FR-033, FR-009 « cinq vues ». Dette : le retour d'un disque amovible avec le même tirage et l'absence de carte « dernier joué » ne sont couverts que par le HOWTO §27 ; le tirage demandé pendant un tirage en cours est ignoré. Non vérifié : ordre réel au démarrage sur l'appareil ; performance à 7 500 pistes. Une revue séparée `>>> REVUE` est possible (lecture d'historique).
Description de PR : `feat(ui): add the Home tab with forgotten tracks and albums (MPL-079)`.
Décisions prises en route : l'onglet Pistes est enveloppé dans son propre navigateur (`_TabNavigator`) pour que le Retour ferme encore la recherche (FR-027) maintenant que le Retour d'un onglet ramène sur Accueil ; les deux niveaux de tirage comptent un favori comme « déjà aimé » ; les écoutes futures comptent comme récentes.
À valider (PO) : niveau 2 = jamais écoutés ; Retour d'un détail ouvert depuis l'accueil → grille Albums ; textes des sections ; Pistes n'est plus l'onglet de départ.
Dette : le tirage n'est pas testé sur 7 500 pistes ni 20 000 écoutes (mesure à faire sur le Pixel) ; la version de Flutter installée (3.47.9) diffère de l'épingle (3.47.7), les tests ont tourné avec `--no-pub`.

### MPL-065
**Description.** Marquer des pistes en favoris et retrouver ce qu'on a écouté récemment, dans l'onglet Pistes, sans nouvel onglet. Cadrage du 2026-11-03 : placement choisi par le propriétaire (pastilles sous le champ de recherche). Prépare MPL-066 (suggestions), qui lit l'historique.

**Inclus.**
- Favoris : cœur du lecteur plein écran (aujourd'hui inactif, FR-017) et appui long d'une ligne ; identité (disque, chemin) (BR-014).
- Pastilles « Toutes », « Favoris », « Récentes » sous la recherche de Pistes, combinées avec la recherche.
- Historique : écoute comptée après 30 s, avec l'heure ; réglage « Enregistrer l'historique », « Effacer l'historique » ; 20 000 écoutes au plus.
- Schéma Drift v6 (`favorites`, `play_events`), `PlayCounter` testé d'abord (ADR-021).

**Exclusions.** Playlists, favoris d'albums ou d'artistes, statistiques affichées, suggestions (MPL-066), Android Auto, export, synchronisation.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Favoris et historique d'écoute

  Scénario: Marquer un favori depuis le lecteur
    Soit une piste en cours dans le lecteur plein écran
    Quand je touche le cœur
    Alors la piste est favorite et le cœur est plein

  Scénario: Retrouver mes favoris
    Soit trois pistes favorites
    Quand je touche « Favoris » sous la recherche de Pistes
    Alors seules ces pistes sont listées, triées par titre

  Scénario: Une écoute est comptée après 30 secondes
    Soit une piste jouée 31 secondes
    Quand j'ouvre « Récentes »
    Alors la piste est en tête de la liste

  Scénario: Un saut rapide ne compte pas
    Soit une piste sautée après 5 secondes
    Quand j'ouvre « Récentes »
    Alors la piste n'y figure pas

  Scénario: Favori sur un disque absent
    Soit un favori sur un disque débranché
    Quand j'ouvre « Favoris »
    Alors la piste est listée, grisée

  Scénario: Effacer l'historique
    Soit un historique non vide et deux favoris
    Quand j'efface l'historique après confirmation
    Alors « Récentes » est vide et les deux favoris restent

  Scénario: Historique désactivé
    Soit « Enregistrer l'historique d'écoute » désactivé
    Quand j'écoute une piste jusqu'au bout
    Alors « Récentes » ne change pas
```

**Fiches liées.** UC-013, BR-014, FR-031, ADR-021 (toutes `Active` depuis le 2026-11-05) ; lisent BR-004, BR-001, BR-008, BR-011, BR-012, FR-009, FR-011, FR-017, FR-019, FR-023, FR-027. **Écarts aux fiches `Active`** (FR-017 exigence 5, FR-009, FR-011, FR-023) : lignes « À valider » dans BR-014.

**Risques.** Placement et textes sans maquette (lot de design court à prévoir avant le code) ; coût du filtre « Récentes » sur 7 500 pistes ; migration v5 vers v6 sur la base réelle (ADR-021).

#### Livraison — 2026-11-05
Statut : ⚠️ partiel (code complet et vert ; test appareil partiel, voir ci-dessous)
Résumé : cœur du lecteur, appui long, pastilles Toutes/Favoris/Récentes sous la recherche de Pistes, historique (écoute comptée après 30 s) réglable et effaçable, schéma Drift v6.
Fiches touchées : UC-013, BR-014, ADR-021 inchangées ; FR-031 as-built ajouté ; HOWTO §24.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → tout vert (1024 tests) ; `.github/scripts/check-repo.sh` → OK.
Test appareil (Pixel, release) : fait par Claude le 2026-11-05 en `adb` + captures (HOWTO §24 étapes 1, 2, 3, 4, 5 en partie, 9, 10) : migration v5→v6 sans perte (1 621 pistes), pastilles (défaut corrigé : elles étaient empilées, mises sur une ligne), menu d'appui long, favori ajouté, cœur plein/vide, origine « Pistes · Favoris », écoute comptée à 38 s, Récentes sans index, effacement avec confirmation (favoris conservés), persistance après arrêt forcé. **Non testé** : saut à 5 s, historique désactivé, disque absent, recherche avec pastille, retour haptique, TalkBack, 200 % et paysage. Confirmation du propriétaire (D14) toujours attendue.
Revue QA : ⚠️ (sous-agent, aucun bloquant) — dette : pas de test de données v5→v6 (seul le test de schéma générique), pas de test favori sur disque absent ni de double marquage, courses d'écriture étroites sur le cœur (deux bascules rapides), `recent()` relit tout l'historique à chaque écoute (non mesuré), heure stockée en millisecondes epoch sans fuseau (BR-014 règle 5 à préciser pour MPL-066). Non vérifié : cadence réelle des états du moteur (le temps écouté est plafonné à 5 s entre deux états), annonce TalkBack du cœur, taille tactile des pastilles.
Description de PR : feat(library): add favorites and listening history (MPL-065) — voir la PR.
Décisions prises en route : origines de file `FavoritesOrigin` et `RecentOrigin` ; message « Récentes » vide qui dit que l'historique est désactivé.
À valider (PO) : placement et textes sans maquette (FR-031) ; choix de la pastille non retenu d'un lancement à l'autre.

### MPL-064
**Description.** Deux demandes du propriétaire après usage d'Android Auto (2026-11-01) : avec l'aléatoire actif, la liste de la file commence par la piste en cours (aujourd'hui elle montre 20 pistes avant, dans l'ordre d'origine) ; les listes Albums, Artistes et Pistes sont affichées entières, sans sous-dossiers par lettres.

**Exclusions.** Rien d'autre dans le parcours de la voiture (aléatoire du contrôleur, BR-009, inchangé).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: File et listes de la voiture

  Scénario: L'aléatoire commence par la piste en cours
    Soit une file en lecture, l'aléatoire activé
    Quand j'ouvre la file dans la voiture
    Alors la première ligne est la piste en cours

  Scénario: Listes entières
    Soit une bibliothèque de plusieurs milliers de pistes
    Quand j'ouvre Pistes dans la voiture
    Alors toutes les pistes sont dans une seule liste, sans dossiers par lettres
```

**Fiches liées.** BR-013 (règle 4 remplacée, À valider), FR-029, BR-009. **Risque.** Une liste de plusieurs milliers de lignes peut être lente ou refusée par la voiture : à mesurer, le découpage reste codé (`maxChildren`) et se rétablit en une ligne.

#### Livraison — 2026-11-01
Statut : ⚠️ partiel (voiture non testée)
Résumé : la file publiée à la session commence à la piste en cours quand l'aléatoire est actif ; les listes ne sont plus découpées (seuil à 2³⁰ dans `media_browsing.dart`).
Fiches touchées : BR-013 (règle 4 réécrite), HOWTO §23 (étapes 3 et 14).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 991 tests verts ; `.github/scripts/check-repo.sh` → vert.
Test appareil (Pixel, release) : non testé en voiture. À observer : la liste Pistes entière (délai, coupure, erreur), la file mélangée.
Revue QA : non requise (réglage d'un seuil et d'une fenêtre d'affichage, sans lecture, stockage ni permission) — Non vérifié : comportement d'Android Auto sur une liste de plusieurs milliers de lignes.
Description de PR : `fix(android): shuffled car queue starts at the current track, lists shown whole (MPL-064)`.
Décisions prises en route : aucune.
À valider (PO) : BR-013 règle 4 remplacée (listes entières, découpage désactivé).

### MPL-049
**Description.** Mettre en place l'identité finale de TuneShell : icône d'application adaptative (avant-plan, fond, monochrome), icône de notification, écran de démarrage, même logo dans l'application. Cadrage du 2026-10-28, sur demande du propriétaire ; l'accessibilité et le profilage sont séparés (MPL-059).

**Inclus.**
- Icône adaptative et variante petites tailles ; suppression des icônes PNG par défaut (FR-030).
- `ic_notification` blanche remplaçant l'icône actuelle de la session média.
- Écran de démarrage de la marque, clair et sombre, sans flash.
- Logo de l'écran d'accueil aligné sur les tracés finaux.
- Tracés finaux validés par le propriétaire avant l'intégration.

**Exclusions.** Accessibilité et profilage (MPL-059) ; animation du logo ; licence des ressources de marque (ADR-011) ; publication.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Identité visuelle de TuneShell

  Scénario: Icône du lanceur
    Quand je regarde le lanceur du Pixel
    Alors l'icône de TuneShell est la marque finale, lisible dans le masque du lanceur

  Scénario: Icône à thème
    Soit les icônes à thème d'Android activées
    Alors l'icône de TuneShell prend la couleur du thème

  Scénario: Notification de lecture
    Quand une piste joue
    Alors la notification montre la silhouette de la marque en petite icône

  Scénario: Démarrage
    Quand je lance TuneShell en thème sombre, puis en thème clair
    Alors l'écran de démarrage montre la marque sans flash blanc et disparaît dès que l'application est prête
```

**Fiches liées.** FR-030 (Brouillon) ; lit FR-005, FR-014, BR-007, ADR-011.

#### Livraison — 2026-10-28
Statut : ⚠️ partiel
Résumé : l'emblème final remplace l'icône par défaut : icône adaptative (couleur et monochrome), petite icône de notification, écran de démarrage et logo de l'écran d'accueil. Sources : trois PNG de l'IA validés par le propriétaire ; ressources écrites à la main, sans dépendance ni vecteur.
Fiches touchées : FR-030 (Active, as-built mis à jour) ; `docs/design/brand/README.md` réécrit, anciennes maquettes SVG supprimées.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 941 tests passés (`test/ui/widgets/tuneshell_logo_test.dart` : FR-030.5) ; `flutter build apk --release` → 87,3 Mo ; markdownlint et `check-repo.sh` au vert.
Test appareil (Pixel, release) : partiel, par `adb`, pour le propriétaire : l'icône du lanceur et la petite icône de la carte multimédia sont vues ; icônes à thème, applications récentes, écran de démarrage, écran d'accueil, écran verrouillé non testés (HOWTO §22).
Revue QA : non requise (ressources Android, un composant sans logique ; pas de lecture, de stockage ni de permission) — Non vérifié : rendu de l'écran de démarrage, icônes à thème.
Description de PR : feat(ui): add the brand identity: icon, notification icon, start screen (MPL-049). What: the final emblem (half shell, half loudspeaker, note) replaces the default Flutter icon: adaptive launcher icon with a monochrome layer, white notification small icon in five densities, Android 12 start screen on the night colour (layer-list before), logo of the welcome screen drawn from the same image. Why: finish the design (lot 6a); the owner chose the images and dislikes the vector look, so sources are PNG. How tested: format, analyses and 941 tests green; release APK built; Pixel 10 Pro through adb: launcher icon and media card icon seen; themed icons, recents, start screen, welcome screen not tested. Known gaps: the welcome-screen logo no longer follows Material You; no small-size variant (not an Android slot); the start screen is the night colour in both themes.
Décisions prises en route : monochrome n°7 retenu plutôt que n°6 (plus rond) ; fond de démarrage nuit dans les deux thèmes ; emblème de 66 dp ; `logo-principal.jpeg` ajouté aux références.
À valider (PO) : ces trois points ; accessibilité et profilage dans MPL-059.

### MPL-053
**Description.** « Reprendre là où j'en étais » : la file, la piste courante, la position et les modes (aléatoire, répétition) sont enregistrés sur l'appareil et rétablis au lancement suivant, **en pause**, sans notification, sans service au premier plan et sans rien charger tant que l'utilisateur n'a pas touché « Lecture ». Un réglage de la section « Lecture » de Réglages l'active (par défaut) ou le désactive. Cadrage du 2026-10-28. Recommandation : enregistrer **toute la file** (identité disque et chemin relatif, BR-004) dans deux tables de la base (schéma v5), regrouper les écritures (position au plus toutes les 10 s, écriture immédiate à la pause, en arrière-plan et au retrait des récentes) et restaurer après la première lecture de la bibliothèque sans retarder le premier écran. Écartés : ne garder que la piste et la position (perd la suite de l'album), reprendre la musique toute seule (jamais de son sans commande, FR-005), démarrer la session média à la restauration.

**Inclus.**
- Modèle `PlaybackSession`, port `PlaybackSessionStore`, `SessionKeeper` (enregistrement regroupé), `PlayerController.restore` et position de départ différée (BR-012, ADR-019).
- Schéma v5, tables `playback_session` et `playback_queue`, migration depuis le dump v4 testée (ADR-019).
- Restauration au lancement : pistes disparues retirées, piste courante disparue remplacée, disque absent gardé et grisé (BR-012).
- Interrupteur « Reprendre là où j'en étais » dans Réglages, clé de réglage, effacement de la session à la désactivation (FR-028).
- Affichage du mini-lecteur, du lecteur et de la file en pause, avec la position (FR-028).
- Textes en français et en anglais dans les ARB ; HOWTO §21 à écrire à la livraison.

**Exclusions.** Reprise de la lecture toute seule ; notification ou service avant « Lecture » ; reprise par une touche média quand le processus est mort ; provenance de la file (« Album · … ») ; restauration de l'onglet, du défilement, d'un détail ou d'une recherche ; historique ou plusieurs files ; synchronisation ; désactiver un disque (MPL-056) ; réassociation d'un disque (MPL-038).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Reprendre là où j'en étais

  Scénario: Retrouver la file, la piste et la position
    Soit une file de dix pistes lue jusqu'à 1 min 20 s de la quatrième
    Quand l'application est fermée puis rouverte
    Alors le mini-lecteur montre la quatrième piste en pause à 1 min 20 s
    Et la file du lecteur est celle de dix pistes, la quatrième en tête

  Scénario: Les modes sont conservés
    Soit l'aléatoire et la répétition "toutes" actifs
    Quand l'application est fermée puis rouverte
    Alors les deux modes sont actifs
    Et désactiver l'aléatoire rend l'ordre d'origine de la file

  Scénario: Rien ne démarre tout seul
    Quand l'application est rouverte avec une session enregistrée
    Alors aucun son n'est émis et aucune notification n'est montrée
    Et le service au premier plan n'est pas démarré

  Scénario: Premier « Lecture » à la position enregistrée
    Soit une session restaurée à 1 min 20 s
    Quand l'utilisateur touche lecture
    Alors la piste repart à 1 min 20 s et la file continue

  Scénario: Position hors de la piste
    Soit une position plus longue que la durée de la piste
    Quand l'utilisateur touche lecture
    Alors la piste repart du début, sans message

  Scénario: Pistes disparues
    Soit une session dont deux pistes ne sont plus dans la bibliothèque
    Quand l'application est rouverte
    Alors la file ne contient plus ces deux pistes et le reste est intact

  Scénario: Piste courante disparue
    Soit une session dont la piste courante n'est plus dans la bibliothèque
    Quand l'application est rouverte
    Alors la courante est la première piste restante qui la suivait, au début

  Scénario: Disque absent
    Soit une session dont la piste courante est sur un disque absent
    Quand l'application est rouverte
    Alors la piste revient grisée
    Et à la lecture la piste est sautée avec le message habituel (BR-001)

  Scénario: L'utilisateur est plus rapide que la restauration
    Soit une session enregistrée
    Quand l'utilisateur lance une piste avant la fin de la restauration
    Alors sa file reste et la session enregistrée est ignorée puis remplacée

  Scénario: Position enregistrée à la pause
    Soit une lecture mise en pause à 2 min 05 s
    Quand le processus est arrêté ensuite
    Alors la position retrouvée est 2 min 05 s

  Scénario: Perte bornée en pleine lecture
    Soit une lecture en cours
    Quand le processus meurt sans prévenir
    Alors la position retrouvée retarde de 10 s au plus

  Scénario: File vide
    Quand l'utilisateur vide la file
    Alors la session enregistrée est effacée
    Et au lancement suivant le mini-lecteur n'apparaît pas

  Scénario: Réglage désactivé
    Soit le réglage "Reprendre là où j'en étais" désactivé
    Alors aucune session n'est enregistrée ni restaurée
    Et celle qui existait est effacée

  Scénario: Session illisible
    Soit une session abîmée ou d'une version inconnue
    Quand l'application est rouverte
    Alors elle est ignorée et effacée, sans message ni plantage

  Scénario: Fluidité au démarrage
    Soit une file de 7 500 pistes enregistrée
    Quand l'application est rouverte
    Alors le premier écran n'est pas retardé et le mini-lecteur apparaît d'un coup

  Scénario: Confidentialité
    Alors aucun chemin ni titre de la session n'est écrit dans les journaux
```

**Test appareil (Pixel, release).** Bibliothèque réelle : lire un album en milieu de piste puis fermer par les récentes en pause, par les récentes en lecture, par redémarrage du téléphone ; vérifier piste, position, file, modes ; disque absent au lancement ; touche lecture, notification seulement après ; file de plusieurs milliers de pistes ; temps jusqu'au mini-lecteur ; protocole en HOWTO §21.

**Fiches liées.** UC-011, BR-012, FR-028, ADR-019 (`Brouillon`). Utilise UC-002, UC-007, UC-009, FR-001, FR-005, FR-016, FR-017, FR-018, FR-023, FR-025, BR-001, BR-003, BR-004, BR-007, BR-008, BR-009, ADR-004, ADR-015, ADR-017 (`Active`).

**À valider (PO).**
- Écarts à des fiches `Active`, non modifiées : BR-009 (« les modes ne sont pas conservés »), FR-001 et FR-005 (persistance de la file hors périmètre), FR-023 (ligne ajoutée à « Lecture »). Détail dans BR-012 et FR-028.
- Le son ne reprend jamais tout seul, même si la musique jouait à la fermeture.
- Réglage activé par défaut.
- Provenance de la file non conservée.
- Perte de 10 s de position au pire après une mort brutale ; ordre d'origine de l'aléatoire conservé.
- Schéma v5 avec deux tables (ADR-019).

#### Livraison — 2026-10-28
Statut : ⚠️ partiel (test sur le Pixel non fait, D14)
Résumé : la file, la piste courante, la position, l'aléatoire (avec son ordre d'origine) et la répétition sont enregistrés dans la base (schéma v5) et rétablis au lancement suivant, en pause, sans son, sans notification ni service avant le premier « Lecture », qui repart à la position enregistrée. Pistes disparues retirées, disque absent gardé et grisé. Interrupteur « Reprendre là où j'en étais » dans Réglages (activé par défaut).
Fiches touchées : UC-011, BR-012, FR-028, ADR-019 (`Active`, as-built ajouté) ; écarts levés et annotés dans BR-009, FR-001, FR-005, FR-023 ; HOWTO §21.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 937 tests (Flutter 3.47.8 installé, épingle 3.47.7 inchangée) ; `check-repo.sh` et `markdownlint` au vert.
Test appareil (Pixel, release) : essai de Claude par `adb` le 2026-10-28, pas encore confirmé par le propriétaire (D14) : file lancée, pause, arrêt forcé du processus, relance → mini-lecteur en pause sur la même piste et la même progression, sans notification ; « Lecture » → la piste reprend à la position enregistrée (le premier essai a montré un `seek` perdu juste après `open`, corrigé : le placement attend la durée). Essais suivants par `adb` (bibliothèque de 903 pistes) : aléatoire et répétition conservés après arrêt forcé, la suite de la file identique, ordre d'origine rendu en désactivant l'aléatoire ; retrait des récentes en pause (processus arrêté, état retrouvé) et en lecture (la lecture continue, reprise à la position enregistrée, 1:32 retrouvée après pause par touche média et arrêt forcé) ; réglage désactivé : rien n'est restauré ; réactivé : la file revient. Non essayés : disque absent dans la file, pistes disparues, file de 7 500 pistes, mort brutale en pleine lecture (HOWTO §21, étapes 6 à 8 et 11).
Revue QA : ⚠️ — un tour (sous-agent à contexte neuf), aucun bloquant. Corrigés : écriture d'un changement de file ou de piste repoussée par les tics de position pendant la lecture, journaux sans texte d'erreur (D27), « précédent » sur la première piste avant le premier « Lecture », traçabilité, documentation. Restent : une lecture qui lève une exception laisse la session en place ; file et avancement écrits dans deux transactions (une session incohérente est ignorée) ; courses très étroites entre restauration et désactivation du réglage. Non vérifié : cadence des positions du moteur, temps pour 7 500 pistes, écriture au retrait des récentes, absence de clignotement.
Description de PR : feat(playback): resume where I left off after a restart (MPL-053) ; what: the queue, current track, position, shuffle (with its original order) and repeat are stored in the library database (schema v5) and restored at the next launch, paused, with no sound, notification or foreground service before the first play, which goes to the stored position; entries gone from the library are dropped, tracks of an absent disk stay and are skipped as usual; a Settings switch (on by default) turns it off and forgets the stored session; why: owner request, design screen 8e; tested: 937 unit and widget tests, plus a manual run by adb on the Pixel (release): pause, forced stop, relaunch, play resumes at the stored position (shuffle, repeat, recents, setting also checked; not confirmed by the owner; absent disk, vanished tracks and a 7,500-track queue not run); limits: performance on 7,500+ tracks not measured, a storage read that throws leaves the stored session in place.
Décisions prises en route : la position seule est écrite toutes les 10 s au plus et le minuteur de regroupement n'est pas réarmé par les tics de position ; le mini-lecteur montre la durée de la bibliothèque avant que le moteur ne la connaisse.
À valider (PO) : aucun de nouveau.

### MPL-016
**Description.** Poser les fondations du design de TuneShell à partir de la conception de Claude Design (v0.4 « Carapace sonore », `docs/design/HANDOFF.md`) : le dossier de conception entre dans le dépôt, l'application prend un thème clair et sombre défini par des jetons, une navigation à quatre onglets qui s'adapte à la largeur, et une bibliothèque de huit composants testés dans tous leurs états. Aucun écran n'est refait : les lots suivants (MPL-044 à MPL-049) le feront un par un. Cadrage du 2026-10-23, découpage choisi par le propriétaire (lot 0 seulement). Remplace le ticket « Maquettes UI/UX » : les maquettes sont livrées.

**Inclus.**
- Ressources de conception (ADR-011) : `docs/design/` (spécification mise à jour des décisions du projet, sources des maquettes, quatre captures clés, marque), six polices TTF et leurs licences dans `assets/fonts/`.
- Thème et jetons (FR-008) : `lib/ui/theme/tuneshell_tokens.dart`, thèmes appliqués à `MaterialApp` (`ThemeMode.system`), polices déclarées dans `pubspec.yaml`.
- Navigation (FR-009, UC-004) : coquille `lib/features/shell/` à quatre onglets, `NavigationBar` sous 600 dp et `NavigationRail` au-delà, Pistes = bibliothèque actuelle, Albums, Artistes et Réglages « bientôt ».
- Composants (FR-010) : `ArtworkTile`, `SourceMark`, `TrackTile`, `StatusBanner`, `ProgressBanner`, `DiskCard`, `JumpToCurrentFab`, `AlphabetScroller` sous `lib/ui/widgets/`, page de démonstration en debug et profile, canal natif d'exclusion du geste Retour pour la poignée de l'index.
- Règles d'interface (BR-007) : écrans actuels portés sur les jetons, `StatusBanner` dans le flux à la place de la bannière d'échec d'indexation, test d'architecture contre les littéraux de style.
- Architecture (ADR-010) : `lib/ui/`, règles de dépendance dans `CLAUDE.md` et `test/architecture/` (après validation).
- Textes en français (mot pour mot des maquettes) et en anglais dans les ARB.

**Exclusions.** Les lots 1 à 6 (MPL-044 à MPL-049) : refonte des écrans d'accès, de bibliothèque, de disques, de lecture, vues Albums, Artistes, Réglages ; repère de source sur les lignes réelles et `markIndex` en base ; Material You (`dynamic_color`) et réglage de thème ; icône d'application, écran de démarrage ; mini-lecteur ; recherche, playlists, favoris ; routeur ; fichiers golden ; nouvelle dépendance.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Fondations du design

  Scénario: Thème qui suit le système
    Soit TuneShell installé sur le Pixel
    Quand le téléphone passe du thème clair au thème sombre
    Alors l'application change de thème sans redémarrer
    Et les titres sont en Manrope et le texte en Inter

  Scénario: Navigation à quatre onglets
    Soit l'application ouverte sur le Pixel en portrait
    Quand l'utilisateur touche Albums, Artistes puis Réglages
    Alors chaque vue annonce qu'elle arrive bientôt
    Et un retour sur Pistes retrouve la liste à la même position

  Scénario: Rail en paysage
    Soit l'application en portrait avec une lecture en cours
    Quand le téléphone passe en paysage
    Alors la navigation devient un rail à gauche
    Et la lecture et l'onglet courant ne changent pas

  Scénario: Retour système
    Soit l'onglet Réglages affiché
    Quand l'utilisateur fait le geste Retour
    Alors la vue Pistes s'affiche
    Et un second Retour quitte l'application

  Scénario: Écrans existants inchangés
    Soit la build release installée par-dessus la précédente
    Quand l'utilisateur ouvre la bibliothèque, ajoute un dossier du SSD et lance une piste
    Alors la liste, les disques et la lecture fonctionnent comme avant
    Et la bannière d'échec d'indexation, quand elle apparaît, est dans le flux au-dessus de la liste

  Scénario: Composants dans tous leurs états
    Soit la page de démonstration en profile
    Quand on la parcourt en clair puis en sombre
    Alors chaque composant montre chacun de ses états
    Et chaque test de widget d'état est vert

  Scénario: Index alphabétique sur 5 000 éléments
    Soit une liste factice de 5 000 éléments
    Quand l'utilisateur appuie sur la poignée et glisse jusqu'à la lettre M
    Alors la liste se positionne en temps réel sur le premier élément en M
    Et les lettres sans élément sont grisées et sautées
    Et un défilement normal n'active jamais l'index

  Scénario: Index et geste Retour
    Soit l'index affiché au bord de l'écran sur le Pixel en navigation par gestes
    Quand l'utilisateur glisse depuis le bord hors de la poignée
    Alors le geste Retour d'Android s'exécute
    Et un glissé depuis la poignée ne le déclenche pas

  Scénario: Jetons uniquement
    Soit le code de lib/features et de lib/ui/widgets
    Quand le test d'architecture cherche un littéral de couleur, de rayon, d'espacement ou de taille de police
    Alors il n'en trouve aucun

  Scénario: Accessibilité des composants
    Soit chaque composant interactif
    Quand les tests de widgets mesurent sa zone tactile et ses libellés
    Alors la zone fait au moins 48 dp
    Et chaque bouton-icône a un libellé en français

  Scénario: Aucun réseau
    Soit la build release
    Quand on lit son manifeste et ses dépendances
    Alors la permission INTERNET et le paquet google_fonts sont absents
    Et les polices viennent de l'application
```

**Test appareil (Pixel, release).** Installer la build release par-dessus la précédente ; thème clair et sombre (réglage système) ; quatre onglets et retour ; paysage (rail) ; bibliothèque, ajout d'un dossier du SSD et lecture comme au `HOWTO.md` §12 (étapes 1 et 12) et §13 (étapes 1, 4 et 6). En profile (`flutter run --profile`, `HOWTO.md` §14 à écrire) : page de démonstration, index sur 5 000 éléments (fluidité, geste Retour, vibration), comparaison avec les captures du propriétaire.

**Fiches liées.** UC-004, FR-008, FR-009, FR-010, BR-007 ; ADR-010, ADR-011 (toutes `Active`, validées par le propriétaire le 2026-10-23). Utilise UC-001, FR-003, FR-004, BR-001, ADR-001, ADR-005 (`Active`). Source : `HANDOFF.md` du dossier de conception.

**À valider (PO).** Tous les points ci-dessous ont été validés par le propriétaire le 2026-10-23, sans modification.
- ADR-010 : `lib/ui/`, modification de `CLAUDE.md` (règle 3 élargie, règle `ui/`, exception `HapticFeedback`), pas de routeur, pas de paquet d'icônes, pas de golden, page de démonstration absente de la release, canal natif pour le geste Retour.
- ADR-011 : captures versionnées (quatre), marque, devenir de `ClaudeDesign/`, licence des ressources de marque.
- FR-009 : retour système sur Pistes avant de quitter, ouverture toujours sur Pistes.
- FR-008 : commentaires des jetons en anglais.
- BR-007 : espacements actuels remplacés par `TsSpace`, `SnackBar` permise pour les messages courts.
- Les écarts du dossier de conception avec le projet sont consignés dans ADR-011 (licence, moteur, base, `minSdk`, décisions ouvertes de `HANDOFF.md` §9).

#### Livraison — 2026-10-23
Statut : ✅ fait
Résumé : fondations du design en place : dossier de conception intégré (`docs/design/`, polices, jetons dans `lib/ui/theme/`), thème clair et sombre qui suit le système, coquille à quatre onglets (barre sous 600 dp, rail au-delà, état conservé à la rotation, barre de lecture dans la coquille), huit composants testés dans tous leurs états avec galerie en debug et profile, canal natif qui garde la poignée de l'index hors du geste Retour, écrans actuels portés sur les jetons, règles `lib/ui/` dans `CLAUDE.md` et `test/architecture/`. Aucune dépendance ajoutée.
Fiches touchées : UC-004, FR-008, FR-009, FR-010, BR-007, ADR-010, ADR-011 : as-built écrits, écarts consignés ; `CLAUDE.md` mis à jour (règles 3, 4, 6 et section Interface).
Vérification : `dart format --set-exit-if-changed lib test && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie (le dossier `ClaudeDesign/`, non suivi, est exclu : il faut le sortir de l'arbre pour lancer l'analyse à la racine), 385 tests passés ; `flutter gen-l10n` à jour ; `check-repo.sh` au vert ; Kotlin compilé ; `flutter build apk --release` → 79,7 Mo, 7 permissions comme avant, pas d'`INTERNET`.
Test appareil (Pixel, release) : partiel, 2026-10-23, Pixel 10 Pro, mené par Claude Code par adb. **Confirmation du propriétaire attendue (D14).** En release : lancement, thème clair, quatre onglets, messages « bientôt », Réglages sans galerie, lecture d'une piste avec la barre de lecture au-dessus de la navigation. En profile : galerie en clair conforme aux captures, liste de 5 000 lignes (poignée, colonne avec effet loupe, bulle, saut en temps réel, disparition après le lâcher, grille de lettres avec Q, X et Y grisés), geste Retour exclu sur la poignée seulement. **Non testé** : thème sombre sur appareil, paysage et rail, geste Retour entre onglets, vibration, TalkBack, texte à 200 %, fluidité (`gfxinfo` ne compte pas les images de Flutter), côté gauche, rotation avec l'index.
Revue QA : ✅ (1 tour, sous-agent à contexte neuf ; aucun bloquant). Majeurs corrigés : tests de FR-008 (contrastes validés, thème système, polices), état dans le libellé des lignes, hauteur de ligne variable au-delà de 1,3 fois le texte, rectangle d'exclusion qui suit la rotation, garde `mounted` de la grille. Mineurs corrigés : bulle qui recouvrait les lettres (vu sur le Pixel), fermeture de bannière sans libellé refusée, 4 mises à jour par seconde au plus pour la progression, animations réduites, règle `services.dart` de `ui/` testée, `SafeArea` du rail, arguments du canal natif protégés. Restants consignés dans les As-built : fondu de la colonne et bulle en goutte non faits, trous du test « jetons uniquement », rectangle d'exclusion à fusionner quand plusieurs index vivront ensemble (MPL-045, MPL-048). Non vérifié : tout ce qui exige TalkBack ou l'appareil.
Description de PR : titre `feat(ui): add the design foundations: theme, navigation and components (MPL-016)`. What: the Claude Design handoff enters the repository (specification, mock-up sources, four reduced captures, six OFL fonts); TuneShell tokens and light/dark themes that follow the system; four-tab shell with a bottom bar under 600 dp and a rail beyond, keeping each view's state on rotation, with the player bar in the shell; eight reusable components (ArtworkTile, SourceMark, TrackTile, StatusBanner, ProgressBanner, DiskCard, JumpToCurrentFab, AlphabetScroller) with a debug and profile gallery; a native channel that keeps the index handle out of the Back gesture; the current screens moved to the tokens with persistent states in the flow; `lib/ui/` rules in CLAUDE.md and the architecture tests, plus a no-literal style test; backlog MPL-044 to MPL-049 for the next design lots. Why: the owner chose to build the design lot by lot (lot 0 first), and the existing screens must keep working while the new ones arrive (ADR-010, ADR-011). How tested: format, analyses and 385 unit and widget tests green; release APK built (79.7 MB, no INTERNET); one review round without blocker; device: Pixel 10 Pro through adb in release and profile (see delivery block), owner confirmation pending. Known gaps: dark theme, landscape, TalkBack and fluidity not tested on the device; column fade-in and teardrop bubble of the index not done; the style test misses some literals; the gesture-exclusion rectangle is last-writer-wins; `playerStateProvider` now subscribes before it reads the state (out of scope, found by the page tests).
Décisions prises en route : `playerStateProvider` corrigé (hors périmètre, trouvé par les tests de page) ; barre de lecture montée dans la coquille ; jetons `coverDetail`, `bannerMin` et `fixedRowMaxTextScale` ajoutés ; captures versionnées en JPEG ; galerie ouverte depuis Réglages en debug et profile ; courbe de l'effet loupe ajustée sur les valeurs de Design.
À valider (PO) : écarts du dossier de conception consignés dans les As-built de FR-010 (fondu, bulle, échelle de texte) et BR-007 (test des jetons) ; sortir `ClaudeDesign/` de l'arbre de travail (il gêne `flutter analyze`) ; passer le ticket à « Terminé » après le test sur le Pixel (`HOWTO.md` §14, avec une build profile pour les étapes 7 à 11).

### MPL-057
**Description.** La notification de lecture et l'écran verrouillé n'affichent que le nom du fichier : `dumpsys media_session` montre le titre « nom-du-fichier.mp3 » et aucun artiste, alors que le mini-lecteur de l'application montre les bonnes étiquettes. `describe` de la session média lit `libraryTrackIndexProvider` par un `read` ponctuel : la carte dépend d'un flux que personne n'écoute, et le gestionnaire ne recompose jamais l'élément quand la bibliothèque arrive. Ajouter ensuite la pochette (FR-005 la plaçait hors périmètre).

**Inclus.** Titre, artiste et album dans la session média (FR-005.2) ; réaffichage de la piste courante quand la bibliothèque change ; pochette de la piste dans la notification et sur l'écran verrouillé (`artUri`), absente sans erreur quand la piste n'en a pas.

**Exclusions.** Touches média sans effet sur un processus de longue durée (non reproduit, à investiguer à part) ; Android Auto et navigation dans la bibliothèque depuis le système (MPL-005).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Détails de la piste dans la session média

  Scénario: Titre, artiste et album
    Soit une piste lue dont les étiquettes sont connues
    Quand l'utilisateur ouvre la notification
    Alors elle montre le titre, l'artiste et l'album, pas le nom du fichier

  Scénario: Étiquettes lues après le démarrage
    Soit une piste en lecture avant que la bibliothèque soit chargée
    Quand la bibliothèque devient disponible
    Alors la notification passe du nom du fichier au titre et à l'artiste

  Scénario: Pochette
    Soit une piste avec une pochette stockée
    Quand la notification est affichée
    Alors la pochette de la piste y figure

  Scénario: Piste sans pochette
    Soit une piste sans pochette
    Quand la notification est affichée
    Alors elle s'affiche sans image et sans erreur
```

**Fiches liées.** FR-005 (`Active` : exigence 2 ; la pochette étend la fiche, voir « À valider »), FR-007 (pochettes stockées), FR-016.

**À valider (PO).**
- La pochette dans la notification étend FR-005, qui la plaçait hors périmètre (« Pochettes dans la notification (MPL-037) ») : plan approuvé par le propriétaire le 2026-10-27 ; la fiche n'est complétée que dans son as-built.

#### Livraison — 2026-10-27
Statut : ⚠️ partiel (test sur le Pixel non fait, D14)
Résumé : la notification et l'écran verrouillé montrent titre, artiste, album et pochette. Cause du bug : la carte des pistes de la session média n'était lue que ponctuellement, sans abonnement au flux de la base, donc toujours vide ; le gestionnaire ne recomposait pas non plus l'élément quand les étiquettes arrivaient. La session écoute maintenant `trackIndexProvider` en permanence (`keepSessionInformed`) et `PlayerAudioHandler.refreshItem()` recompose la piste courante ; la pochette passe par `artUri` (`file:`, réduite à 512 px).
Fiches touchées : FR-005 (as-built, extension pochette validée par le propriétaire le 2026-10-27, règles 1 à 11 inchangées) ; ADR-015 (note) ; HOWTO §12 (étape 13).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 800 tests (avec Flutter 3.47.8 installé sur le Mac, l'épingle 3.47.7 restant inchangée) ; `check-repo.sh` et `markdownlint` au vert. Le test de câblage échoue quand l'écouteur est retiré (essai de mutation).
Test appareil (Pixel, release) : non testé. Procédure : HOWTO §12, étape 13.
Revue QA : ⚠️ — un tour (sous-agent à contexte neuf). Corrigés : câblage extrait et testé, réduction de la pochette, ADR-015, balise `@implements`, test de caractérisation retiré. Restent : coût de la carte (deux reconstructions par seconde au plus pendant l'indexation, y compris en arrière-plan) et taille réelle des pochettes à regarder sur le Pixel ; erreur de canal du dossier des pochettes avalée sans journal ; pas de test « la piste a changé pendant le réaffichage ». Non vérifié : tout ce qui demande l'appareil (rendu de la notification et de l'écran verrouillé, `dumpsys media_session`).
Description de PR : fix(playback): show tags and artwork in the media notification (MPL-057) ; what: the system media session listens to the track index and shows the current track again when the library changes, titles and artists no longer stay the file name, the artwork is shown through artUri (file scheme, downscaled to 512 px); why: the notification showed only the file name because the index was read once and never subscribed; tested: 800 unit and widget tests, device protocol (HOWTO section 12, step 13) not run; limits: the artwork folder is read once at startup, the index is rebuilt at most twice a second while indexing.
Décisions prises en route : index throttlé de l'interface réutilisé pour la session (le `libraryTrackIndexProvider` non limité est supprimé) ; pochette réduite à 512 px.
À valider (PO) : l'extension de FR-005 par la pochette (validée avec le plan du 2026-10-27).

### MPL-055
**Description.** Une recherche dans chacune des vues Pistes, Albums et Artistes : la loupe de l'en-tête ouvre un champ de texte, la liste se réduit à chaque frappe aux lignes qui correspondent, sans tenir compte de la casse ni des accents. Recommandation du cadrage : un **filtre en mémoire par vue** (les listes sont déjà chargées, plus de 7 500 pistes tiennent dans une image), sans FTS5 ni schéma, plutôt qu'une recherche globale ; la file d'un résultat touché est les résultats affichés. La conception ne montre pas d'écran de recherche : l'interface est une proposition à valider.

**Inclus.**
- Champ de recherche dans les trois vues, à la place de la loupe grisée de Pistes (FR-027).
- Correspondance : titre, artiste, artiste de l'album, album pour les pistes ; titre et artiste pour les albums ; nom pour les artistes ; tous les mots, sans casse ni accents (BR-011).
- Résultats en direct, ligne de compte « N résultats », index masqué, état « aucun résultat » avec « Effacer la recherche » ; Retour ferme la recherche ; requête gardée entre onglets (FR-027).
- Toucher une piste trouvée : file = les résultats, provenance « Recherche · … » (FR-027, FR-018).
- `SearchField` dans `ui/widgets/`, modèle de recherche pur dans `features/library/`, `foldText` partagé avec le tri (ADR-018).
- Textes en français et en anglais dans les ARB ; clair et sombre ; HOWTO §20 à écrire à la livraison.

**Exclusions.** Résultats mélangés pistes, albums et artistes sur un écran ; genre, année, dossier, chemin ; historique, suggestions, recherche vocale ; filtres et autres tris ; recherche dans la file ou dans un détail ; surlignage ; FTS5 et tout changement de schéma ; désactiver un disque (MPL-056).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Recherche dans les listes

  Scénario: Ouvrir la recherche dans Pistes
    Soit l'onglet Pistes avec une bibliothèque
    Quand l'utilisateur touche la loupe
    Alors le titre est remplacé par un champ de texte avec le focus et le clavier
    Et la loupe n'est plus un bouton désactivé

  Scénario: Résultats en direct sans casse ni accents
    Soit une piste "Écris-moi"
    Quand l'utilisateur tape "ECRIS"
    Alors la liste ne montre que les pistes qui correspondent, dont "Écris-moi"
    Et la ligne de compte dit "N résultats"

  Scénario: Plusieurs mots dans n'importe quel ordre
    Soit une piste d'artiste "Hahn" dans l'album "Bach"
    Quand l'utilisateur tape "bach hahn"
    Alors la piste est trouvée

  Scénario: Artiste, artiste de l'album et album
    Soit une piste dont seul l'album contient "Record"
    Quand l'utilisateur tape "record"
    Alors la piste est trouvée

  Scénario: Texte de remplacement non cherché
    Soit des pistes sans étiquette d'artiste
    Quand l'utilisateur tape "inconnu"
    Alors ces pistes ne sont pas trouvées pour ce motif

  Scénario: Albums et artistes
    Soit l'onglet Albums ou Artistes
    Quand l'utilisateur tape une partie d'un titre d'album, d'un artiste ou d'un nom
    Alors la grille ou la liste se réduit aux albums ou aux artistes qui correspondent

  Scénario: Aucun résultat
    Quand l'utilisateur tape une requête qui ne correspond à rien
    Alors "Aucun résultat pour « … »" s'affiche avec "Effacer la recherche"
    Et toucher "Effacer la recherche" rend la liste complète

  Scénario: Toucher une piste trouvée
    Soit trois résultats
    Quand l'utilisateur touche le deuxième
    Alors il se lance et la file est les trois résultats dans leur ordre
    Et la provenance de la file est "Recherche · …"

  Scénario: Piste d'un disque absent
    Soit un résultat sur un disque absent
    Alors la ligne est grisée comme dans la liste
    Et la toucher explique ce qu'il faut brancher

  Scénario: Retour ferme la recherche
    Soit une recherche ouverte avec des résultats
    Quand l'utilisateur fait Retour
    Alors la recherche se ferme et la liste complète revient
    Et un second Retour fait le Retour habituel

  Scénario: Détail ouvert depuis un résultat
    Soit une recherche d'albums et un album touché
    Quand l'utilisateur revient du détail
    Alors la recherche et ses résultats sont intacts

  Scénario: Requête gardée entre onglets
    Soit une recherche ouverte dans Pistes
    Quand l'utilisateur passe à Albums puis revient à Pistes
    Alors la requête de Pistes est la même

  Scénario: Bibliothèque vide
    Soit une bibliothèque sans piste
    Alors la loupe est désactivée

  Scénario: Fluidité
    Soit 7 500 pistes
    Quand l'utilisateur tape dans le champ
    Alors l'écran reste à 60 images par seconde (profile, Pixel)

  Scénario: Accessibilité
    Soit TalkBack
    Alors le champ se lit "Rechercher une piste"
    Et le nombre de résultats est annoncé après la dernière frappe
```

**Test appareil (Pixel, release).** Bibliothèque réelle : taper dans les trois vues (accents, plusieurs mots, aucun résultat), toucher un résultat, Retour à chaque étape, changement d'onglet, disque absent, fluidité à la frappe ; protocole en HOWTO §20. TalkBack et texte à 200 % : MPL-049.

**Fiches liées.** UC-010, BR-011, FR-027, ADR-018 (`Active`, validées par le propriétaire le 2026-10-28). Utilise UC-005, UC-008, FR-009, FR-010, FR-011, FR-013, FR-018, FR-020, FR-021, FR-022, BR-007, BR-008, BR-010, ADR-010, ADR-013, ADR-015, ADR-016 (`Active`). Complétées à la livraison sans changer leurs règles : FR-011 (exigence 1), FR-013, FR-020, FR-021, FR-018, FR-009.

**À valider (PO).**
- Pas de maquette de la conception (HANDOFF §8) : interface proposée dans FR-027 ; option : demander un écran à Claude Design avant le code.
- Filtre en mémoire par vue, sans FTS5 ni schéma (ADR-018) ; limite à 50 000 pistes.
- La file d'un résultat touché est les résultats affichés ; provenance « Recherche · … » (FR-027.5).
- Portée par vue, tous les mots, « Artiste inconnu » non cherché, pas de pertinence (BR-011).
- Requête gardée entre onglets, pas entre lancements ; index masqué pendant la recherche ; loupe désactivée sans bibliothèque (FR-027).

#### Livraison — 2026-10-28
Statut : ⚠️ partiel (test sur le Pixel non fait, D14)
Résumé : la loupe ouvre un champ de recherche dans Pistes, Albums et Artistes ; filtre en mémoire sans casse ni accents, tous les mots, une recherche par vue gardée entre onglets et détails, « N résultats », index masqué, « Aucun résultat » avec « Effacer la recherche », Retour qui ferme la recherche, file = résultats et provenance « Recherche · … ». `SearchField` est dans `ui/widgets/`.
Fiches touchées : UC-010, BR-011, FR-027, ADR-018 (inchangées sauf as-built de FR-027) ; as-built ajouté à FR-009, FR-011, FR-020, FR-021, ADR-016 ; HOWTO §20.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert (Flutter 3.47.8 installé, épingle 3.47.7 inchangée), `check-repo.sh` et `markdownlint` au vert.
Test appareil (Pixel, release) : non testé. Procédure : HOWTO §20 (fluidité à plus de 7 500 pistes, clavier, Retour, TalkBack).
Revue QA : ⚠️ — un tour (sous-agent à contexte neuf), aucun bloquant. Corrigés : index de pistes construit seulement quand la recherche est ouverte, index d'albums et d'artistes reconstruits seulement quand les groupes changent, provenance sans requête vide, tests de file (deuxième résultat) et d'annonce. Tests ajoutés ensuite : loupe grisée avec une bibliothèque vide, piste d'un disque absent dans les résultats. Restent : une bibliothèque qui se vide avec la recherche ouverte laisse une recherche invisible que le premier Retour ferme ; le libellé de tri n'est pas lu par TalkBack pendant une recherche. Non vérifié : tout ce qui demande l'appareil (coût réel de l'index, clavier, focus, `maybePop` avec le vrai Retour Android).
Description de PR : feat(library): add search to the Tracks, Albums and Artists views (MPL-055) ; what: a search field replaces the title in the three views, in-memory filter without case or accents on all words, one search per view kept across tabs and details, result count, no-results state, Back closes the search, queue of a touched result is the results with origin "Search · …"; why: owner request after the MPL-048 test; tested: 848 unit and widget tests, device protocol (HOWTO section 20) not run; limits: performance on 7,500+ tracks not measured; the branch also carries the CLAUDE.md rule on PRs opened by Claude.
Décisions prises en route : `HomeShell` envoie le Retour par `maybePop` pour que la vue de l'onglet garde la recherche ; le saut « piste en cours » reste actif dans les résultats.
À valider (PO) : interface de recherche (aucune maquette, FR-027) ; comportement de la bibliothèque qui se vide avec la recherche ouverte.

### MPL-051
**Description.** Donner à l'onglet Réglages son contenu (écran 8e du lot 5 de la conception, `docs/design/HANDOFF.md`), avec les réglages qui fonctionnent, retenus d'un lancement à l'autre ; y ranger les pastilles « Dossiers » et « Disques » de l'onglet Pistes ; remplacer « Actualiser » par le tirer-pour-actualiser (décisions du propriétaire du 2026-10-24) ; dire ce qu'est l'application (version, licence, données). Cadrage du 2026-10-25. « Reprendre là où j'en étais » (MPL-053) et « Ignorer les fichiers courts » (MPL-054) de la maquette sont absents tant qu'ils ne sont pas faits.

**Inclus.**
- Stockage des réglages : table `app_settings` dans la base, schéma v4 et sa migration testée, domaine `AppSettings` et port, lecture avant le premier écran (FR-023, ADR-017).
- Écran Réglages dans l'onglet (navigateur d'onglet, Retour du système) : sections Bibliothèque, Apparence, Lecture, À propos ; lignes de navigation, interrupteurs, bouton segmenté ; galerie de composants en debug et profile (FR-023).
- Apparence : thème Système / Clair / Sombre, couleurs du fond d'écran par `dynamic_color` (grisées avant Android 12), index à gauche pour Pistes, Albums et Artistes (FR-024).
- Bibliothèque : « Dossiers de musique » (choix des dossiers en page poussée), « Disques amovibles » (écran des disques, badge « N absent »), « Actualiser maintenant », « Actualiser au démarrage » ; tirer-pour-actualiser sur Pistes, Albums et Artistes ; l'en-tête de Pistes ne garde que le titre et la loupe, le bandeau « Voir » reste (FR-025).
- Lecture : « Pause si le casque est débranché » (BR-005 règle 5 devient réglable) (FR-025).
- À propos (version testée contre `pubspec.yaml`, licence, licences de tiers, adresse du code), Confidentialité (FR-026).
- Textes en français (mot pour mot des maquettes) et en anglais dans les ARB ; clair et sombre ; HOWTO §19 à écrire à la livraison.

**Exclusions.** « Reprendre là où j'en étais » (MPL-053), « Ignorer les fichiers courts » (MPL-054), recherche (MPL-055), désactiver un disque (MPL-056), écran des disques refait et détection du branchement en direct (MPL-046), panneau lecteur permanent (MPL-052), lien web ouvrable, langue de l'interface, import et export des réglages, essais TalkBack et texte à 200 % (MPL-049).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Réglages

  Scénario: Écran Réglages
    Soit l'application lancée
    Quand l'utilisateur ouvre l'onglet Réglages
    Alors il voit les sections "Bibliothèque", "Apparence", "Lecture" et "À propos"
    Et "Reprendre là où j'en étais" et "Ignorer les fichiers courts" n'y sont pas

  Scénario: Valeurs par défaut
    Soit une première installation
    Quand l'utilisateur ouvre Réglages
    Alors le thème est "Système", les couleurs du fond d'écran et l'index à gauche sont éteints
    Et "Pause si le casque est débranché" et "Actualiser au démarrage" sont allumés

  Scénario: Thème sombre retenu
    Soit le téléphone en thème clair
    Quand l'utilisateur choisit "Sombre" puis relance l'application
    Alors l'application s'ouvre en sombre, sans passer un instant par le clair

  Scénario: Thème qui suit le système
    Soit le réglage "Système"
    Quand le téléphone passe du clair au sombre
    Alors l'application change aussitôt

  Scénario: Couleurs du fond d'écran
    Soit Android 12 ou plus
    Quand l'utilisateur allume "Couleurs du fond d'écran"
    Alors les couleurs de l'application suivent celles du fond d'écran
    Et les repères de source gardent leurs couleurs

  Scénario: Couleurs dynamiques absentes
    Soit Android 11
    Quand l'utilisateur ouvre Réglages
    Alors la ligne "Couleurs du fond d'écran" est grisée et dit "Android 12 ou plus"

  Scénario: Index à gauche
    Soit les listes Pistes, Albums et Artistes de plus de 100 éléments
    Quand l'utilisateur allume "Index alphabétique à gauche"
    Alors la poignée et la colonne sont à gauche dans les trois vues
    Et le geste Retour reste exclu sur la poignée de gauche seulement

  Scénario: Dossiers de musique
    Soit l'onglet Réglages
    Quand l'utilisateur touche "Dossiers de musique", change la case d'un dossier et valide
    Alors la page se ferme sur Réglages et la bibliothèque se réindexe
    Et le geste Retour depuis la page ramène à Réglages sans rien changer

  Scénario: Dossiers sans accès
    Soit l'accès aux fichiers audio du téléphone refusé
    Quand l'utilisateur touche "Dossiers de musique"
    Alors l'explication d'accès s'affiche

  Scénario: Disques amovibles
    Soit un disque absent
    Quand l'utilisateur ouvre Réglages
    Alors la ligne "Disques amovibles" dit le nom du disque et "non connecté" avec un badge "1 absent"
    Et la toucher ouvre l'écran des disques dans l'onglet

  Scénario: Pistes sans pastilles
    Soit l'onglet Pistes
    Quand il s'affiche
    Alors l'en-tête ne montre que le titre et la loupe grisée
    Et le bandeau "Voir" d'un disque absent ouvre toujours l'écran des disques

  Scénario: Tirer pour actualiser
    Soit un nouveau fichier audio ajouté au téléphone
    Quand l'utilisateur tire la liste des pistes vers le bas
    Alors la bibliothèque se réindexe et le fichier apparaît
    Et un second geste pendant l'indexation ne relance rien

  Scénario: Actualiser maintenant
    Soit l'onglet Réglages
    Quand l'utilisateur touche "Actualiser maintenant"
    Alors la bibliothèque se réindexe, la ligne est grisée pendant l'indexation

  Scénario: Pas d'actualisation au démarrage
    Soit "Actualiser au démarrage" éteint et un nouveau fichier ajouté
    Quand l'utilisateur relance l'application
    Alors le fichier n'est pas encore dans la liste
    Et il y est après "Actualiser maintenant"

  Scénario: Casque débranché
    Soit une musique dans un casque et "Pause si le casque est débranché" allumé
    Quand le casque est débranché
    Alors la lecture se met en pause

  Scénario: Casque débranché sans pause
    Soit "Pause si le casque est débranché" éteint
    Quand le casque est débranché
    Alors la lecture continue

  Scénario: Réglages retenus
    Soit des réglages changés
    Quand Android arrête l'application puis qu'elle est relancée
    Alors les réglages sont ceux qui avaient été choisis

  Scénario: Valeur abîmée
    Soit une valeur de réglage illisible dans la base
    Quand l'application démarre
    Alors la valeur par défaut s'applique sans message

  Scénario: À propos
    Soit l'onglet Réglages
    Quand l'utilisateur touche "TuneShell 0.1.0"
    Alors il voit la version, "GPL-3.0-or-later", "© 2026 Eloi BERTIN" et l'adresse du code source
    Et "Licences" ouvre la liste des licences, polices et paquets compris

  Scénario: Confidentialité
    Soit l'onglet Réglages
    Quand l'utilisateur touche "Confidentialité"
    Alors il lit qu'aucune donnée n'est collectée, qu'il n'y a ni compte ni réseau, et ce que l'application garde

  Scénario: Retour dans l'onglet
    Soit la page "Disques amovibles" ouverte depuis Réglages
    Quand l'utilisateur fait le geste Retour deux fois
    Alors il revient sur Réglages puis sur Pistes

  Scénario: Version juste
    Soit le fichier pubspec.yaml
    Quand les tests tournent
    Alors la version affichée est celle du pubspec
```

**Test appareil (Pixel, release).** Thèmes (clair, sombre, système en direct) et couleurs dynamiques sur l'Android 17 du Pixel ; relance après arrêt par le système ; index à gauche et geste Retour au bord gauche ; choix des dossiers depuis Réglages avec le SSD branché ; tirer-pour-actualiser avec un fichier ajouté ; casque filaire et Bluetooth débranchés avec le réglage allumé puis éteint ; migration de la base v3 vers v4 en installant par-dessus l'ancienne ; fluidité de l'ouverture au démarrage. HOWTO §19 à écrire à la livraison. Les essais TalkBack et 200 % sont reportés à MPL-049.

**Fiches liées.** UC-009, FR-023, FR-024, FR-025, FR-026 ; ADR-017 (toutes `Active`, validées par le propriétaire le 2026-10-25, `dynamic_color` 2.1.0 compris). Utilise UC-003, UC-004, FR-003, FR-006, FR-008, FR-009, FR-010, FR-011, FR-013, FR-014, FR-015, FR-020, FR-021, BR-005, BR-007, BR-008 et ADR-004, ADR-010, ADR-016 (`Active`). Complétées à la livraison sans changer leurs règles : FR-008 (réglages livrés), FR-009 (Réglages), FR-011 (pastilles), FR-003 (démarrage), BR-005 (règle 5), FR-013 (côté gauche).

**À valider (PO).**
- Nouvelle dépendance `dynamic_color` (D30) (FR-024, ADR-017) : **1.9.0 et non 2.1.0** (la 2.1.0 vise `material_ui`, incompatible avec le Material du SDK utilisé ; écart noté dans l'as-built de ADR-017).
- Stockage dans la base (schéma v4) et lecture avant le premier écran (ADR-017).
- Choix des dossiers en page poussée depuis Réglages, qui supprime la branche « annulable » du contrôleur (refonte d'un écran de MPL-044) (ADR-017).
- Trois écarts à des fiches `Active`, par décision du propriétaire ou par réglage : pastilles de Pistes (FR-011.2), indexation au démarrage (FR-003.7), pause au débranchement (BR-005 règle 5) (FR-025).
- Adresse du code source en texte, sans lien ; page Confidentialité écrite par moi (FR-026).
- Réglages retirés de l'écran tant qu'ils n'ont pas d'effet ; largeur de 600 dp ; « Actualiser maintenant » et ses textes (FR-023, FR-025).
- Licence des ressources de marque : toujours à trancher avant publication (ADR-011).

#### Livraison — 2026-10-25
Statut : ⚠️ partiel (test du propriétaire fait le 2026-10-27 : une anomalie, étape 11 ; deux limites connues ci-dessous)
Résumé : l'écran Réglages à quatre sections remplace l'onglet provisoire. Les réglages sont stockés dans la base (schéma v4) et lus avant le premier écran ; thème Système / Clair / Sombre, couleurs du fond d'écran (`dynamic_color` 1.9.0), index à gauche, pause au débranchement, actualisation au démarrage ; « Dossiers » (en page poussée) et « Disques » quittent les pastilles de Pistes, « Actualiser » devient un tirer-pour-actualiser ; À propos, licences, Confidentialité.
Fiches touchées : UC-009, FR-023 à FR-026, ADR-017 (as-built écrits) ; FR-003, FR-008, FR-009, FR-011, FR-013, BR-005 (as-built complétés) ; `docs/dependency-exceptions.md` (ligne `dynamic_color`) ; HOWTO §19.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 793 tests ; `.github/scripts/check-repo.sh` et `markdownlint-cli2` au vert.
Test appareil (Pixel, release) : non testé. Le Pixel était verrouillé ; seuls l'installation de la build release et son démarrage sans plantage ont été constatés. Procédure : HOWTO §19 (15 étapes ; TalkBack et texte à 200 % reportés à MPL-049).
Revue QA : ⚠️ — un tour (sous-agent à contexte neuf ; stockage et migration touchés, donc une session séparée `>>> REVUE` est possible). Corrigés : retour sur Pistes quand les écrans de premier lancement prennent la fenêtre, ligne « Dossiers » grisée pendant l'indexation et sous-titre qui suit l'état de la bibliothèque, couleurs du fond d'écran lues avant le premier cadre, bouton segmenté de 48 dp, puce « maintenir la musique écran éteint » dans Confidentialité, clés ARB inutilisées retirées, ligne `dynamic_color` dans les dérogations. Limite connue : une première indexation interrompue n'est pas reprise avant le prochain lancement. Non vérifié : tout ce qui demande l'appareil (couleurs dynamiques réelles, geste Retour, relance après arrêt par le système), l'interrogation de la base v3 réelle du Pixel après migration.
Retour du propriétaire après son test sur le Pixel (2026-10-27) : tous les points du protocole sont OK sauf l'étape 11 : « Pause si le casque est débranché » éteint, la lecture se met quand même en pause, avec le casque filaire comme en Bluetooth (BR-005 règle 5, FR-025.7). Le code du contrôleur ne met en pause qu'à trois endroits (refus de focus, perte de focus, débranchement) et l'événement de débranchement est ignoré quand le réglage est éteint : la pause vient donc probablement d'une perte de focus signalée par Android au débranchement, ou du moteur ; à confirmer par `adb logcat` et `dumpsys audio` pendant l'essai (téléphone relié par adb en Wi-Fi). Clarification du propriétaire : le réglage agit sur le débranchement et la déconnexion, pas sur la détection de port des écouteurs ; ce n'est pas un défaut, le sous-titre est précisé (FR et EN) et le ticket repasse « À tester ».
Constat du propriétaire, hors périmètre : impossible de retirer un dossier d'un disque amovible quand celui-ci n'est pas connecté (le retrait relance un parcours des dossiers restants, FR-006.2) ; ajouté à MPL-056.
Description de PR : feat(ui): add the Settings screen and the stored settings (MPL-051) ; what: four-section Settings, settings stored in the database (schema v4) and read before the first frame, theme, wallpaper colours, left index, pause on unplug, refresh at start, folders as a pushed page, pull to refresh on the lists, About, licences, Privacy; why: design lot 5, the Settings screen; tested: 793 unit and widget tests, release build installed and started on the Pixel, device protocol HOWTO section 19 not run; limits: dynamic_color 1.9.0 rather than 2.1.0 (2.1.0 targets material_ui), an interrupted first index resumes at the next launch, TalkBack and 200 % text deferred to MPL-049.
Décisions prises en route : `dynamic_color` 1.9.0 au lieu de 2.1.0 ; `appVersion` sous `lib/domain/settings/` ; schémas dynamiques lus avant `runApp` ; choix des dossiers en page poussée.
À valider (PO) : celles du ticket (dont `dynamic_color` 1.9.0).

### MPL-048
**Description.** Faire des onglets Albums et Artistes de vraies vues, selon le lot 5 de la conception Claude Design (`docs/design/HANDOFF.md`, écran 8, états 8a à 8d) : une grille d'albums, une liste d'artistes regroupés par artiste de l'album, leurs détails dans l'onglet, l'index alphabétique, et la possibilité de lire ou d'ajouter à la file un album ou un artiste en entier. Cadrage du 2026-10-23. Le lot 5 de Design est découpé (choix du propriétaire) : Réglages dans MPL-051, panneau lecteur permanent dans MPL-052, « Reprendre » dans MPL-053 et fichiers courts dans MPL-054.

**Inclus.**
- Regroupement en albums et artistes, pur et testé d'abord : clé sans casse ni accents, « Artiste inconnu » et « Album inconnu », plusieurs sources, ordre, année, pochette, disponibilité (BR-010, ADR-016).
- Vue Albums : grille, ligne de compte, libellé de tri, repères de source, albums indisponibles grisés, index alphabétique, états chargement et vide (FR-020).
- Détail d'un album dans l'onglet, pistes groupées par disque, piste en cours, pistes indisponibles (FR-020).
- Vue Artistes : liste avec avatars à initiale, intercalaires, index alphabétique, artistes indisponibles grisés (FR-021) ; détail avec albums en carrousel et pistes (FR-021).
- Lire, Aléatoire, Tout lire, toucher une piste, appui long « Lire ensuite » et « Ajouter à la file » pour un album ou un artiste ; provenance de la file « Album · … » et « Artiste · … » (FR-022, BR-009).
- Navigateur imbriqué par onglet avec le geste Retour du système ; table des rectangles d'exclusion du geste Retour (ADR-016).
- Textes en français et en anglais dans les ARB ; clair, sombre, portrait et paysage (sans panneau) ; HOWTO §18 à écrire à la livraison.

**Exclusions.** Réglages et leur stockage, thème, Material You, côté gauche de l'index (MPL-051) ; panneau lecteur permanent (MPL-052) ; « Reprendre » (MPL-053) ; fichiers courts (MPL-054) ; recherche, autres tris, filtres, playlists, favoris ; image d'artiste ; rattachement des compilations sans artiste d'album ; retrait d'un album de la bibliothèque ; modification des étiquettes.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Albums et artistes selon le design

  Scénario: Grille d'albums
    Soit une bibliothèque de plusieurs albums
    Quand l'utilisateur ouvre l'onglet Albums
    Alors une grille de pochettes s'affiche, deux colonnes en portrait
    Et la ligne dit "{n} albums" avec le tri "Album A→Z"
    Et chaque carte dit son nombre de pistes

  Scénario: Regroupement par artiste de l'album
    Soit des pistes avec un artiste d'album et d'autres sans
    Quand l'onglet Albums s'affiche
    Alors le regroupement suit l'artiste de l'album, à défaut l'artiste de la piste
    Et les pistes sans étiquettes sont sous "Artiste inconnu" et "Album inconnu"

  Scénario: Album réparti sur deux sources
    Soit un album dont des pistes sont sur le téléphone et d'autres sur un disque
    Quand l'utilisateur regarde la grille
    Alors une seule carte porte les repères des deux sources

  Scénario: Album indisponible
    Soit un album dont tous les disques sont absents
    Quand la grille s'affiche
    Alors la carte est grisée avec l'icône de prise et un libellé TalkBack "indisponible"
    Et la toucher ouvre quand même le détail

  Scénario: Détail d'un album
    Soit la grille d'albums
    Quand l'utilisateur touche un album de deux disques
    Alors le détail s'ouvre dans l'onglet, navigation et mini-lecteur visibles
    Et les pistes sont sous "Disque 1" et "Disque 2", la piste en cours marquée

  Scénario: Retour au même endroit
    Soit un détail d'album ouvert depuis le milieu de la grille
    Quand l'utilisateur fait le geste Retour
    Alors la grille réapparaît au même endroit
    Et un second Retour ramène sur l'onglet Pistes

  Scénario: Pistes d'un album dans l'ordre disque puis piste
    Soit un album de deux disques dont les pistes sont indexées dans le désordre
    Quand l'utilisateur ouvre le détail, touche "Lire", puis ajoute l'album à la file
    Alors le détail, la file et l'ajout suivent l'ordre du disque 1 puis du disque 2, piste par piste
    Et une piste sans numéro vient après les numérotées de son disque

  Scénario: Lire un album
    Soit le détail d'un album
    Quand l'utilisateur touche "Lire"
    Alors la file est l'album dans l'ordre et la lecture démarre sur la première piste
    Et le lecteur dit "Lecture depuis Album · {titre}"

  Scénario: Aléatoire
    Soit le détail d'un artiste
    Quand l'utilisateur touche "Aléatoire"
    Alors le mode aléatoire est actif, la file est l'artiste et la lecture démarre
    Et le bouton aléatoire du lecteur le montre

  Scénario: Toucher une piste du détail
    Soit le détail d'un album
    Quand l'utilisateur touche la 3e piste
    Alors la lecture démarre sur elle avec l'album pour file

  Scénario: Piste indisponible dans un détail
    Soit une piste d'un disque absent dans un détail
    Quand l'utilisateur la touche
    Alors un message dit "Branche {disque} pour lire cette piste" et rien ne se lance

  Scénario: Liste d'artistes
    Soit des artistes
    Quand l'utilisateur ouvre l'onglet Artistes
    Alors la liste montre un avatar à initiale, "{n} albums · {n} pistes", des intercalaires de lettres
    Et "Artiste inconnu" est sous "#"

  Scénario: Détail d'un artiste
    Soit la liste d'artistes
    Quand l'utilisateur touche un artiste
    Alors le détail montre "{n} albums · {n} pistes · {durée}", "Tout lire", "Aléatoire"
    Et les albums en carrousel puis les pistes

  Scénario: De l'artiste à l'album
    Soit le détail d'un artiste
    Quand l'utilisateur touche un album du carrousel
    Alors le détail de l'album s'ouvre et le retour ramène à l'artiste

  Scénario: Index alphabétique
    Soit plus de 100 albums
    Quand l'utilisateur glisse depuis la poignée jusqu'à la lettre M
    Alors la grille se place sur les albums dont le titre commence par M en temps réel
    Et le geste Retour reste exclu sur la poignée de la vue au premier plan seulement

  Scénario: Ajouter un album à la file
    Soit une piste en lecture
    Quand l'utilisateur fait un appui long sur un album et choisit "Ajouter à la file"
    Alors toutes les pistes de l'album sont à la fin de la file dans l'ordre
    Et un message le confirme

  Scénario: Lire un album ensuite
    Soit une piste en lecture
    Quand l'utilisateur choisit "Lire ensuite" sur un album
    Alors les pistes de l'album suivent la piste en cours dans l'ordre de l'album

  Scénario: Bibliothèque vide
    Soit une bibliothèque sans piste
    Quand l'utilisateur ouvre Albums puis Artistes
    Alors chaque vue dit qu'il n'y a rien et renvoie vers l'onglet Pistes

  Scénario: Fluidité et grand texte
    Soit la bibliothèque réelle de plus de 5 000 pistes en build profile
    Quand l'utilisateur fait défiler la grille et la liste
    Alors le défilement reste fluide
    Et à 200 % du texte, aucune carte ni ligne n'est coupée
```

**Test appareil (Pixel, release).** Bibliothèque réelle (plus de 7 500 pistes) avec le SSD branché puis débranché ; thèmes clair et sombre ; portrait et paysage ; TalkBack ; texte à 200 % ; fluidité en profile ; geste Retour entre onglet et détail ; HOWTO §18 à écrire à la livraison.

**Fiches liées.** UC-008, FR-020, FR-021, FR-022, BR-010 ; ADR-016 (toutes `Active`, validées par le propriétaire le 2026-10-23, avec l'ordre disque puis piste pour le détail, la lecture et l'ajout à la file). Utilise UC-004, UC-007, FR-009, FR-010, FR-012, FR-013, FR-017, FR-019, BR-001, BR-004, BR-007, BR-008, BR-009 et ADR-010, ADR-013, ADR-015 (`Active`).

**À valider (PO).**
- Découpage en MPL-048, MPL-051, MPL-052, MPL-053, MPL-054 (déjà choisi au cadrage ; à confirmer sur les fiches).
- Compilations sans artiste d'album : découpées par artiste de piste, comme la conception (BR-010) ; à juger sur la bibliothèque réelle.
- Un « Album inconnu » par artiste de l'album (BR-010, règle 2).
- Détail dans l'onglet avec un navigateur imbriqué (ADR-016) ; table de rectangles d'exclusion du geste Retour.
- « Lire » coupe l'aléatoire, « Aléatoire » l'allume et le garde ; toucher une piste prend le groupe pour file (FR-022).
- Colonnes selon la largeur, textes de l'état vide, pas d'intercalaire « Disque 1 » pour un seul disque, ordre des pistes d'un artiste par albums (FR-020, FR-021).

#### Livraison — 2026-10-23
Statut : ✅ fait (le test sur le Pixel reste à faire par le propriétaire, D14)
Résumé : les onglets Albums et Artistes sont de vraies vues. Les pistes sont regroupées en albums et en artistes (BR-010, pur et testé d'abord) ; la grille d'albums et la liste d'artistes ont l'index alphabétique, les repères de source et les groupes indisponibles grisés ; chaque détail s'ouvre dans l'onglet (navigateur imbriqué, Retour système qui y entre d'abord) ; Lire, Aléatoire, Tout lire, toucher une piste, « Lire ensuite » et « Ajouter à la file » (appui long) travaillent sur l'album ou l'artiste entier, toujours dans l'ordre numéro de disque puis numéro de piste (demande du propriétaire).
Fiches touchées : UC-008, FR-020, FR-021, FR-022, BR-010, ADR-016 (as-built écrits) ; FR-009, FR-010, FR-013, FR-019 (as-built complétés) ; HOWTO §18 ajouté.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 707 tests (groupes : ordre disque puis piste, comparaison sans casse ni accents, plusieurs sources, disponibilité, 7 500 pistes ; liste d'artistes ; cartes ; vues : grille, détails, lecture, aléatoire, file, appui long sur file vide, actions TalkBack, disque absent, groupe disparu, position gardée, rotation et 200 % ; table des rectangles d'exclusion) ; `.github/scripts/check-repo.sh` au vert.
Test appareil (Pixel, release) : passage partiel par adb le 2026-10-23, thème sombre : grille de 418 albums, détail d'un album avec navigation et mini-lecteur visibles, « Lire », Retour du détail vers la grille OK. Non vu : artistes, index, ajout à la file, disque absent, paysage, TalkBack, 200 %, fluidité (build profile) : HOWTO §18 en entier à faire par le propriétaire. Constaté : les fichiers sans étiquette d'artiste forment des albums d'une piste, nommés d'après leur dossier, en tête de grille sous « Artiste inconnu ».
Revue QA : ⚠️ — un tour (sous-agent à contexte neuf ; lecture et stockage non touchés mais les files le sont). Corrigés : provenance de la file sur file vide pour un album ou un artiste ; actions TalkBack manquantes sur les cartes, lignes et pistes ; construction des lignes de détail d'un coup (maintenant à la demande) ; coût du regroupement (clés une fois par piste, expression régulière une fois) ; départ de « Aléatoire » toujours sur la première piste (maintenant tiré au hasard) ; état indisponible d'une piste par la couleur seule (icône ajoutée) ; numéro de piste nul ou négatif ; voile du menu limité à l'onglet (menu sur le navigateur racine) ; liste d'artistes reconstruite à chaque build ; tests manquants. Restent : `libraryGroupsProvider` recalculé à chaque émission de la liste (au plus deux par seconde) même quand l'onglet est caché (mesure sur l'appareil à faire) ; `FontWeight` et taille d'icône en dur comme ailleurs dans `features/` (`TrackTile`) ; « 0 min » sous une minute ; les groupes sont recalculés sans test sur appareil ; jetons. — Non vérifié : tout le comportement sur appareil sauf le passage ci-dessus, rotation, TalkBack, 200 % réels, fluidité, éjection pendant un détail ouvert.
Retour du propriétaire après son test (2026-10-24) : fluidité très bonne ; albums triés par titre et non par artiste (fait : BR-010 règle 7, FR-020, tests) ; nombre de pistes sur chaque carte (fait : troisième ligne) ; recherche dans les listes (MPL-055) ; désactiver un disque amovible et ses dossiers (MPL-056) ; essais TalkBack et 200 % reportés à MPL-049 (Décisions).
Description de PR : feat(ui): add the albums and artists views with their details (MPL-048) ; what: albums grid and artists list with the alphabet index, details inside the tab (nested navigators, Back goes into them), play, shuffle, play next and add to queue for a whole album or artist in disc then track order, grouping rules BR-010, queue origin "Album · …" / "Artist · …", Back-gesture rectangles kept per view; why: design lot 5, browse by album and artist; tested: 707 unit and widget tests, release build on the Pixel for the grid, an album detail, play and Back only; limits: compilations without album artist split by track artist (as the design says), groups recomputed twice a second at most even when the tab is hidden, settings (MPL-051), permanent player panel (MPL-052), resume (MPL-053) and short files (MPL-054) not done; also fixes the Tracks list keeping its index handle excluded from Back when another tab is shown.
Décisions prises en route : détail dans l'onglet par navigateur imbriqué (ADR-016) ; « Aléatoire » démarre sur une piste tirée au hasard ; menus d'appui long sur le navigateur racine ; `Visibility.of` pour savoir quelle vue est au premier plan, `IndexedStack` ne coupant plus les `Ticker` ; textes de l'état vide et « Retirer de la file » écrits par moi.
À valider (PO) : celles du ticket ; « Aléatoire » à départ aléatoire (FR-022) ; le correctif de la poignée de l'index de Pistes (hors périmètre, trouvé en route).

### MPL-047
**Description.** Refaire la lecture selon le lot 4 de la conception Claude Design (`docs/design/HANDOFF.md`, écran 5, états 5a à 5d et 6d) : un mini-lecteur dans la coquille à la place de la barre provisoire, un lecteur plein écran, la file d'attente en feuille, l'aléatoire et la répétition, le retrait et l'ajout de pistes à la file, et les états « fichier illisible » et « source perdue » visibles dans ces écrans. Cadrage du 2026-10-23. Prolonge MPL-036 (la notification n'est pas touchée) et MPL-045 (la liste, le bouton « En cours »). La conception montre des fonctions que le contrôleur n'a pas (aléatoire, répétition, déplacer, vider la suite) : elles entrent ici, en domaine d'abord (BR-009).

**Inclus.**
- Contrôleur : `setShuffle`, `setRepeat`, `move`, `clearUpcoming`, `skipTo`, `playNext`, `enqueue` et leurs règles, tests d'abord ; `PlayerState` avec `shuffle` et `repeat` (BR-009, ADR-015).
- Mini-lecteur (`ui/widgets/`) posé par la coquille, états lecture, pause, sans pochette, source perdue ; progression à 4 mises à jour par seconde ; retrait de `player_bar.dart` (FR-016).
- Lecteur plein écran : pochette 348, informations avec repère et nom de la source, curseur de position, aléatoire, précédent, lecture/pause, suivant, répéter, cœur désactivé, bouton « À suivre », bandeau de fichier illisible, mise en page paysage sur deux colonnes (FR-017).
- File d'attente en feuille : en-tête, « En cours », « À suivre » réordonnable, pistes indisponibles grisées, toucher pour lire, « Vider la suite », retrait d'une piste de la suite par glissé latéral (FR-018).
- Menu d'appui long sur une piste de la liste : « Lire ensuite » et « Ajouter à la file », avec confirmation brève (FR-019).
- Bouton « En cours » : quand la piste en cours n'est pas dans la liste affichée, il ouvre le lecteur (FR-013, hors périmètre de MPL-045).
- Fournisseurs de session : provenance de la file, cause de l'arrêt ; position séparée de l'état (ADR-015).
- Textes en français (mot pour mot des maquettes) et en anglais dans les ARB ; clair, sombre, portrait et paysage ; `HOWTO.md` §17.

**Exclusions.** Panneau lecteur permanent et mise en page large de la liste (6e : MPL-048, voir À valider) ; Albums, Artistes, Réglages (MPL-048) ; favoris réels, paroles, égaliseur ; ajout d'albums ou d'artistes entiers à la file (MPL-048), sélection de plusieurs pistes, annulation d'un retrait ; mémorisation de la file et des modes entre deux lancements (MPL-048) ; actions aléatoire et répétition, nom de la source et pochette dans la notification (FR-005) ; bouton « Détails » du message d'illisibilité ; compte à rebours de 3 s et bouton « Passer » de la maquette 5d (voir À valider) ; changer le repère d'un disque (MPL-046).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Lecture selon le design

  Scénario: Mini-lecteur
    Soit une piste lancée depuis la liste
    Quand l'utilisateur change d'onglet
    Alors le mini-lecteur reste au-dessus de la navigation avec la pochette, le titre, le repère de source et l'artiste
    Et la barre de progression avance

  Scénario: Commandes du mini-lecteur
    Soit une piste en lecture
    Quand l'utilisateur touche pause puis suivant
    Alors la lecture se met en pause puis la piste suivante est chargée
    Et le bouton bascule entre "Pause" et "Lecture"

  Scénario: Piste sans étiquettes ni pochette
    Soit un fichier sans titre, sans artiste et sans pochette
    Quand il joue
    Alors le mini-lecteur montre le nom du fichier tronqué, "Artiste inconnu" et une tuile neutre

  Scénario: Ouvrir le lecteur
    Soit le mini-lecteur affiché
    Quand l'utilisateur touche sa partie gauche ou glisse vers le haut
    Alors le lecteur plein écran s'ouvre avec la pochette en transition
    Et "Réduire", le glissé vers le bas et le geste Retour le ferment sur la même vue, au même endroit

  Scénario: Informations du lecteur
    Soit une piste avec ses étiquettes sur un disque amovible
    Quand le lecteur est ouvert
    Alors il montre le titre, "artiste · album" et le repère suivi du nom du disque, du disque, de la piste, de l'année et du genre
    Et une piste sans étiquettes montre à la place le format et le dossier

  Scénario: Se déplacer dans la piste
    Soit une piste de 4 min 18 s en lecture
    Quand l'utilisateur déplace le curseur à 2 min puis le relâche
    Alors la lecture reprend à 2 min
    Et TalkBack lit "2:00 sur 4:18" et peut avancer de 5 s en 5 s

  Scénario: Aléatoire
    Soit une file de 50 pistes à la 10e piste
    Quand l'utilisateur active l'aléatoire
    Alors la piste en cours reste la même et les pistes suivantes sont dans un autre ordre
    Et le bouton montre son état actif autrement que par la couleur

  Scénario: Désactiver l'aléatoire
    Soit l'aléatoire actif
    Quand l'utilisateur le désactive
    Alors la file retrouve son ordre d'origine et la piste en cours reste la même

  Scénario: Répéter toutes les pistes
    Soit la répétition "toutes" et la dernière piste de la file en lecture
    Quand elle se termine
    Alors la lecture reprend à la première piste disponible
    Et si aucune piste n'est disponible elle s'arrête une fois avec le message de BR-001

  Scénario: Répéter une piste
    Soit la répétition "une piste" et une piste en lecture
    Quand elle se termine
    Alors elle recommence
    Et "suivant" passe à la piste suivante sans quitter le mode

  Scénario: File d'attente
    Soit une file de 12 pistes dont la 3e est sur un disque absent
    Quand l'utilisateur touche "À suivre"
    Alors la feuille dit "12 pistes · 46 min" et montre la piste en cours puis la suite
    Et la 3e ligne est grisée avec "non connecté, sera ignorée"

  Scénario: Réordonner la suite
    Soit la feuille de la file ouverte
    Quand l'utilisateur glisse la poignée de la 5e piste de la suite devant la 2e
    Alors cette piste sera jouée après la première de la suite
    Et la piste en cours ne change pas

  Scénario: Lire une piste de la file
    Soit la feuille de la file ouverte
    Quand l'utilisateur touche une piste de la suite
    Alors elle est lue et devient la piste en cours

  Scénario: Vider la suite
    Soit une piste en cours et dix pistes à suivre
    Quand l'utilisateur touche "Vider la suite"
    Alors la suite est vide et la piste en cours continue
    Et à sa fin la lecture s'arrête

  Scénario: Retirer une piste de la suite
    Soit la feuille de la file ouverte avec dix pistes à suivre
    Quand l'utilisateur glisse une ligne de la suite sur le côté
    Alors la piste disparaît de la file et reste dans la bibliothèque
    Et la piste en cours ne change pas et un message le confirme

  Scénario: Lire ensuite
    Soit une piste en lecture et la liste de pistes
    Quand l'utilisateur fait un appui long sur une autre piste et choisit "Lire ensuite"
    Alors cette piste est la prochaine jouée, même avec l'aléatoire actif
    Et la piste en cours ne change pas

  Scénario: Ajouter à la file
    Soit une piste en lecture et la liste de pistes
    Quand l'utilisateur fait un appui long sur une piste et choisit "Ajouter à la file"
    Alors la piste est la dernière de la file et un message le confirme

  Scénario: Ajouter sur une file vide
    Soit aucune lecture en cours
    Quand l'utilisateur ajoute une piste à la file par l'appui long
    Alors la lecture démarre sur cette piste

  Scénario: Grande file
    Soit une file de plus de 7 500 pistes
    Quand l'utilisateur ouvre la feuille et la fait défiler
    Alors elle s'ouvre sans attente visible et défile sans à-coups

  Scénario: Fichier illisible
    Soit une piste dont la lecture échoue pendant que le lecteur est ouvert
    Quand la lecture passe à la suivante
    Alors un bandeau dans le flux dit "Impossible de lire « … » : fichier endommagé. Piste suivante lancée."
    Et le message n'est pas répété en bas de l'écran et rien n'est recouvert

  Scénario: Source perdue
    Soit une piste d'un disque amovible en lecture
    Quand le disque est retiré
    Alors la lecture s'arrête et le mini-lecteur dit "Arrêt : T7 Shield débranché" avec l'icône de prise
    Et elle ne reprend pas au rebranchement

  Scénario: Bouton En cours sans la piste dans la liste
    Soit une piste en cours absente de la liste affichée
    Quand l'utilisateur touche le bouton "En cours"
    Alors le lecteur plein écran s'ouvre

  Scénario: Paysage et grand texte
    Soit le téléphone en paysage puis le texte à 200 %
    Quand l'utilisateur ouvre le lecteur et la feuille
    Alors le lecteur est sur deux colonnes, rien n'est coupé et le contenu défile
    Et le mini-lecteur reste en bas de la colonne de contenu

  Scénario: Notification inchangée
    Soit une piste en lecture, écran verrouillé
    Quand l'utilisateur commande depuis la notification
    Alors le mini-lecteur et le lecteur suivent la piste et l'état de lecture
```

**Test appareil (Pixel, release).** SSD branché puis retiré en lecture ; bibliothèque réelle (7 562 pistes) pour la file et le mélange ; thèmes clair et sombre ; portrait et paysage ; texte à 200 % ; TalkBack (curseur, bascules, poignées) ; un fichier illisible. HOWTO §17 à écrire à la livraison. Le Kotlin n'est pas touché ; `HOWTO.md` §12 (notification, touches média) est à rejouer en partie parce que le contrôleur change.

**Fiches liées.** UC-007, FR-016, FR-017, FR-018, FR-019, BR-009 ; ADR-015 (toutes `Active`, validées par le propriétaire le 2026-10-23). Utilise UC-001, UC-004, UC-005, FR-001, FR-002, FR-005, FR-007, FR-009, FR-010, FR-012, FR-013, BR-001, BR-002, BR-003, BR-007, BR-008 et ADR-002, ADR-006, ADR-010, ADR-013 (`Active`). Complétées à la livraison, sans changer leurs règles : FR-001 et FR-002 (hors périmètre levé), FR-009 (barre provisoire), FR-010 (`MiniPlayer`), FR-013 (bouton sans piste), `HANDOFF.md` §9.

**À valider (PO).**
- Taille du ticket : tout le lot dans un seul ticket (recommandé : un seul test sur le Pixel, domaine d'abord en commits séparés) ou séparer le domaine et la feuille de la file (aléatoire, répétition, file) dans un ticket MPL-051 après le lecteur.
- Écart à la maquette 5d : pas de compte à rebours de 3 s ni de « Passer » (BR-003 saute tout de suite) (FR-017).
- Le panneau lecteur permanent (6e) est dans MPL-048 selon ce backlog, mais FR-009 et UC-004 (`Active`) le rattachent à MPL-047 : à trancher ; ici, le lecteur en paysage est sur deux colonnes et le mini-lecteur reste (FR-017, FR-016).
- Aléatoire : mélange physique de la suite, ordre d'origine restauré à la désactivation, déplacements manuels perdus (BR-009, ADR-015).
- Répétition « toutes » : « suivant » sur la dernière piste reprend au début ; ordre du premier tour gardé (BR-009).
- Toucher une ligne de la file la lit ; « Vider la suite » sans confirmation ni annulation ; retrait et « Vider la suite » sans annulation ; « Lire ensuite » répété dans l'ordre inverse, doublons permis, file vide qui démarre la lecture (FR-019, BR-009) ; pistes passées non listées ; durée totale = somme des durées connues (FR-018).
- Modes et file non conservés entre deux lancements (BR-009).
- Ligne de métadonnées du lecteur et textes « Lecture arrêtée : {disque} débranché » (FR-017).
- Pochettes de 512 pixels agrandies sur 348 dp (FR-017, FR-007.6) ; glissé vers le bas abandonné s'il est fragile.
- Notification : ni actions aléatoire/répétition ni nom de source (`HANDOFF.md` §9, ADR-015).
- Pas de mini-lecteur dans les sous-écrans Dossiers et Disques ; état « source perdue » jusqu'à la prochaine lecture (FR-016).

#### Livraison — 2026-10-23
Statut : ✅ fait (le test sur le Pixel reste à faire par le propriétaire, D14)
Résumé : le contrôleur gagne l'aléatoire, la répétition, le déplacement, « vider la suite », « aller à », « lire ensuite » et « ajouter à la file » (BR-009). L'interface refait la lecture : mini-lecteur dans la coquille à la place de la barre provisoire, lecteur plein écran (portrait et paysage), file d'attente en feuille avec réordonnancement et retrait par glissé, menu d'appui long de la liste, bouton « En cours » qui ouvre le lecteur quand la piste n'est pas dans la liste. La notification n'est pas touchée.
Fiches touchées : UC-007, FR-016, FR-017, FR-018, FR-019, BR-009, ADR-015 (as-built écrits) ; FR-001, FR-002, FR-009, FR-010, FR-013 (as-built complétés) ; `HANDOFF.md` §9 (notification : non) ; HOWTO §17 ajouté.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 629 tests (contrôleur : modes, file, identifiants d'entrée, croisements ; modèles de vue ; composants ; pages : mini-lecteur, lecteur en portrait, paysage et 200 %, curseur, bascules, bandeaux, feuille de la file, menu) ; `.github/scripts/check-repo.sh` au vert.
Test appareil (Pixel, release) : passage partiel par adb le 2026-10-23 (build release installée par-dessus la précédente, pas de plantage dans le journal des crashs) : mini-lecteur (étape 1), ouverture du lecteur et informations avec repère, disque, piste, année et genre (étapes 3 et 4), aléatoire, feuille de la file avec 2 625 pistes ouverte sans attente, retrait par glissé, « Vider la suite » (étape 8) OK ; le message « retirée de la file » était caché sous la feuille : corrigé (messager propre à la feuille) et revu sur l'appareil. Non vu : curseur, répéter, fichier illisible, disque débranché, menu d'appui long, paysage, TalkBack, 200 %. Reste à faire par le propriétaire : HOWTO §17 en entier (transition de la pochette, glissé de fermeture, réordonnancement et retrait au doigt, TalkBack, texte à 200 %, paysage, fluidité de la feuille avec 7 500 pistes, éjection pendant la lecture) ; HOWTO §12 à rejouer en partie.
Revue QA : ⚠️ — un tour (sous-agent à contexte neuf ; lecture : revue obligatoire, une session séparée `>>> REVUE` est possible). Corrigés : états du contrôleur diffusés avec les identifiants d'entrée de l'état précédent (clés de la file fausses) ; drapeau « lecteur ouvert » qui pouvait rester levé si l'appelant était démonté ; actions TalkBack « Lire ensuite » et « Ajouter à la file » manquantes (FR-019.1) ; retrait de la dernière piste avec « répéter toutes » ; allocation par ligne de la file ; jeton `seekStep` inutile ; provenance de la file après un ajout sur file vide ; tests des croisements. Restent : opacités 0,5 et 0,35 écrites en dur (le test de littéraux ne les voit pas) ; cycle d'imports entre `features/library` et `features/player` (permis, à surveiller avec MPL-048) ; `trackIndexProvider` reconstruit sa carte à chaque émission de la liste (au plus deux par seconde) ; défaut préexistant : un `completed` du moteur entre le changement de numéro de chargement et l'ouverture de la piste suivante serait compté pour la nouvelle piste (aggravé par « une piste ») ; le nom « T7 Shield » (repris des maquettes) apparaît dans les tests et les fiches. — Non vérifié : tout le comportement sur appareil ; valeurs des jetons face à la conception ; textes mot pour mot avec les maquettes.
Description de PR : feat(playback): redesign playback with a mini player, a player and a queue (MPL-047) ; what: shuffle, repeat and queue editing in the player controller (BR-009), mini player replacing the temporary bar, full-screen player with position slider, queue sheet (reorder, swipe to remove, clear, tap to play), long-press menu "Play next" / "Add to queue", "now playing" button opening the player when the track is not listed; why: the player design lot, and the controller lacked what it needs; tested: 629 unit and widget tests, not tested on a device; limits: no permanent player panel in landscape (MPL-048), notification unchanged, no persistence of the queue and modes, pre-existing race on a late `completed` event not fixed.
Décisions prises en route : la lecture de la piste d'une file vide qui reçoit « Lire ensuite » ou « Ajouter » démarre ; retrait de la dernière piste avec « toutes » : la file reprend au début ; textes « Retirer de la file », « Lecture arrêtée : {disque} débranché » et ceux du menu, écrits par moi ; `RepeatMode` caché des imports de Flutter plutôt que renommé.
À valider (PO) : celles du ticket (taille, 5d sans compte à rebours, panneau permanent, aléatoire physique, « toutes », file, menus) ; le retrait de la dernière piste avec « toutes » (BR-009) ; l'accord pour que le nom « T7 Shield » reste dans les tests et les fiches.

### MPL-045
**Description.** Refaire l'onglet Pistes selon le lot 2 de la conception Claude Design (`docs/design/HANDOFF.md`, écran 3 et états 6a à 6d), avec les composants de MPL-016 : une liste de `TrackTile` qui montre d'où vient chaque piste, des bandeaux dans le flux, un index alphabétique et un bouton « En cours » pour les longues listes. Cadrage du 2026-10-23. Le propriétaire complétera plus tard le périmètre avec d'autres éléments du design : cette section sera alors mise à jour. Absorbe les idées MPL-041 (pastille de source), MPL-042 (bouton « En cours ») et MPL-043 (index alphabétique) pour la liste de pistes.

**Inclus.**
- En-tête « Pistes », bouton Rechercher désactivé, pastilles Actualiser, Dossiers et Disques avec badge « N absent » (FR-011).
- Bandeaux dans le flux : progression de la lecture des tags et du premier parcours ; source absente avec « Voir » et masquage (FR-011, BR-008).
- Ligne de compte « 2 600 pistes · 12 indisponibles » et libellé du tri « Titre A→Z » (FR-011).
- Lignes `TrackTile` : en lecture, sans pochette, indisponible, illisible, chargement ; toucher une ligne grisée explique ; tri par clé sans accents (FR-011, BR-008).
- Repère de source : `markIndex` en base (schéma v3, migration testée), attribution à l'enregistrement, affichage sur chaque ligne, nom de la source dans le libellé TalkBack (FR-012, ADR-012).
- Index alphabétique branché sur la liste, poignée exclue du geste Retour ; bouton « En cours » et « Dernière jouée » (FR-013).
- États vides : bibliothèque vide et aucun dossier choisi (FR-011).
- Architecture de la liste : modèle de vue pur testé d'abord, `SliverFixedExtentList`, mises à jour limitées (ADR-013).
- Textes en français et en anglais dans les ARB ; clair, sombre, portrait et paysage.

**Exclusions.** Recherche, autres tris, filtres ; menu « plus d'options » ; action « Détails » du message d'illisibilité ; modifier le repère d'un disque (MPL-046) ; mini-lecteur et lecteur plein écran (MPL-047) ; Albums, Artistes, réglages, côté gauche de l'index, « Reprendre là où j'en étais » (MPL-048) ; choix des dossiers et écran des disques eux-mêmes (MPL-044, MPL-046) ; doublons (MPL-040).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Bibliothèque de pistes selon le design

  Scénario: Chaque ligne montre sa source
    Soit des pistes du téléphone et d'un disque
    Quand l'utilisateur ouvre l'onglet Pistes
    Alors chaque ligne montre le repère de sa source avant l'artiste
    Et le téléphone est un cercle neutre et le disque une forme colorée distincte

  Scénario: Repère propre à chaque disque
    Soit un premier disque enregistré puis un second
    Quand l'utilisateur regarde leurs pistes
    Alors les deux disques ont des repères différents
    Et le repère d'un disque absent garde sa couleur

  Scénario: Migration des disques existants
    Soit une bibliothèque du schéma v2 avec un disque amovible
    Quand l'application démarre avec le schéma v3
    Alors le disque a un repère et ses pistes sont intactes

  Scénario: Tri sans accents
    Soit une piste « Écris-moi » et des pistes en E, en F et en Z
    Quand la liste s'affiche
    Alors « Écris-moi » est rangée parmi les titres en E
    Et les titres qui commencent par un chiffre ou un symbole sont en tête

  Scénario: Ligne de compte
    Soit 2 600 pistes dont 12 d'un disque absent
    Quand la liste s'affiche
    Alors la ligne dit "2 600 pistes · 12 indisponibles"
    Et sans piste indisponible elle dit seulement le nombre de pistes

  Scénario: Pastilles d'action
    Soit l'onglet Pistes ouvert
    Quand l'utilisateur touche Actualiser, Dossiers puis Disques
    Alors la bibliothèque est réindexée, le choix des dossiers s'ouvre puis l'écran des disques s'ouvre
    Et la pastille Disques porte "1 absent" quand un disque est absent

  Scénario: Progression dans le flux
    Soit des étiquettes en cours de lecture
    Quand la liste s'affiche
    Alors un bandeau "Lecture des étiquettes : 340 / 2 600" est au-dessus de la liste
    Et il disparaît à la fin sans masquer aucune ligne

  Scénario: Source absente
    Soit un disque débranché
    Quand l'utilisateur ouvre l'onglet Pistes, en portrait comme en paysage
    Alors un bandeau "12 pistes ignorées : T7 Shield absent" est au-dessus de la liste avec "Voir"
    Et la première piste reste visible et touchable sous le bandeau

  Scénario: Masquer le bandeau
    Soit le bandeau de source absente affiché
    Quand l'utilisateur le masque puis rebranche et débranche le disque
    Alors il reste masqué tant que l'état n'a pas changé
    Et il revient au changement d'état

  Scénario: Piste grisée touchable
    Soit une piste d'un disque absent
    Quand l'utilisateur la touche
    Alors un message dit "Branche T7 Shield pour lire cette piste"
    Et aucune erreur de lecture n'apparaît et rien ne se lance

  Scénario: Fichier illisible
    Soit une piste dont la lecture échoue
    Quand la lecture saute à la suivante
    Alors la ligne de la piste dit "Fichier illisible" pour la session
    Et un message dit que la piste suivante est lancée

  Scénario: États vides
    Soit une bibliothèque vide puis aucun dossier choisi
    Quand l'onglet Pistes s'affiche
    Alors "Ta bibliothèque est vide" propose "Choisir des dossiers" et "Actualiser"
    Et "Aucun dossier choisi" propose "Choisir des dossiers"

  Scénario: Index alphabétique
    Soit une liste de plus de 100 pistes
    Quand l'utilisateur glisse depuis la poignée jusqu'à la lettre M
    Alors la liste se place sur le premier titre en M en temps réel
    Et les lettres sans titre sont grisées et sautées et le geste Retour reste exclu sur la poignée

  Scénario: Bouton En cours
    Soit une piste en cours loin de l'écran
    Quand l'utilisateur fait défiler la liste
    Alors le bouton "En cours" apparaît avec la flèche vers la piste
    Et le toucher centre la ligne et le bouton disparaît quand elle est visible

  Scénario: Dernière jouée
    Soit une lecture arrêtée après une piste jouée
    Quand cette piste est hors de l'écran
    Alors le bouton "Dernière jouée" mène à elle

  Scénario: Fluidité
    Soit la bibliothèque réelle de plus de 5 000 pistes en build profile
    Quand l'utilisateur fait défiler au doigt et à la volée
    Alors le défilement reste fluide
    Et la dernière ligne reste atteignable sous le bouton

  Scénario: Accessibilité
    Soit TalkBack activé
    Quand il lit une ligne de piste
    Alors il dit titre, artiste, durée, état et "source T7 Shield"
    Et le texte à 200 % ne coupe aucune ligne
```

**Test appareil (Pixel, release).** SSD branché puis débranché ; bibliothèque réelle (7 562 pistes) ; thèmes clair et sombre ; portrait et paysage ; HOWTO §15 à écrire à la livraison (repères, bandeaux, index, bouton « En cours », états vides, migration d'une base v2). La fluidité se juge en profile.

**Fiches liées.** UC-005, FR-011, FR-012, FR-013, BR-008 ; ADR-012, ADR-013 (toutes `Active`, validées par le propriétaire le 2026-10-23). Utilise UC-001, UC-003, FR-003, FR-006, FR-007, FR-010, BR-001, BR-003, BR-004, BR-007 et ADR-004, ADR-008, ADR-010 (`Active`).

**À valider (PO).** Tous les points ci-dessous ont été validés par le propriétaire le 2026-10-23, sans modification ; un repère par dossier (au lieu de par disque) reste une option ouverte, à trancher à l'usage.
- Pas de menu « plus d'options » ; libellé de tri non interactif ; « N trouvés » non affiché (FR-011).
- Tri sans accents : l'ordre affiché change (FR-011, ADR-013).
- Nom d'une source = nom Android (« T7 Shield ») ; repères attribués dans l'ordre d'enregistrement (FR-012).
- Phrases du bandeau pour plusieurs disques et pour l'accès à renouveler ; message court de BR-001 conservé ; pas de bouton « Détails » (BR-008).
- Repli du bouton pendant le défilement ; dernière jouée et illisibles en mémoire de session ; pas de bouton si la piste n'est pas dans la liste (FR-013).
- Schéma v3 et sa migration ; en-tête fixe au-dessus de la liste (ADR-012, ADR-013).

#### Livraison — 2026-10-23
Statut : ✅ fait (validé par le propriétaire le 2026-10-23 après son test sur le Pixel ; les points « Non vu » ci-dessous restent à son appréciation)
Résumé : la liste de pistes du design est en place (en-tête, pastilles, bandeaux dans le flux, repères de source, tri sans accents, index, bouton « En cours », états vides) sur le schéma v3. Build release installée sur le Pixel : la migration v2→v3 a réussi et la liste affiche les 7 562 pistes avec leurs repères ; le reste du protocole HOWTO §15 n'est pas fait.
Fiches touchées : UC-005, FR-011, FR-012, FR-013, BR-008, ADR-012, ADR-013 (as-built écrits) ; HOWTO §15 ajouté.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 462 tests (modèle de vue, fournisseurs de session, migration v2→v3, page : bandeau, compte, toucher une ligne grisée, états vides, bouton « En cours », saut par lettre, repères et libellé TalkBack, texte à 200 %) ; `.github/scripts/check-repo.sh` au vert.
Test appareil (Pixel, release) : non testé, hors un lancement après installation par-dessus la v2 (liste et repères visibles). HOWTO §15 à faire par le propriétaire (index et geste Retour, bouton, bandeaux, paysage, TalkBack, texte à 200 %) ; fluidité à mesurer en build profile.
Revue QA : ⚠️ — un tour. Corrigé : le bandeau masqué revient quand l'état des sources change (BR-008.3), saut et bouton exacts à tout niveau de texte (lignes de 64 × échelle au-delà de 1,3), tri mis en cache hors du modèle, pas de modèle avant la lecture des disques. Restent : pas de test pour l'envoi du rectangle d'exclusion du geste Retour, le bandeau de progression, la navigation des pastilles et la ligne « Fichier illisible » rendue ; `libraryTracksProvider` (barre de lecture) n'est pas limité à deux émissions par seconde ; l'éclairage du bouton « En cours » peut viser une autre ligne si un lot de tags re-trie la liste pendant la seconde ; `ensureDisk` du fake n'émet pas ; deux littéraux (opacité et durée de l'éclairage). — Non vérifié : fluidité et coût du tri sur 7 562 pistes, exclusion du geste Retour, rotation, TalkBack, migration d'une vraie base v2 (hors l'essai du lancement).
Description de PR : feat(library): redesign the library list with sources, banners and index (MPL-045) ; what: new Tracks view from the design lot 2, schema v3 with a source mark per disk, pure view model, accent-folded order (the displayed order changes), alphabet index and "now playing" button ; why: long libraries, sources visible, nothing over the list ; tested: 462 unit and widget tests, release build installed over v2 on the Pixel (migration and list OK), rest of the device protocol not tested ; limits: gaps listed above, search and other sorts out of scope.
Décisions prises en route : texte du corps de l'état vide général (sans nommer le dossier) ; rangées proportionnelles au texte au-delà de 1,3 ; effacement du masquage du bandeau à tout changement de l'état des sources.
À valider (PO) : les trois décisions ci-dessus ; effacement du marquage « Fichier illisible » à tout changement de l'état des disques (écart à BR-008 règle 7, voulu par le propriétaire le 2026-10-23) ; accepter les écarts de la revue ou demander de les corriger avant « À tester ».
Test appareil, passage du 2026-10-23 (SSD, portrait, paysage, TalkBack par l'arbre d'accessibilité, texte à 200 %) : migration, repères, bandeau, masquage, toucher d'une piste grisée, saut de lecture, index, bouton « En cours », pastilles, paysage et 200 % OK ; deux correctifs faits (pastilles tronquées puis passées sur deux lignes, marquage illisible effacé). Limite connue : la liste ne suit pas en direct le branchement ou le retrait d'un disque avant MPL-035. Non vu : retour du bandeau masqué au débranchement suivant, voix TalkBack et ses gestes, fluidité en profile, états vides et progression à l'écran.

### MPL-044
**Description.** Refaire le parcours du premier lancement selon le lot 1 de la conception Claude Design (`docs/design/HANDOFF.md`, écrans 1 et 2) : un accueil, une explication avant la demande d'accès, les trois cas de refus, puis l'écran des dossiers de musique avec son résumé. Cadrage du 2026-10-23, suite de MPL-045. Les écrans actuels (message de permission, liste de cases, bouton « Valider ») sont remplacés ; la logique d'accès (FR-004) et d'indexation (FR-003) ne change que sur la date de la demande.

**Recommandation du cadrage.** Faire le lot en gardant D25 : le sélecteur d'Android ne sert qu'aux disques amovibles, donc « Choisir un dossier à la place » et « Ajouter un dossier » n'acceptent pas un dossier du téléphone (la maquette laisse croire le contraire). Pas d'indicateur « accueil vu » : l'accueil se déduit de « accès jamais demandé ». Pas de nouveau code Kotlin, pas de dépendance.

**Inclus.**
- Accueil (1a) et explication (1b) avec indicateur d'étape ; le dialogue d'Android n'apparaît qu'au toucher de « Autoriser l'accès » (FR-014).
- Refus simple (1d) : bandeau et bouton « Réessayer » ; refus définitif (1e) : étapes dans les réglages, « Ouvrir les réglages », « Choisir un dossier à la place » (disques amovibles) ; retour des réglages avec accès accordé (FR-014).
- « Pas maintenant » : bibliothèque avec un état « accès non accordé » qui propose d'autoriser (FR-014).
- Écran des dossiers refait : intertitre « Stockage interne », comptages « N fichiers audio », résumé « 1 dossier · 1 842 fichiers », « Continuer » désactivé sans dossier coché, chargement en squelettes, aucun fichier audio, erreur dans le flux, « Ajouter un dossier » (FR-015).
- Logo dessiné dans le code ; textes en français et en anglais dans les ARB ; clair, sombre, portrait, paysage, texte à 200 %, TalkBack.

**Exclusions.** Dialogue système d'Android ; écran de démarrage et icône (MPL-049) ; écran des disques (MPL-046) ; réglages et langue (MPL-048) ; indexer un dossier du téléphone par le sélecteur d'Android ; comptages progressifs et erreur par dossier (la lecture est une seule requête) ; doublons (MPL-040).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Premier lancement selon le design

  Scénario: Accueil au premier lancement
    Soit l'accès à la musique jamais demandé
    Quand l'utilisateur ouvre l'application
    Alors l'accueil s'affiche avec « Commencer » et « Étape 1 sur 2 »
    Et le dialogue d'Android n'apparaît pas

  Scénario: Demande d'accès après l'explication
    Soit l'accueil affiché
    Quand l'utilisateur touche « Commencer » puis « Autoriser l'accès »
    Alors l'explication « Étape 2 sur 2 » s'affiche avant le dialogue d'Android
    Et le dialogue d'Android s'affiche au toucher du bouton

  Scénario: Accès accordé
    Soit le dialogue d'Android affiché
    Quand l'utilisateur autorise
    Alors l'écran des dossiers s'affiche avec « Music » coché s'il existe

  Scénario: Refus simple
    Soit le dialogue d'Android refusé
    Quand l'explication se réaffiche
    Alors un bandeau « Accès refusé… » est au-dessus du contenu
    Et le bouton principal dit « Réessayer »

  Scénario: Refus définitif
    Soit Android qui n'affiche plus le dialogue
    Quand l'utilisateur touche le bouton principal
    Alors « L'accès est bloqué » s'affiche avec « Ouvrir les réglages » et « Choisir un dossier à la place »

  Scénario: Retour des réglages
    Soit l'écran « L'accès est bloqué »
    Quand l'utilisateur accorde l'accès dans les réglages puis revient
    Alors l'écran des dossiers s'affiche sans autre geste

  Scénario: Choisir un dossier à la place
    Soit l'écran « L'accès est bloqué » et un disque amovible branché
    Quand l'utilisateur touche « Choisir un dossier à la place » et choisit un dossier du disque
    Alors le dossier est ajouté et sa musique s'affiche
    Et un dossier du téléphone est refusé avec le message existant

  Scénario: Pas maintenant
    Soit l'explication affichée
    Quand l'utilisateur touche « Pas maintenant »
    Alors la bibliothèque s'affiche avec « Autoriser l'accès »
    Et aucune indexation ne démarre

  Scénario: Dossiers cochables
    Soit l'écran des dossiers
    Quand l'utilisateur touche une ligne
    Alors la case se coche et le résumé « N dossiers · M fichiers » suit
    Et toute la ligne est la zone tactile, annoncée comme case à cocher

  Scénario: Aucun dossier coché
    Soit l'écran des dossiers
    Quand l'utilisateur décoche tous les dossiers
    Alors « Continuer » est désactivé
    Et le message « Coche au moins un dossier pour continuer. » s'affiche

  Scénario: Chargement des dossiers
    Soit la liste des dossiers en cours de lecture
    Quand l'écran s'affiche
    Alors « Recherche des fichiers audio… » est dans le flux avec des squelettes à la place des comptages

  Scénario: Aucun fichier audio
    Soit un téléphone sans fichier audio
    Quand l'écran des dossiers s'affiche
    Alors « Aucun fichier audio trouvé » propose « Ajouter un dossier » et « Actualiser »

  Scénario: Erreur de lecture des dossiers
    Soit une lecture des dossiers qui échoue
    Quand l'écran des dossiers s'affiche
    Alors un bandeau d'erreur avec « Réessayer » est dans le flux, jamais sur la liste

  Scénario: Continuer lance l'indexation
    Soit au moins un dossier coché
    Quand l'utilisateur touche « Continuer »
    Alors l'indexation démarre et la bibliothèque s'affiche (UC-005)

  Scénario: Modifier le choix plus tard
    Soit la bibliothèque affichée
    Quand l'utilisateur touche « Dossiers » puis le retour
    Alors la bibliothèque revient sans changement
    Et le bouton de validation s'appelle « Valider »

  Scénario: Accessibilité et mise en page
    Soit TalkBack activé, le texte à 200 %, le téléphone en paysage
    Quand l'utilisateur parcourt l'accueil, l'explication et les dossiers
    Alors tous les boutons font 48 dp au moins et sont lus avec leur libellé
    Et rien n'est coupé et les boutons restent atteignables
```

**Test appareil (Pixel, release).** À écrire dans `HOWTO.md` §16 à la livraison : première installation (effacer les données de l'application ou désinstaller), refus simple, refus définitif, retour des réglages, « Choisir un dossier à la place » avec le SSD, « Pas maintenant », dossiers (cases, résumé, aucun dossier coché), clair et sombre, paysage, TalkBack, texte à 200 %.

**Fiches liées.** UC-006, FR-014, FR-015 ; ADR-014 (toutes `Active`, validées par le propriétaire le 2026-10-23). Révisent FR-003 (exigence 3) et FR-004 (exigences 1, 3 et 4), qui restent `Active`. Utilisent UC-001, UC-003, FR-006, FR-011, BR-004, BR-007 et ADR-005, ADR-010 (`Active`).

**À valider (PO).** Tous les points ci-dessous ont été validés par le propriétaire le 2026-10-23, sans modification.
- FR-004.1 révisée : l'accès est demandé au toucher de « Autoriser l'accès », plus au démarrage.
- Accueil déduit de « accès jamais demandé » : il revient à chaque lancement tant que l'accès n'a pas été demandé (après « Pas maintenant » par exemple).
- « Choisir un dossier à la place » et « Ajouter un dossier » : disques amovibles seulement (D25) ; texte de la note ajusté.
- État « accès non accordé » (texte proposé) à la place de l'état 6b après « Pas maintenant ».
- « Continuer » désactivé sans dossier ; vider la bibliothèque depuis « Dossiers » reste-t-il permis (« Valider » actif) ?
- Comptages en une fois et erreur globale (pas par dossier) ; « Continuer » au premier lancement, « Valider » ensuite ; logo dessiné en code.

#### Livraison — 2026-10-23
Statut : ✅ fait (validé par le propriétaire le 2026-10-23 après son test sur le Pixel ; les points « Non testé » restent à son appréciation)
Résumé : le parcours du premier lancement est refait : accueil et explication avant le dialogue d'Android, refus simple et définitif, « Pas maintenant », « Choisir un dossier à la place » (disques amovibles), écran des dossiers avec résumé, chargement, vide et erreur. L'accès n'est plus demandé au démarrage mais au bouton (FR-004.1 révisée). Écran des dossiers vu sur le Pixel en build release ; le reste du parcours n'a pas été essayé sur l'appareil (il demande d'effacer les données de l'application).
Fiches touchées : UC-006, FR-014, FR-015, ADR-014 (as-built écrits) ; HOWTO §16 ajouté ; FR-003 et FR-004 inchangées (révisions listées dans les fiches).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → au vert, 500 tests (machine d'états, résumé des dossiers, accès sans permission, pages à 200 % et en paysage, états vide et erreur) ; `.github/scripts/check-repo.sh` au vert.
Test appareil (Pixel, release), passage du 2026-10-23 après effacement des données de l'application : accueil, explication (dialogue d'Android seulement au bouton), refus simple avec bandeau, refus définitif et écran bloqué, retour des réglages vers les dossiers, cases et résumé, « Continuer » grisé sans dossier, indexation puis bibliothèque, « Pas maintenant » et retour de l'accueil au lancement suivant, « Dossiers » avec « Valider » et retour : OK. « Choisir un dossier à la place » avec le SSD (étape 8) : OK, la bibliothèque s'affiche avec la piste du dossier choisi. Bogue trouvé par le propriétaire : « Dossiers » sans accès menait à l'explication et la bibliothèque du SSD n'était plus atteignable ; corrigé (« Pas maintenant » et Retour y ramènent), à revoir sur l'appareil. Non testé : dossier du téléphone refusé dans le sélecteur, paysage, TalkBack, texte à 200 % et clair/sombre sur ces écrans. Constat corrigé le jour même sur demande du propriétaire : la barre de navigation et la barre de lecture sont masquées sous l'accueil, l'explication et l'écran bloqué (plein écran comme la maquette), avec tests ; à revoir sur l'appareil au prochain premier lancement.
Revue QA : ⚠️ — un tour. Corrigés : « Ajouter un dossier » ne détruit plus le choix (bloquant), retour des réglages après « Choisir un dossier à la place », « Dossiers » sans accès ramène à l'explication, Retour pendant le chargement ne rouvre plus le choix, message « Coche au moins un dossier » seulement au premier choix, Retour depuis l'explication ramène à l'accueil, tags de traçabilité. Restent : pas de test de widget du chargement (bandeau, squelettes), de l'enchaînement explication → refus définitif → écran bloqué, ni de la course demande/retour ; l'échec de la demande d'accès est silencieux ; l'écran bloqué à 200 % en paysage laisse peu de place au corps ; la sauvegarde automatique d'Android (`allowBackup`) pourrait restaurer l'indicateur « déjà demandé » après une réinstallation et sauter l'accueil. — Non vérifié : dialogue d'Android, retour des réglages, TalkBack, rotation et 200 % sur l'appareil.
Description de PR : feat(library): redo the first launch and the folder choice from the design (MPL-044) ; what: welcome and explanation before the Android dialog (access is asked from the button, FR-004.1 revised), simple and permanent refusal screens, "Not now", "Choose a folder instead" limited to removable disks, folder choice with summary, loading, empty and error states, logo drawn in code, seven size tokens ; why: design lot 1 ; tested: 500 unit and widget tests, folder choice seen on the Pixel in a release build, the rest of the device protocol not tested ; limits: see the review gaps above, first-launch screens need app data to be cleared to be seen again.
Décisions prises en route : « Valider » actif depuis la bibliothèque même sans dossier coché (vider reste permis) ; sans accès, « Dossiers » ramène à l'explication et « Actualiser » ne relit que les disques ; Retour depuis l'explication ramène à l'accueil ; accueil, explication et écran bloqué en plein écran (demande du propriétaire).
À valider (PO) : les décisions ci-dessus ; accepter les écarts de la revue ou demander de les corriger avant « À tester ».

### MPL-037
**Description.** Ajouter à la bibliothèque les pistes d'un disque amovible (SSD USB-C) choisi par le sélecteur Android (SAF, D25), avec leurs tags lus dans les fichiers, et les pochettes des pistes du SSD et du stockage interne. Cadrage du 2026-10-22, suite de MPL-018 (cf. découpage du 2026-10-15). Le propriétaire a gardé un seul ticket, malgré la recommandation de sortir les pochettes.

**Inclus.**
- Canal natif de stockage amovible (sélecteur de dossiers, droit persistant en lecture seule, parcours par `DocumentsContract`, ouverture en `fd://N`), ports et adaptateurs (ADR-008, FR-006).
- Disque identifié par l'UUID du système de fichiers, plusieurs dossiers par disque, actualisation, garde-fou contre un parcours incomplet (FR-006, BR-004).
- Disque absent ou accès à renouveler : pistes grisées et sautées (BR-001, BR-004 règle 5, FR-006.10 et 11) ; `VolumeEvents.availableDisks()` rend les disques montés.
- Schéma Drift v2 et migration testée depuis le dump v1 (ADR-008).
- Lecture des tags des pistes du SSD en arrière-plan, reprise, état par piste (FR-007, ADR-009).
- Pochettes du SSD et du stockage interne : lecture, réduction, enregistrement unique par image, affichage temporaire dans la liste et la barre de lecture (FR-007, ADR-009).
- Descripteurs : aucune fuite, lectures annulables (BR-006).
- Test à 10 000 pistes : jeu d'essai synthétique, hors dépôt (D27) ; procédure dans `HOWTO.md`.
- Textes en ARB.

**Exclusions.** Réassociation d'un disque et retrait d'un disque (MPL-038) ; écouteur natif d'éjection et arrêt du parcours à l'éjection (MPL-035) ; pochettes en ligne (MPL-029) ; recherche, tri, filtres ; écrans définitifs (MPL-016) ; indexation quand l'application est fermée ; renommage du disque.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Bibliothèque d'un disque amovible, tags et pochettes

  Scénario: Ajouter un dossier du SSD
    Soit un SSD monté et l'accès aux fichiers audio accordé
    Quand l'utilisateur choisit un dossier du SSD dans le sélecteur d'Android
    Alors le dossier et le disque sont enregistrés
    Et les pistes du dossier apparaissent dans la liste avec le nom de fichier comme titre

  Scénario: Droit d'accès conservé
    Soit un dossier du SSD déjà ajouté
    Quand l'utilisateur ferme l'application, redémarre le téléphone puis rouvre l'application avec le SSD branché
    Alors les pistes du SSD sont disponibles sans nouveau choix de dossier

  Scénario: Tags lus en arrière-plan
    Soit un dossier du SSD ajouté dont les pistes n'ont pas encore leurs tags
    Quand la lecture des tags s'exécute
    Alors les titres, artistes et albums remplacent peu à peu les noms de fichiers
    Et l'écran reste utilisable et une piste du SSD se lit pendant ce temps

  Scénario: Lecture d'une piste du SSD
    Soit une piste du SSD dans la liste
    Quand l'utilisateur la touche puis enchaîne dix pistes
    Alors chaque piste se lit, en arrière-plan comme au premier plan
    Et le nombre de descripteurs ouverts sur le volume revient à son niveau de départ

  Scénario: SSD absent
    Soit des pistes du SSD indexées et le SSD débranché
    Quand l'utilisateur ouvre l'application
    Alors les pistes du SSD sont grisées et gardées dans la bibliothèque
    Et une lecture qui les rencontre les saute avec un message

  Scénario: Retour du SSD
    Soit des pistes du SSD grisées
    Quand l'utilisateur rebranche le SSD et revient dans l'application
    Alors les pistes sont de nouveau disponibles sans nouveau choix de dossier

  Scénario: Accès à renouveler
    Soit un SSD monté dont le droit d'accès n'est plus valable
    Quand l'utilisateur ouvre la liste des dossiers
    Alors le disque est signalé "accès à renouveler" avec un bouton qui rouvre le sélecteur
    Et aucune piste n'est retirée

  Scénario: Fichiers ignorés
    Soit un dossier avec des fichiers "._" écrits par macOS, un sous-dossier caché et un dossier contenant ".nomedia"
    Quand le dossier est parcouru
    Alors ces fichiers et dossiers ne sont pas indexés

  Scénario: Actualiser
    Soit un SSD indexé
    Quand l'utilisateur ajoute un fichier, en supprime un et en modifie un sur le SSD puis touche "Actualiser"
    Alors la piste ajoutée apparaît, la supprimée disparaît et la modifiée est relue
    Et les autres pistes gardent leur identité

  Scénario: Parcours échoué sans perte
    Soit un SSD indexé
    Quand le SSD est débranché pendant l'actualisation
    Alors un message signale l'échec
    Et la bibliothèque est gardée telle quelle

  Scénario: Lecture des tags reprise
    Soit une lecture de tags en cours sur le SSD
    Quand l'utilisateur ferme l'application puis la rouvre
    Alors seules les pistes encore en attente sont lues

  Scénario: Pochettes des deux sources
    Soit une piste du SSD et une piste du stockage interne dont le fichier contient une pochette
    Quand les pochettes sont lues
    Alors la liste et la barre de lecture affichent la pochette de chaque piste
    Et deux pistes du même album n'enregistrent qu'un seul fichier d'image

  Scénario: Piste sans pochette ni tags
    Soit un fichier lisible sans tags ni pochette
    Quand il est indexé
    Alors il garde le nom du fichier comme titre et une image de remplacement
    Et la lecture des autres pistes continue

  Scénario: Décocher un dossier du SSD
    Soit deux dossiers du SSD cochés et leurs pistes indexées
    Quand l'utilisateur décoche l'un des deux
    Alors ses pistes et ses pochettes devenues inutiles sont retirées
    Et le droit d'accès à ce dossier est libéré

  Scénario: Bibliothèque de 10 000 pistes
    Soit un SSD de 10 000 pistes d'essai synthétiques
    Quand l'utilisateur ajoute le dossier puis laisse les tags et les pochettes se lire
    Alors la liste reste fluide à faire défiler et l'écran réagit pendant le parcours
    Et les durées du parcours et de la lecture des tags, le nombre de descripteurs et la place des pochettes sont notés
```

**Test appareil (Pixel, release).** SSD réel (exFAT, USB-C, `adb` en Wi-Fi), build release, téléphone débranché pour l'arrière-plan : ajout d'un dossier, redémarrage du téléphone, tags et pochettes, lecture et enchaînement avec comptage des descripteurs (`/proc/<pid>/fd`), SSD absent et retour, actualisation, parcours coupé par un débranchement (comportement connu sans MPL-035), 10 000 pistes synthétiques. Procédure à écrire dans `HOWTO.md`.

**Fiches liées.** UC-003, FR-006, FR-007, BR-006 (`Active`, validées par le propriétaire le 2026-10-22) ; ADR-008, ADR-009 (`Active`). Utilise UC-001, FR-001, FR-003, BR-001, BR-002, BR-004 et ADR-002, ADR-004, ADR-005, ADR-006 (`Active`).

**À valider (PO).** Tous les points ci-dessous ont été validés par le propriétaire le 2026-10-22, sans modification.
- Ejection pendant un parcours non protégée avant MPL-035 : acceptée jusqu'à MPL-035 (FR-006.10, BR-006) ?
- `.nomedia`, noms en `.` et `._*` ignorés ; liste d'extensions (WMA compris) (FR-006.6).
- Parcours au premier plan seulement (FR-006.14).
- Pas de `cover.jpg` du dossier ; pochette dans la notification et l'écran verrouillé dans ce ticket ou plus tard ; taille de 512 pixels (FR-007.6).
- `MediaMetadataRetriever` comme lecteur de tags et de pochettes, sans nouvelle dépendance (ADR-009).
- Jeu d'essai de 10 000 pistes : script de génération hors dépôt (D27) ou dans le dépôt sous `tool/` ?
- BR-006 règle 5 : étend BR-002 sans la modifier.
- Au début du ticket, deux mesures sur le Pixel (UUID du volume, débit des lectures de tags) : si l'UUID ne se déduit pas, retour à `/cadrer`.

#### Livraison — 2026-10-22
Statut : ⚠️ partiel
Résumé : le code de MPL-037 est écrit et vérifié hors appareil : disque amovible par SAF (sélecteur, droit persistant, parcours, `fd://`), tags lus dans les fichiers en arrière-plan, pochettes du SSD et du stockage interne, schéma Drift v2, écran temporaire des disques, pistes grisées. Rien n'a été essayé sur le Pixel avec le SSD : l'UUID du volume et le débit des tags (ADR-008, ADR-009) restent à établir, d'où le ⚠️.
Fiches touchées : UC-003, FR-006, FR-007, BR-006, ADR-008, ADR-009 : as-built écrits, écarts consignés dans « Écarts constatés à la livraison » ; BR-001, BR-002, BR-004, FR-003 inchangées.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 243 tests passés (domaine : `removable_indexer_test`, `tag_indexer_test` ; base et migration v1→v2 : `test/data/db/` ; canaux : `test/platform/removable_storage_channel_test.dart` ; écrans : `test/features/library/removable_test.dart`) ; `flutter gen-l10n` et `build_runner` sans écart ; `check-repo.sh` au vert ; Kotlin compilé ; `flutter build apk --release` → 78,5 Mo, mêmes permissions qu'avant (aucune ajoutée, pas d'`INTERNET`).
Test appareil (Pixel, release) : partiel, 2026-10-23, Pixel 10 Pro, SSD Samsung T7 exFAT, mené par Claude Code par adb (propriétaire présent pour brancher et débrancher) ; build release pour le premier lancement et les pochettes du téléphone, build debug (même signature, données conservées) pour les étapes qui exigent `run-as`, puis retour en release (lancement, liste et pochettes OK). **Confirmation du propriétaire attendue (D14).** Résultats : étape 0 OK (UUID déduit du dossier choisi) ; étape 1 OK ; étape 3 OK (tags et pochettes de la piste du SSD, 4 901 pistes lues) ; étape 4 OK en lecture d'une piste du SSD ; étape 5 : un seul descripteur sur le volume pendant la lecture, stable après dix relances ; étape 6 OK (« Non connecté », pistes grisées, « 1 piste ignorée : disque absent », retour sans nouveau choix de dossier) ; étape 11 OK (arrêt forcé en pleine lecture des tags, reprise sur les pistes en attente) ; étape 12 OK (pistes, images de 202 à 121, droit libéré) ; étape 13 OK (pochettes du téléphone) ; étape 14 en partie : 7 562 pistes, parcours du SSD 10 s, tags 2 min, images 7,4 Mo. Mesure 0b : 38 fichiers par seconde (SSD) et 50 (téléphone) à 2 lectures en parallèle ; 1 et 4 non mesurées. Défaut trouvé et corrigé : 14 fichiers de playlist indexés comme pistes. **Non testé** : étapes 2 (redémarrage du téléphone), 7 (accès à renouveler, jugé non bloquant par le propriétaire), 8 (fichiers `._`, `.nomedia`), 9 (ajout, suppression, modification de fichiers, jugé non bloquant par le propriétaire), 10 (débranchement pendant l'actualisation), dix pistes distinctes enchaînées, lecture d'une piste du SSD en release (vérifiée en debug), fluidité du défilement.
Revue QA : ✅ au tour 2 (sous-agent à contexte neuf ; lecture, stockage et migration : revue obligatoire, une session séparée `>>> REVUE` est possible). Tour 1 : 3 bloquants corrigés (un échec dû au disque ne marque plus la piste en échec ; « Actualiser » relit les échecs ; livraison et as-built), puis atomicité du retrait d'un dossier, annulation, appels natifs qui répondent toujours, casse de l'UUID, curseur en erreur, droit gardé pour un dossier ré-choisi, libellé du disque. Tour 2 : aucun bloquant ; corrigés : un arrêt ne relance plus les tags, fichier temporaire de pochette unique par appel, erreur de `availableDisks` pendant une lecture. Limites connues non corrigées : un `RemovableAccessException` arrête la passe pour tous les disques jusqu'à la prochaine reprise ; une disparition annoncée après l'échec d'une lecture peut la marquer en échec (relue sur « Actualiser ») ; `run()` rejoint une passe en cours sans tenir compte de `retryFailed` ; deux `refresh` simultanés (index et retour au premier plan) peuvent éteindre l'indicateur d'occupation trop tôt ; aucune lecture native n'est interruptible. Non vérifié : tout ce qui exige le Pixel et le SSD (D14).
Description de PR : titre `feat(library): add the removable-disk library with tags and artwork (MPL-037)`. What: SSD read through the Android folder picker (persisted read grant, scan by `DocumentsContract`, `fd://` handover to the engine), tags and artwork read inside the files in the background (`MediaMetadataRetriever`, one reduced JPEG per distinct image), Drift schema v2 with a tested migration, `RemovableIndexer` and `TagIndexer` in the domain, temporary screens (removable disks, artwork, greyed tracks of an absent disk, tag progress). Why: the SSD is the main source of the owner's library (D25) and MediaStore does not see it. How tested: format, analyses and 243 unit and widget tests green; release APK built; two review rounds; device: not tested (procedure in HOWTO section 13). Known gaps: UUID of the volume and tag throughput not measured on the Pixel; Kotlin glue and image handling have no unit tests (CLAUDE.md exception for native code, procedure in HOWTO); an ejection during a scan is not handled before MPL-035 and may get the app killed; no cover.jpg and no artwork in the notification; the limits listed in the QA review above.
Décisions prises en route : pas de colonne `tree_uri` ni de table `artworks` (droits gardés par Android, empreinte dans `tracks.artwork`) ; pistes internes existantes « en attente » à la migration ; `VolumeEvents.refresh()` ajouté au port ; pochettes hachées et écrites côté Kotlin (pas de nouvelle dépendance) ; « Actualiser » relit les échecs, le démarrage non ; fichiers dont le nom commence par `.` tous ignorés.
À valider (PO) : écarts des fiches (« Écarts constatés à la livraison » de FR-006, FR-007, BR-006, ADR-008, ADR-009). Passé à « À tester » le 2026-10-22 sur demande du propriétaire, malgré le ⚠️, pour faire le test et les mesures sur le Pixel (`HOWTO.md` §13).

### MPL-039
**Description.** Appliquer le nom définitif choisi par le propriétaire, **TuneShell** (D4, 2026-10-21), partout où le nom de travail « MusicPlayer » apparaît : nom visible, dépôt, identifiants techniques et documentation. Choix du propriétaire : tout renommer, identifiants compris (ADR-007).

**Inclus.**
- Nom visible : `appTitle` « TuneShell » dans tous les ARB (et `flutter gen-l10n`), `android:label` « TuneShell ».
- Identifiant Android : `applicationId` et `namespace` `net.trtl3.tuneshell` ; paquet Kotlin `net.trtl3.tuneshell` et dossier déplacé ; `MusicPlayerApplication` devient `TuneShellApplication`.
- Dart : paquet `tuneshell` (`pubspec.yaml`), imports `package:tuneshell/` dans `lib/`, `test/`, `integration_test/` et `test/architecture/` ; `MusicPlayerApp` devient `TuneShellApp`.
- Canaux : `net.trtl3.tuneshell/media_store` et canal de notification `net.trtl3.tuneshell.playback`.
- Documentation : titres et mentions de `README.md`, `PRD.md` (D4 au §9), `HOWTO.md` (nom du paquet dans les commandes `adb`), `CHANGELOG.md` (nouvelle entrée), `CLAUDE.md`, as-built des ADR qui citent les chemins Kotlin (ADR-005, ADR-006).
- Dépôt : le propriétaire renomme `music-player` en `tuneshell` sur GitHub ; mise à jour du remote du clone et des mentions du dépôt dans `CLAUDE.md` et le backlog.
- Deux commits annulables : `refactor` mécanique des identifiants, puis nom visible et documentation.

**Exclusions.** Snapshots figés de `docs/sprints/` ; historique Git ; blocs Livraison et entrées de `CHANGELOG.md` déjà écrits ; préfixe `MPL` des clés ; dépôt privé du prototype ; icône et identité graphique (MPL-016) ; nom du fichier de base Drift.

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Application renommée TuneShell
  Scénario: Nom visible sur le téléphone
    Soit le build release de TuneShell installé sur le Pixel
    Quand l'utilisateur regarde le lanceur, les applications récentes et la notification de lecture
    Alors l'application s'appelle "TuneShell"

  Scénario: Nouvel identifiant Android
    Soit l'ancienne application "net.trtl3.musicplayer" désinstallée
    Quand l'utilisateur installe TuneShell et l'ouvre pour la première fois
    Alors l'autorisation audio est demandée puis les dossiers sont proposés
    Et la bibliothèque s'indexe et une piste se lit, en arrière-plan comme au premier plan

  Scénario: Plus aucune trace du nom de travail
    Soit le dépôt après le renommage
    Quand on cherche "musicplayer" et "MusicPlayer" hors de docs/sprints/, de l'historique et des blocs Livraison déjà écrits
    Alors aucune occurrence n'est trouvée
    Et la vérification complète (format, analyses, tests) et check-repo.sh sont au vert

  Scénario: Dépôt renommé
    Soit le dépôt renommé "tuneshell" sur GitHub
    Quand on pousse la branche du ticket
    Alors le push passe par le nouveau remote
    Et la protection de main (protect-main) et la CI s'appliquent toujours
```

**Test appareil (Pixel, release).** Désinstaller `net.trtl3.musicplayer` ; installer TuneShell ; premier lancement (autorisation, dossiers, indexation), lecture, notification « TuneShell », écran verrouillé, touche média (`HOWTO.md` §12, étapes 1, 2 et 12 avec le nouveau paquet).

**Fiches liées.** ADR-007 (`Active`, validée par le propriétaire le 2026-10-21, `docs/technique/decisions/`). Aucune fiche UC/BR/FR modifiée : pas de changement de comportement. Utilise FR-003, FR-004, BR-004 (premier lancement et réindexation) et ADR-005, ADR-006 (as-built à mettre à jour).

**À valider (PO).** Aucun. Validés le 2026-10-21 : dossier local du clone renommé `tuneshell` ; ADR-007 ; préfixe `MPL` conservé ; dépôt du prototype inchangé ; nom disponible sur Google Play et l'App Store (vérifié par le propriétaire).

#### Livraison — 2026-10-22
Statut : ✅ fait
Résumé : application renommée TuneShell partout (ADR-007) : identifiant Android, `namespace` et paquet Kotlin `net.trtl3.tuneshell`, paquet Dart `tuneshell`, `TuneShellApplication` et `TuneShellApp`, canaux natifs, nom visible (libellé Android, `appTitle` dans les ARB), documentation ; dépôt GitHub renommé `tuneshell` par le propriétaire, remote et dossier local du clone mis à jour.
Fiches touchées : ADR-007 (as-built écrit) ; ADR-001, ADR-005, ADR-006 (as-built mis à jour : identifiant et chemins Kotlin) ; aucune fiche UC/BR/FR (pas de changement de comportement).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 158 tests passés ; `flutter gen-l10n` à jour ; markdownlint et `check-repo.sh` au vert ; `flutter build apk --release` → 77,8 Mo, paquet `net.trtl3.tuneshell`, libellé `TuneShell`, mêmes permissions, pas d'`INTERNET`. Scénarios : « Nom visible » et « Nouvel identifiant Android » sur le Pixel (ci-dessous) ; « Plus aucune trace du nom de travail » : recherche de `musicplayer`, `MusicPlayer`, `music-player` hors des zones historiques vide (restes légitimes : voir À valider) ; « Dépôt renommé » : push par `https://github.com/e7oi/tuneshell.git` OK, protection de `main` inchangée (PR, `code-checks`, ni suppression ni force-push) ; CI sur la PR : non encore vue.
Test appareil (Pixel, release) : Pixel 10 Pro, build release, 2026-10-22, par le propriétaire. `net.trtl3.musicplayer` désinstallée ; premier lancement de TuneShell (autorisation audio, dossiers, indexation), lecture, nom « TuneShell » dans le lanceur, les récents et la notification : OK. `HOWTO.md` §12 avec le nouveau paquet : étape 1 OK ; étape 2 OK sur 5 minutes au lieu de 15 (choix du propriétaire : le renommage ne touche pas la lecture), surveillée par adb : même processus, session `PLAYING`, service au premier plan `mediaPlayback`, une mise à jour de la session pendant la veille, journal des crashs vide ; étape 12 OK : touche du casque à froid → processus démarré par `MediaButtonReceiver`, rien ne joue, aucun message, bibliothèque affichée et piste lancée à l'ouverture ; logcat complet du passage sans `MissingPluginException`, exception de service au premier plan, `Fatal signal` ni ANR (sessions actives de Prime Video et Radio France fermées au préalable par `am force-stop`, avec l'accord du propriétaire).
Revue QA : ✅ (1 tour, sous-agent à contexte neuf ; identité Android touchée). Bloquant corrigé : as-built qui donnait le dépôt pour renommé avant qu'il le soit. Mineurs : phrase trompeuse sur la désinstallation (corrigée, `HOWTO.md` et ADR-007) ; entrée du `CHANGELOG.md` reportée après le test (écrite) ; le premier commit seul laisse la documentation en retard (sans effet en squash) ; scope `android` du premier commit trop étroit (titre de PR plus large). Non vérifié : CI sur la PR ; `integration_test/` sur l'appareil.
Description de PR : titre `feat(ui)!: rename the app to TuneShell (MPL-039)`. What: the final name TuneShell (D4) everywhere: Android application id and namespace `net.trtl3.tuneshell`, Kotlin package, Dart package `tuneshell`, `TuneShellApplication` and `TuneShellApp`, native channel names, launcher label and `appTitle` in every ARB file, documents and as-built (ADR-001, ADR-005, ADR-006, ADR-007); frozen sprint snapshots, history and the prototype procedures keep the working name. Why: the owner chose the name and asked for it everywhere, identifiers included, before anything is published (ADR-007). How tested: format, `flutter analyze`, `dart analyze` and 158 unit tests green; release APK built (77.8 MB, package `net.trtl3.tuneshell`, label TuneShell, no `INTERNET`); device: Pixel 10 Pro, release build, by the owner: old app uninstalled, first launch, playback, name in the launcher, recents and notification, HOWTO §12 steps 1, 2 (5 minutes) and 12 passed; push through the renamed repository. Known gaps: breaking change, TuneShell installs beside `net.trtl3.musicplayer` instead of replacing it (permission, folders and indexing again); the history keeps the working name.
Décisions prises en route : étape 2 raccourcie à 5 minutes (propriétaire) ; commande `flutter create` d'origine gardée dans `HOWTO.md`, annotée ; mémoire de Claude Code copiée vers le chemin du nouveau dossier.
À valider (PO) : aucun. Validés le 2026-10-22 : restes du nom de travail gardés volontairement acceptés (scénario « Plus aucune trace ») ; ruleset de `main` renommé `protect-main` par le propriétaire, conforme à `CLAUDE.md` et D17 ; ancien dossier de mémoire de Claude Code supprimé (les transcriptions de sessions restent en place).

### MPL-036
**Description.** Rendre la lecture utilisable hors de l'application : elle continue écran verrouillé et en arrière-plan, se commande depuis la notification, l'écran verrouillé et les touches média, et réagit aux appels, aux autres applications audio et au débranchement du casque. Cadrage du 2026-10-21, juste après MPL-018 (choix du propriétaire).

**Inclus.**
- `audio_service` : service au premier plan, session média, notification de lecture, écran verrouillé, touches média ; adaptateur sous `platform/media_session/` branché sur le `PlayerController` (FR-005, ADR-006).
- `MainActivity` hérite d'`AudioServiceActivity`, qui remplace l'objet `Shared` de MPL-018 ; canal MediaStore enregistré une fois par moteur (ADR-006).
- `audio_session` : port `AudioInterruptions` et règles de BR-005 dans un service du domaine, testé d'abord.
- Manifeste (service, récepteur des touches média, permissions) et `keep.xml` (MPL-013).
- Textes du canal de notification en ARB ; procédure sur le Pixel dans `HOWTO.md`.

**Exclusions.** Pochettes (MPL-037) ; Android Auto (MPL-005) ; reprise de la file après un redémarrage ; lecture aléatoire et répétition ; position et déplacement dans la piste dans l'écran de l'application (seule la notification les offre) ; écrans définitifs (MPL-016).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Lecture en arrière-plan et contrôles du système

  Scénario: Lecture écran verrouillé
    Soit une piste en lecture
    Quand l'utilisateur verrouille le téléphone pendant 15 minutes, téléphone débranché
    Alors la lecture continue et enchaîne les pistes

  Scénario: Commandes de la notification
    Soit une piste en lecture et la notification affichée
    Quand l'utilisateur touche "suivant" dans la notification
    Alors la piste suivante de la file démarre
    Et la notification et l'écran de l'application montrent la nouvelle piste

  Scénario: Touches média
    Soit une piste en lecture et un casque Bluetooth connecté
    Quand l'utilisateur appuie sur la touche lecture/pause du casque
    Alors la lecture se met en pause

  Scénario: Appel entrant
    Soit une piste en lecture
    Quand un appel arrive puis se termine sans autre commande de l'utilisateur
    Alors la lecture se met en pause pendant l'appel
    Et reprend à la fin de l'appel

  Scénario: Autre application audio
    Soit une piste en lecture
    Quand une autre application lance sa propre lecture
    Alors la lecture se met en pause et ne reprend pas d'elle-même

  Scénario: Casque débranché
    Soit une piste en lecture dans un casque
    Quand le casque est débranché
    Alors la lecture se met en pause

  Scénario: Arrêt
    Soit une piste en lecture
    Quand l'utilisateur touche "arrêt" dans la notification
    Alors la lecture s'arrête et la notification disparaît

  Scénario: Fermeture de l'application pendant la lecture
    Soit une piste en lecture
    Quand l'utilisateur fait le geste de retour puis retire l'application des applications récentes
    Alors la lecture continue sans plantage
    Et toucher la notification rouvre l'application sur la piste en cours
```

**Test appareil (Pixel, release).** Lecture écran verrouillé 15 minutes téléphone débranché, notification et écran verrouillé, touches d'un casque Bluetooth, appel entrant, autre application audio, débranchement du casque, atténuation pendant un guidage GPS (BR-005 règle 4), retour arrière et retrait des récentes. Procédure à écrire dans `HOWTO.md`.

**Fiches liées.** UC-002, FR-005, BR-005 (`docs/fonctionnel/`) ; ADR-006 (`docs/technique/decisions/`). Toutes `Active` (validées par le propriétaire le 2026-10-21). Utilise FR-001, BR-002, BR-003 et ADR-005 (`Active`).

**À valider (PO).** Aucun. Validés par le propriétaire le 2026-10-21 : focus audio et débranchement du casque inclus (BR-005) ; autorisation de notification déclarée sans être demandée (FR-005, exigence 11) ; commande « arrêt » (FR-005, exigence 2) ; reprise après un appel (BR-005, règle 3).

#### Livraison — 2026-10-21
Statut : ✅ fait
Résumé : lecture en arrière-plan par `audio_service` (service au premier plan, notification « Lecture », écran verrouillé, touches média) branchée sur le `PlayerController`, et interruptions par `audio_session` (focus audio, débranchement du casque) avec une politique du domaine testée d'abord. `MainActivity` hérite d'`AudioServiceActivity` ; `MusicPlayerApplication` crée le moteur d'`audio_service` au démarrage du processus, y branche le canal MediaStore et termine le processus quand `audio_service` détruit ce moteur. Test sur le Pixel : étapes 1 à 12 OK.
Fiches touchées : UC-002, FR-005, BR-005, ADR-006 : as-built écrits ; ADR-005 : as-built mis à jour ; ADR-005, ADR-006, FR-005 et `HOWTO.md` §12 (étape 12) mis à jour après le correctif du démarrage à froid ; règle 3 de BR-005 complétée après validation du propriétaire (déplacement dans la piste pendant une interruption).
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 158 tests passés (`test/domain/playback/interruption_policy_test.dart` : BR-005 ; `test/platform/player_audio_handler_test.dart` et `audio_session_interruptions_test.dart` : FR-005, classement des événements). `flutter gen-l10n` sans écart ; markdownlint et `check-repo.sh` au vert ; `flutter build apk --release` → 77,8 Mo, permissions `WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK`, `POST_NOTIFICATIONS` ajoutées, pas d'`INTERNET`, 7 icônes `audio_service_*` présentes. Scénarios Gherkin de l'appareil : `HOWTO.md` §12.
Test appareil (Pixel, release) : Pixel 10 Pro, build release, 2026-10-21, procédure `HOWTO.md` §12, par le propriétaire. Étapes 1, 3, 4, 6, 9, 10, 11 : OK. Étape 8 : OK (pause au débranchement, pas de reprise après une déconnexion puis une reconnexion Bluetooth) ; la lecture reprend quand l'écouteur est remis à l'oreille (voir À valider). Étape 12 : KO sur le premier build — la touche média à froid démarrait le moteur sans canal MediaStore (`MissingPluginException` dans `LibraryController.start`), puis l'application restait sur l'écran de chargement à l'ouverture ; corrigé (`fix(playback): wire the engine on a cold media button start`), puis OK sur le build corrigé : rien ne joue, aucun message, la bibliothèque s'affiche et une piste se lance ; aucun crash ni ANR dans la `dropbox` du système ; logcat du passage à froid perdu (tampon tourné), absence de `MissingPluginException` non vérifiée sur ce passage. Étape 2 : OK sur le build corrigé (téléphone débranché, verrouillé 15 min de 21:02 à 21:17, surveillé par adb en Wi-Fi chaque minute : même processus, session `PLAYING`, service au premier plan, appareil en veille, au moins un enchaînement de piste pendant la veille, journal des crashs vide ; lecteur, piste et commandes de l'écran verrouillé fonctionnels selon le propriétaire). Étape 5 : OK sur le build corrigé (appels réels, surveillés par adb) : pause au décroché et reprise automatique au raccrochage ; « lecture » touché pendant l'appel : rien ne joue, pas de reprise au raccrochage (BR-005, règles 1 et 3) ; l'essai « pause pendant l'appel » est impossible (l'application est déjà en pause), procédure corrigée ; relance depuis la notification en arrière-plan : service au premier plan (`isForeground=true`, type `0x2`) ; démarrages du service au premier plan en arrière-plan autorisés par Android (`Background started FGS: Allowed`, dont un depuis l'état en cache), aucune exception. Non vu directement : l'état du service au premier plan à l'instant de la reprise automatique (logcat tourné). Étape 7 : OK (guidage Google Maps : deux annonces, focus perdu en `LOSS_TRANSIENT_CAN_DUCK`, volume baissé pendant l'annonce selon le propriétaire, lecture toujours `PLAYING` ; BR-005, règle 4 vérifiée). Étapes 1, 3 à 11 faites sur le build précédent le correctif, qui ne touche que le démarrage du processus. Émulateur Android 16, release, par adb : service au premier plan `mediaPlayback`, notification, session `PLAYING` avec titre et « arrêt », focus `USAGE_MEDIA`, touches média, perte passagère puis reprise (préviseur de YouTube Music), retour arrière, retrait des récentes, arrêt, changement de piste sans coupure de la session, arrêt après retour arrière puis redémarrage : OK, aucun plantage.
Revue QA : ✅ (3 tours, sous-agent à contexte neuf ; 3e tour sans bloquant ; lecture, revue obligatoire : une session séparée `>>> REVUE` est possible). Corrigés : demande de focus mise en cache par `audio_session` (un second « lecture » pendant un appel jouait par-dessus), événements traités en série, erreur qui arrêtait la politique, session et focus gardés pendant un changement de piste, moteur détruit par `audio_service` sous un mpv vivant, tests manquants (classement, artiste, album, durée), tests dépendants du temps. Restants : fenêtre étroite de fermeture au lancement. 3e tour (correctif du démarrage à froid) : aucun bloquant ; en-tête de commit trop long et bloc Livraison en retard, corrigés ; remarques : l'ordre canal / premier appel Dart repose sur le fait que le moteur poste ses tâches (variante possible : créer le moteur soi-même et le mettre en cache avant de lancer Dart, non retenue car le correctif est vérifié sur le Pixel) ; tout futur point d'entrée Android (récepteur, worker) démarrera aussi le moteur et `main()`. Non vérifié : service au premier plan à l'instant exact de la reprise automatique après un appel ; démarrage par le navigateur de médias de System UI ; mode « Ne pas conserver les activités ».
Description de PR : titre `feat(playback): add background playback and system controls (MPL-036)`. What: `audio_service` foreground media service, notification, lock-screen controls and media buttons, routed to the `PlayerController` by a `BaseAudioHandler` under `platform/media_session/`; audio focus and headphone unplugging through `audio_session` behind a new `AudioInterruptions` port, with the BR-005 rules in a domain `InterruptionPolicy`; `MainActivity` extends `AudioServiceActivity`; a `MusicPlayerApplication` creates the audio_service engine when the process starts (it replaces the shared engine of MPL-018), registers the MediaStore channel on it, so that a media button that starts the app cold no longer leaves the library loading, and ends the process when audio_service destroys that engine; `keep.xml` for the notification icons; notification channel texts in ARB; `POST_NOTIFICATIONS` declared, never requested. Why: playback has to go on and be controlled outside the app, and must not play over a call or out of the speaker (UC-002, FR-005, BR-005, ADR-006). How tested: format, `flutter analyze`, `dart analyze` and 158 unit tests green; release APK built (77.8 MB, no `INTERNET`, icons kept); emulator (Android 16, release) over adb: foreground service, notification, session, focus, media keys, transient focus loss and resume, back, task removal, stop, track change; device: Pixel 10 Pro, release build, HOWTO §12 by the owner: steps 1-12 passed (steps 2, 5, 7 and 12 on the build with the cold-start fix). Known gaps: the foreground state at the very moment of the automatic resume after a call was not observed (logcat rotated), though Android allowed every background foreground-service start; seeking during an interruption does not cancel the resume (BR-005 rule 3, as the owner decided); new transitive dependencies `flutter_cache_manager`, `http`, `sqflite` (for remote artwork, unused) to review in MPL-026; Kotlin glue without unit tests (CLAUDE.md exception).
Décisions prises en route : moteur d'`audio_service` créé et branché dans une classe `Application` (le processus peut démarrer sans activité) ; processus terminé quand `audio_service` détruit son moteur (mpv ne peut pas être libéré sans l'isolat Dart) ; délai de 0,5 s avant de libérer la session et le focus à l'arrêt, pour le changement de piste ; une demande de focus en échec compte comme un refus.
À valider (PO) : aucun. Validés le 2026-10-21 : un « lecture » refusé pendant un appel annule la reprise (BR-005, règle 3, précisée) ; reprise commandée par un écouteur à détection du port acceptée (BR-005, règle 5, précisée) ; section Décision d'ADR-006 révisée (moteur et canal MediaStore branchés par `MusicPlayerApplication`) ; déplacement dans la piste pendant une interruption sans effet sur la reprise (BR-005, règle 3) ; ligne de `CLAUDE.md` sur la permission de notification alignée sur FR-005, exigence 11.

### MPL-018
**Description.** Rendre la bibliothèque du stockage interne réelle : indexer les pistes du téléphone dans la base, les afficher dans une liste minimale et en lire une avec le `PlayerController` de MPL-017. Cadrage du 2026-10-15 : MPL-018 découpé en trois tickets (MPL-018, MPL-037, MPL-038), choix du propriétaire.

**Inclus.**
- Base Drift, schéma v1 (disques, pistes), port `LibraryRepository` (ADR-004).
- Choix des dossiers du stockage interne à indexer, `Music/` proposé par défaut ; indexation par MediaStore de ces dossiers, au démarrage et sur demande, sans lecture des tags (FR-003, BR-004).
- Autorisation `READ_MEDIA_AUDIO` en natif (FR-004).
- Canal natif MediaStore, `TrackSourceOpener` et `VolumeEvents` du stockage interne, câblage du `PlayerController` dans `app/providers/` ; `minSdk` 30 (ADR-005).
- Liste minimale des pistes et barre de lecture temporaire, textes en ARB (UC-001).

**Exclusions.** SSD par SAF, tags lus dans les fichiers, pochettes, test à 10 000 pistes (MPL-037) ; réassociation et retrait d'un disque (MPL-038) ; recherche, tri, filtres ; écrans définitifs (MPL-016) ; notification et arrière-plan (MPL-036) ; éjection (MPL-035).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Bibliothèque du stockage interne

  Scénario: Premier lancement avec autorisation
    Soit l'application installée pour la première fois et des fichiers audio dans le stockage interne
    Quand l'utilisateur ouvre l'application et accepte l'accès aux fichiers audio
    Alors l'indexation démarre en arrière-plan
    Et la liste affiche les pistes du stockage interne

  Scénario: Choix des dossiers au premier lancement
    Soit l'accès accordé, un dossier "Music" et un dossier de messagerie contenant de l'audio
    Quand la liste des dossiers s'affiche
    Alors "Music" est coché et le dossier de messagerie ne l'est pas
    Et seules les pistes des dossiers cochés sont indexées après confirmation

  Scénario: Dossier décoché
    Soit deux dossiers cochés et leurs pistes indexées
    Quand l'utilisateur décoche l'un des deux
    Alors les pistes de ce dossier disparaissent de la bibliothèque
    Et celles de l'autre dossier restent, avec la même identité interne

  Scénario: Autorisation refusée
    Soit l'accès aux fichiers audio refusé
    Quand l'application s'ouvre
    Alors un message explique pourquoi l'accès est nécessaire
    Et un bouton redemande l'accès, ou ouvre les réglages si Android ne le propose plus

  Scénario: Lecture d'une piste de la liste
    Soit la liste des pistes affichée
    Quand l'utilisateur touche la troisième piste
    Alors la lecture démarre sur cette piste
    Et la file contient toute la liste dans l'ordre affiché

  Scénario: Fichier ajouté
    Soit une piste indexée et un nouveau fichier audio copié dans le stockage interne
    Quand l'utilisateur actualise la bibliothèque
    Alors la nouvelle piste apparaît
    Et l'identité interne de la piste déjà indexée est inchangée

  Scénario: Informations modifiées
    Soit une piste indexée dont le fichier a été modifié
    Quand la bibliothèque est réindexée
    Alors ses informations sont mises à jour
    Et son identité interne est inchangée

  Scénario: Fichier supprimé
    Soit une piste indexée dont le fichier a été supprimé
    Quand la bibliothèque est réindexée
    Alors la piste disparaît de la bibliothèque

  Scénario: Titre absent
    Soit un fichier sans titre dans MediaStore
    Quand la liste s'affiche
    Alors la piste apparaît sous le nom de son fichier

  Scénario: Indexation sans blocage
    Soit une indexation en cours
    Quand l'utilisateur fait défiler la liste ou met la lecture en pause
    Alors l'écran répond pendant l'indexation
```

**Test appareil (Pixel, release).** Premier lancement (autorisation accordée puis refusée), indexation de la bibliothèque réelle, lecture d'une piste, ajout et suppression d'un fichier puis « Actualiser ». Procédure à écrire dans `HOWTO.md`.

**Fiches liées.** UC-001, FR-003, FR-004, BR-004 (`docs/fonctionnel/`) ; ADR-004, ADR-005 (`docs/technique/decisions/`). Toutes `Active` (validées par le propriétaire le 2026-10-15 ; FR-003, UC-001 et ADR-004 après révision pour le choix des dossiers). Utilise FR-001, BR-001 à BR-003 (`Active`).

**À valider (PO).** Aucun. Validés par le propriétaire le 2026-10-21 et devenus des règles : garde-fou contre un résultat vide de MediaStore (FR-003, exigence 8) ; « dialogue d'abord, puis réglages » (FR-004, exigence 4). Réponses reportées (2026-10-15) : `minSdk` 30 accepté (ADR-005) ; pochettes rattachées à MPL-037.

#### Livraison — 2026-10-21
Statut : ✅ fait
Résumé : bibliothèque du stockage interne : base Drift (schéma v1), choix des dossiers (`Music/` par défaut), indexation par MediaStore, autorisation `READ_MEDIA_AUDIO` en natif, écran temporaire de la bibliothèque et barre de lecture branchés sur le `PlayerController`. Le test sur le Pixel a révélé des plantages de mpv à la fermeture de l'activité : `MainActivity` garde désormais un seul moteur Flutter pour le processus.
Fiches touchées : UC-001, FR-003, FR-004, BR-004, ADR-004, ADR-005 : as-built mis à jour ; FR-003 (exigence 8) et FR-004 (exigence 4) révisées après validation du propriétaire (2026-10-21). Nouveau document : `docs/dependency-exceptions.md`.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 129 tests passés. Scénarios Gherkin couverts par `test/features/library/` (premier lancement, autorisation refusée, choix et décochage des dossiers, lecture avec la file dans l'ordre affiché), `test/domain/library/` (ajout, modification, suppression, indexation sans blocage) et `test/data/db/` (identité des pistes). `flutter gen-l10n`, `build_runner` et `drift_dev make-migrations` sans écart ; `check-repo.sh` et markdownlint au vert ; `flutter build apk --release` → 75,9 Mo, `READ_MEDIA_AUDIO` et `READ_EXTERNAL_STORAGE` (jusqu'à l'API 32), pas d'`INTERNET`, `minSdk` 30. Contrat `media_kit` sur le Pixel (`flutter drive --profile`) : 8 réussis, 2 sautés (source par descripteur, hors SSD).
Test appareil (Pixel 10 Pro, Android 17, release, environ 2 600 pistes) : `HOWTO.md` §11, étapes 1 à 10 OK le 2026-10-21 (propriétaire ; étapes 7 et 8 avec un fichier de test placé et retiré par adb, l'étape 8 vérifiée par adb). Plantages de mpv constatés (`SIGSEGV` dans `mpv/mpv core` et `mpv/opener`, rappel de réveil libéré) et deux pistes jouées en même temps, après une fermeture de l'activité par le geste ou la touche retour : reproduits par adb, corrigés, puis rejoués par adb sur la build finale (geste et touche retour pendant la lecture, accueil, réouverture, changement de piste : une seule sortie audio, aucun plantage). Parcours d'autorisation repris par adb avec le nouveau canal (retrait, nouvelle demande et accord, refus définitif puis réglages) : OK. Étape 11 (retour arrière pendant la lecture) par le propriétaire sur la build finale : OK le 2026-10-21.
Revue QA : ✅ (implémentation : 2 tours ; correctif du moteur partagé : 1 tour, sous-agent à contexte neuf ; lecture, autorisations et base de données, revue obligatoire : une session séparée `>>> REVUE` est possible). Corrigés au dernier tour : moteur détruit si un intent le demande (`shouldDestroyEngineWithHost`), demande d'autorisation pendant un changement de configuration, résultat d'autorisation venant d'une autre instance de l'activité, `openAppSettings` sans activité, as-built et bloc Livraison. Limites restantes : dossiers proposés au premier niveau seulement ; deux instances de l'activité (lancement explicite par une autre application) partagent un moteur et la première montre un écran vide. Non vérifié par la revue : comportements sur appareil (vérifiés depuis par adb, voir ci-dessus), compilation Kotlin (faite depuis par la build release).
Description de PR : titre `feat(library): add the internal-storage library (MPL-018)`. What: Drift database (schema v1: disks, chosen folders, tracks) behind a `LibraryRepository` port; folder choice of the internal storage from MediaStore (top-level folders, Music by default); indexing that keeps track identities across rescans (BR-004), refusing an empty MediaStore result while tracks exist; a MediaStore and permission channel written in Kotlin (no plugin); internal-storage `TrackSourceOpener` and `VolumeEvents`; a temporary library screen and playback bar wired to the `PlayerController`; one Flutter engine per process, provided by `MainActivity`, so that closing the activity no longer kills the Dart isolate under a running mpv (part of MPL-036 brought forward, owner decision of 2026-10-21); `minSdk` 30; CI check of generated Drift code and schema. Why: MPL-018 as split on 2026-10-15; the app can now play real tracks; the Pixel test showed mpv crashes and two simultaneous players after a back gesture. How tested: format, `flutter analyze`, `dart analyze` and 129 unit and widget tests green locally; Drift tests on an in-memory database; release APK built (75.9 MB, no `INTERNET`); device: Pixel 10 Pro, Android 17, release build, HOWTO §11 steps 1-11 passed by the owner (step 11 on the final build); back gesture, back key and home during playback replayed over adb on the final build (one audio output, no crash); permission flows replayed over adb. Known gaps: without a foreground service Android may stop the app in the background (MPL-036); folders are offered at the top level only; a second activity instance launched by another app shows a blank screen; `build_runner` held at 2.16.2 and `sqlite3_flutter_libs` 0.6.0+eol pulled by `drift_flutter` (`docs/dependency-exceptions.md`); Kotlin glue has no unit test (CLAUDE.md exception).
Décisions prises en route : dossiers proposés au premier niveau du stockage interne ; `driftDatabase()` de `drift_flutter` pour ouvrir la base ; état « jamais demandé » ajouté à l'autorisation pour ne demander qu'au premier lancement ; deux dépendances en dérogation (`docs/dependency-exceptions.md`) ; un seul moteur Flutter par processus dès MPL-018 et MPL-036 juste après (choix du propriétaire, ligne « À numéroter » dans Décisions).
À valider (PO) : aucun. Garde-fou MediaStore vide (FR-003) et « dialogue d'abord, puis réglages » (FR-004) validés le 2026-10-21.

### MPL-017
**Description.** Poser le projet Flutter de production et le cœur de lecture indépendant du moteur, avec une CI minimale qui permet au code d'arriver sur `main`. Cadrage du 2026-10-15, périmètre découpé validé par le propriétaire.

**Inclus.**
- Projet Flutter à la racine, Android seulement, versions épinglées, `.gitignore`, `HOWTO.md` §2 mis à jour (ADR-001).
- Tests d'architecture (`test/architecture/`) pour les règles de dépendance de `CLAUDE.md`.
- Job `code-checks` (format, analyse, tests) et Dependabot `pub` (ADR-003).
- Ports `AudioEngine`, `VolumeEvents` et `TrackSourceOpener`, avec leurs fakes ; suite de contrat `AudioEngine` ; adaptateur `media_kit` (ADR-002).
- `PlayerController` : commandes de FR-001, retrait d'une piste de la file (FR-002), saut des pistes indisponibles (BR-001), éjection (BR-002), problèmes du moteur (BR-003).

**Exclusions.** Écouteur natif d'éjection et test de retrait sur le Pixel (MPL-035) ; réassociation d'un disque, base Drift, parcours et tags (MPL-018) ; ouverture réelle des pistes MediaStore et SAF (MPL-018, MPL-035) ; notification et arrière-plan (`audio_service`, MPL-036) ; interface (MPL-016) ; CI complète (MPL-026) ; Windows et macOS (MPL-014).

**Critères d'acceptation.**
```gherkin
# language: fr
Fonctionnalité: Fondations du projet de production

  Scénario: Le code ne peut pas arriver sur main sans contrôles
    Soit une pull request qui modifie du code Dart
    Quand la CI s'exécute
    Alors le job "code-checks" lance le format, l'analyse stricte et les tests
    Et il échoue si l'une de ces étapes échoue

  Scénario: Une règle de dépendance est violée
    Soit un fichier de "lib/domain/" qui importe "package:flutter"
    Quand les tests d'architecture s'exécutent
    Alors ils échouent en citant le fichier et l'import interdit

  Scénario: Le moteur respecte son contrat
    Soit la suite de contrat AudioEngine
    Quand elle s'exécute contre le fake en CI et contre l'adaptateur media_kit sur le Pixel
    Alors open ne démarre pas la lecture
    Et completed est émis une seule fois par piste
    Et stop rend la main après la libération des ressources et peut être rappelé sans effet

  Scénario: Enchaînement des pistes
    Soit une file de trois pistes disponibles et la lecture lancée sur la première
    Quand la première piste se termine
    Alors la deuxième piste est chargée et lue
    Et l'intention de lecture reste vraie

  Scénario: Pistes d'un disque absent sautées
    Soit une file A, B, C, D où B et C sont sur un disque indisponible
    Quand A se termine
    Alors D est chargée et lue
    Et un seul signalement indique 2 pistes ignorées et le disque concerné
    Et le moteur n'a jamais reçu B ni C

  Scénario: Aucune piste disponible
    Soit une file dont toutes les pistes sont sur un disque indisponible
    Quand la lecture est demandée
    Alors rien n'est chargé et la lecture reste arrêtée
    Et le signalement indique le nombre de pistes ignorées

  Scénario: Éjection du disque de la piste en cours
    Soit une piste du disque S en cours de lecture
    Quand l'éjection du disque S est annoncée
    Alors le moteur est arrêté et son arrêt terminé
    Et seulement ensuite le disque S est marqué indisponible
    Et la lecture reste arrêtée sur la piste éjectée, avec un signalement

  Scénario: Éjection d'un autre disque
    Soit une piste du stockage interne en cours de lecture et un disque S présent
    Quand l'éjection du disque S est annoncée
    Alors la lecture continue
    Et les pistes de S seront sautées

  Scénario: Échec du moteur sur une piste
    Soit une file A, B et la lecture de A
    Quand le moteur signale un échec sur A
    Alors l'échec est signalé avec la piste concernée
    Et B est chargée et lue

  Scénario: Échecs consécutifs
    Soit une file dont les 3 premières pistes échouent
    Quand le moteur signale le 3e échec consécutif
    Alors la lecture s'arrête avec un signalement

  Scénario: Piste précédente
    Soit la lecture de B dans une file A, B
    Quand "précédent" est demandé à plus de 3 s de lecture
    Alors B reprend au début
    Quand "précédent" est demandé à moins de 3 s de lecture
    Alors A est chargée et lue

  Scénario: Retrait d'une piste de la file
    Soit une file A, B, C et la lecture de A
    Quand B est retirée de la file
    Alors la file devient A, C
    Et A continue d'être lue

  Scénario: Retrait de la piste en cours
    Soit une file A, B, C et la lecture de B
    Quand B est retirée de la file
    Alors C est chargée et lue

  Scénario: Retrait de la seule piste
    Soit une file A et la lecture de A
    Quand A est retirée de la file
    Alors le moteur est arrêté et la file est vide

  Scénario: Avertissement du moteur
    Soit la lecture de A
    Quand le moteur signale un avertissement
    Alors l'état du lecteur ne change pas
    Et l'avertissement est compté
```

**Test appareil (Pixel, release).** Suite de contrat contre l'adaptateur `media_kit` (`flutter test integration_test`) ; l'application se lance en build release.

**Fiches liées.** FR-001, BR-001, BR-002, BR-003 (`docs/fonctionnel/`) ; ADR-001, ADR-002, ADR-003 (`docs/technique/decisions/`) : `Active` (validées par le propriétaire le 2026-10-15). FR-002 (retrait d'une piste de la file, ajoutée le 2026-10-15) : `Active` (validée le 2026-10-15).

**À valider (PO).**
- Aucun. Réponses du propriétaire (2026-10-15) reportées dans les fiches ; `code-checks` est un contrôle requis de `protect-main` depuis le 2026-10-15.


#### Livraison — 2026-10-15
Statut : ⚠️ partiel
Résumé : projet Flutter de production à la racine (Flutter 3.47.7, Android), tests d'architecture, job CI `code-checks`, ports `AudioEngine` / `VolumeEvents` / `TrackSourceOpener` avec fakes et contrat exécutable, `PlayerController` (FR-001, FR-002, BR-001 à BR-003), adaptateur `media_kit`. Rien n'a tourné sur le Pixel ; deux tours de revue QA, points restants ci-dessous.
Fiches touchées : FR-001, FR-002, BR-001, BR-002, BR-003, ADR-001, ADR-002, ADR-003 : as-built mis à jour ; lignes « À valider » ajoutées à FR-002, BR-002, BR-003.
Vérification : `dart format --set-exit-if-changed . && flutter analyze --fatal-infos && dart analyze --fatal-infos && flutter test` → 0 fichier modifié, aucune anomalie, 62 tests passés (scénarios Gherkin du ticket couverts par le groupe correspondant de `test/domain/playback/player_controller_test.dart`, le contrat sur le fake et les tests d'architecture) ; `flutter gen-l10n` sans écart, aucune clé manquante ; `.github/scripts/check-repo.sh` au vert ; `flutter build apk --release` → APK de 64,5 Mo sans permission `INTERNET`. Job `code-checks` sur GitHub : au vert sur la PR #7 (2 min 41 s), comme les contrôles de `docs-ci`.
Test appareil (Pixel, release) : lancement de l'application fait (2026-10-15, propriétaire) : l'écran d'accueil affiche « La bibliothèque apparaîtra ici. » ; contrat `media_kit` (`HOWTO.md` §10) passé le 2026-10-15 en mode profile (`flutter drive --profile`, lancé par Claude Code sur le Pixel) : `All tests passed.` ; `flutter drive` refuse la release, le profile est compilé en natif (AOT). Messages `libOpenSLES: Configuration error: unknown key` dans la sortie, sans effet sur les tests. Non testés sur appareil : éjection, descripteurs `fd://`, lecture en arrière-plan (hors périmètre).
Revue QA : ⚠️ (2 tours, sous-agent à contexte neuf ; lecture et stockage, revue obligatoire : une session séparée `>>> REVUE` est possible). Corrigés : marche arrière bloquée sur une piste illisible, libération d'un descripteur que mpv pouvait encore lire (`idle-active` passe à vrai avant la fermeture du fichier, vérifié dans les sources de mpv v0.39.0 ; `stop()` attend désormais la propriété `path`), compteur d'échecs après arrêt, classement des journaux, traçabilité, en-tête de commit. Restants : délai de 5 s de `stop()` (« À valider » BR-002) ; « précédent » vers une piste illisible (« À valider » BR-003) ; un échec d'ouverture invisible à la fois sur `idle-active` et dans les journaux bloquerait la lecture (risque résiduel, ADR-002) ; une position tardive de la piste précédente peut encore fausser « précédent » (mineur, sans test). Non vérifié par la revue : tout comportement sur appareil (contrat `media_kit` et fichier illisible passés depuis sur le Pixel, en mode profile ; éjection et marge avant l'arrêt par Android non testées), exécution du job sur GitHub.
Description de PR : titre `feat(playback): add production foundations and PlayerController (MPL-017)`. What: Flutter project at the repository root (Flutter 3.47.7, Android only, Gradle 9.3.1, AGP 9.1.1, Kotlin 2.4.0), architecture tests for the CLAUDE.md dependency rules, a minimal `code-checks` CI job and pub Dependabot updates, the `AudioEngine`, `VolumeEvents` and `TrackSourceOpener` ports with fakes and an executable engine contract, an engine-independent `PlayerController` (queue commands, track removal, skipping tracks of absent disks, ejection handling, failure handling), and a `media_kit` adapter. Why: D2 and D3, the MPL-017 scope agreed on 2026-10-15; no code may reach `main` without a code CI job. How tested: format, `flutter analyze`, `dart analyze` and 62 unit and widget tests green locally; release APK built (no `INTERNET` permission); device: Pixel 10 Pro, the app starts in a release build and shows the localized placeholder; the `media_kit` engine contract passes in profile mode (`flutter drive --profile`, HOWTO §10; `flutter drive` refuses release mode). Known gaps: ejection and `fd://` descriptors are not tested on the device (MPL-035); no provider wiring for the controller until the `VolumeEvents` and `TrackSourceOpener` adapters exist (MPL-035, MPL-018); `stop()` may return with a descriptor still open after a 5 s timeout (owner decision pending); end-file is inferred from `idle-active` because `media_kit` does not expose it; libmpv is downloaded at build time without a checksum (MPL-026); `keep.xml` waits for `audio_service` (MPL-036).
Décisions prises en route : Flutter mis à jour de 3.47.6 à 3.47.7 sur le Mac (accord du propriétaire, D30) ; identifiant Android `net.trtl3.musicplayer`, le même que le prototype (choix du propriétaire, ligne proposée dans Décisions) ; AGP 9.1.1 plutôt que 9.2.x (hors de la table de compatibilité de Flutter 3.47.7) ; `dart analyze` ajouté en CI, car `flutter analyze` n'exécute pas le plugin `riverpod_lint` ; `CLAUDE.md` (Outillage, Définition de « terminé ») mis à jour avec `dart analyze` et `flutter drive` (accord du propriétaire ; `--release` corrigé en `--profile` après l'essai sur le Pixel) ; contrat sur appareil lancé par `flutter drive --profile`, car `flutter test integration_test` ne compile qu'en debug et `flutter drive` refuse la release.
À valider (PO) : aucun. Les lignes « À valider » de FR-002, BR-002 et BR-003 ont été validées par le propriétaire le 2026-10-15 et sont devenues des règles (FR-002 exigence 7, BR-002 règle 7, BR-003 règles 3 et 4)

### MPL-029
**Détails — MPL-029.** Désactivé par défaut, opt-in par fonction (pochettes, paroles) ; cache local ; variante de build séparée (`offline` sans `INTERNET`, `enrichi` avec) ; objectif 4 du PRD reformulé. Risques : une requête révèle l'écoute à un tiers ; conditions d'usage et licences des sources (MusicBrainz, Cover Art Archive, LRCLIB, Wikimedia) **non vérifiées** ; le gabarit Flutter déclare `INTERNET` en debug/profile, donc une fonction en ligne ne se valide qu'en build release (D14). API Spotify/Deezer écartées (D9).

## Terminés
| Clé | Titre | Clos le | Note |
|---|---|---|---|
| MPL-002 | Prototype audio Android | 07/10/2026 | Clos (07/10/2026) |
| MPL-017 | Fondations du projet de production : projet Flutter, CI minimale, `PlayerController`, adaptateur `media_kit` | 15/10/2026 | Validé par le propriétaire, PR #7 fusionnée (15/10/2026). Pixel 10 Pro : application lancée en build release ; contrat `media_kit` passé en mode profile. Non testés sur appareil : éjection et descripteurs `fd://` (MPL-035) |
| MPL-018 | Bibliothèque du stockage interne : base Drift, choix des dossiers et indexation par MediaStore, autorisation `READ_MEDIA_AUDIO`, liste et barre de lecture minimales, moteur Flutter unique par processus | 21/10/2026 | Validé par le propriétaire, PR #9 fusionnée (21/10/2026). Pixel 10 Pro, Android 17, release : `HOWTO.md` §11, étapes 1 à 11 OK ; plantages de mpv à la fermeture de l'activité corrigés |
| MPL-036 | Lecture en arrière-plan et contrôles du système (`audio_service`), interruptions (`audio_session`), moteur branché par `MusicPlayerApplication` | 21/10/2026 | Validé par le propriétaire, PR #10 fusionnée (21/10/2026). Pixel 10 Pro, release : `HOWTO.md` §12, étapes 1 à 12 OK ; touche média à froid corrigée pendant le test (écran de chargement bloqué) ; non observé : état du service au premier plan à l'instant exact de la reprise après un appel |
| MPL-039 | Renommer l'application en TuneShell : nom visible, dépôt GitHub, identifiant Android `net.trtl3.tuneshell`, paquets Kotlin et Dart, canaux natifs, documentation | 22/10/2026 | Validé par le propriétaire, PR #12 fusionnée (22/10/2026). Pixel 10 Pro, release : ancienne application désinstallée, premier lancement, nom « TuneShell » partout, `HOWTO.md` §12 étapes 1, 2 (5 minutes) et 12 OK ; dépôt et dossier local renommés `tuneshell` |
| MPL-037 | Bibliothèque d'un disque amovible (SSD par SAF) : sélecteur de dossiers, droit persistant, parcours, lecture par `fd://`, tags et pochettes lus dans les fichiers (SSD et stockage interne), schéma Drift v2, écrans temporaires | 23/10/2026 | Validé par le propriétaire, PR #15 fusionnée (23/10/2026). Pixel 10 Pro, SSD exFAT, release : étapes de `HOWTO.md` §13 faites avec 7 562 pistes (tags à ≈ 38 fichiers/s à 2 lectures en parallèle) ; non testés : redémarrage du téléphone, fichiers `._` et `.nomedia`, débranchement pendant l'actualisation ; limites connues dans le bloc Livraison |
| MPL-016 | Fondations du design (lot 0 de la conception Claude Design v0.4) : dossier de conception intégré, thème clair et sombre et jetons, polices Manrope et Inter embarquées, navigation à 4 onglets adaptative, huit composants réutilisables avec galerie en debug et profile, dossier `lib/ui/` | 23/10/2026 | Validé par le propriétaire, PR #16 fusionnée (23/10/2026). Pixel 10 Pro, release et profile : thème clair et sombre suivant le système, 4 onglets, retour système, rail en paysage ; retour depuis « Dossiers de musique » et rail avec encoche corrigés pendant le test ; non testés : TalkBack, texte à 200 %, fluidité mesurée, vibration ressentie à la main ; limites connues dans le bloc Livraison |
| MPL-045 | Design lot 2 — Bibliothèque : liste de pistes refaite (en-tête et pastilles, bandeaux dans le flux, repère de source par disque en schéma v3, tri sans accents, index alphabétique, bouton « En cours », états vides) | 23/10/2026 | Validé par le propriétaire, PR #17 fusionnée (23/10/2026). Pixel 10 Pro, release : migration v2→v3, repères, bandeau, masquage, piste grisée, saut de lecture, index, bouton, paysage, 200 % et libellés TalkBack OK ; non vus : voix et gestes TalkBack, fluidité en profile, retour du bandeau masqué. Limite : la liste ne suit pas en direct un branchement ou un retrait de disque avant MPL-035 |
| MPL-057 | Notification et écran verrouillé : titre, artiste, album et pochette (la carte des pistes de la session média n'était jamais abonnée à la base ; `refreshItem` réaffiche la piste quand la bibliothèque change ; pochette par `artUri`) | 28/10/2026 | Validé par le propriétaire après test sur le Pixel (release), PR 22. Non vu sur l'appareil : piste sans aucune étiquette, lancement à froid avant la lecture des étiquettes ; coût de la carte pendant l'indexation à surveiller |
| MPL-055 | Recherche dans les listes Pistes, Albums et Artistes : champ de recherche à la place de la loupe grisée, filtre en mémoire sans casse ni accents (tous les mots), une recherche par vue gardée entre onglets et détails, « N résultats », « Aucun résultat » avec « Effacer la recherche », Retour qui ferme la recherche, file = résultats avec provenance « Recherche · … » (`SearchField`, ADR-018) | 28/10/2026 | Validé par le propriétaire après test sur le Pixel (release), PR 23. Limites : une bibliothèque qui se vide avec la recherche ouverte laisse une recherche invisible que le premier Retour ferme ; le libellé de tri n'est pas lu par TalkBack pendant une recherche ; TalkBack et texte à 200 % reportés à MPL-049 |
| MPL-053 | « Reprendre là où j'en étais » : la file, la piste, la position, l'aléatoire (avec son ordre d'origine) et la répétition sont enregistrés (schéma v5) et rétablis au lancement, en pause, sans son ni notification avant « Lecture » ; interrupteur dans Réglages (UC-011, BR-012, FR-028, ADR-019) | 28/10/2026 | Validé par le propriétaire après test sur le Pixel (release), PR 27. Essais par adb : arrêt forcé, retrait des récentes, modes, réglage. Non essayés : disque absent dans la file, pistes disparues, file de 7 500 pistes, mort brutale en lecture. Limites : une lecture qui lève une exception laisse la session en place ; file et avancement écrits en deux transactions ; idée de gestion améliorée de la file : MPL-058 |
| MPL-049 | Design lot 6a — Identité : icône d'application adaptative, icône de notification, écran de démarrage et logo de l'accueil à partir des images du propriétaire | 28/10/2026 | Validé par le propriétaire après test sur le Pixel (release), PR 28 fusionnée (28/10/2026). Accessibilité et profilage : MPL-059 |
| MPL-061 | Le geste Retour depuis Albums, Artistes ou Réglages ramène à l'écran de bienvenue au lieu de la liste des pistes | 28/10/2026 | Validé par le propriétaire après test sur le Pixel (release), PR 29 fusionnée (28/10/2026) |
| MPL-060 | Android Auto : parcourir Albums, Artistes et Pistes, reprendre la dernière lecture et commander la lecture depuis l'écran de la voiture | 28/10/2026 | Validé par le propriétaire après test en voiture, PR 30 fusionnée (28/10/2026). Inclut les pochettes et icônes dans les listes (ex-MPL-062), l'aléatoire, la répétition et la file d'attente dans le lecteur (ex-MPL-063). Plein écran : disposition d'Android Auto, hors du contrôle de l'application |
| MPL-051 | Design lot 5 — Réglages : écran Réglages à quatre sections (Bibliothèque, Apparence, Lecture, À propos), réglages stockés dans la base (schéma v4) et lus avant le premier écran, thème Système / Clair / Sombre, couleurs du fond d'écran (`dynamic_color` 1.9.0), index à gauche, pause au débranchement, actualiser au démarrage ; « Dossiers » (page poussée) et « Disques » dans Réglages, tirer-pour-actualiser, À propos, licences et Confidentialité | 27/10/2026 | Validé par le propriétaire après test sur le Pixel (release, HOWTO §19), PR 21. `dynamic_color` 1.9.0 et non 2.1.0 (ADR-017, dérogation à revoir avant le 23/01/2027) ; TalkBack et texte à 200 % reportés à MPL-049 ; première indexation interrompue reprise au lancement suivant ; retrait d'un dossier d'un disque absent ajouté à MPL-056 |
| MPL-048 | Design lot 5 — Albums et Artistes : onglets refaits (grille d'albums triée par titre avec nombre de pistes, liste d'artistes, index alphabétique, détails dans l'onglet), lire / aléatoire / tout lire, « Lire ensuite » et « Ajouter à la file » d'un album ou d'un artiste en ordre disque puis piste | 25/10/2026 | Validé par le propriétaire, PR #20 fusionnée (25/10/2026). Pixel 10 Pro, release : grille, détails, lecture, Retour, artistes, index, ajout à la file et fluidité vus par le propriétaire (« très bonne ») ; tri par titre et nombre de pistes demandés après le test et faits ; TalkBack et texte à 200 % reportés à MPL-049. Limites : une compilation sans artiste d'album se découpe par artiste de piste ; groupes recalculés au plus deux fois par seconde même onglet caché ; recherche (MPL-055) et désactivation des disques (MPL-056) ouvertes |
| MPL-047 | Design lot 4 — Lecture : mini-lecteur dans la coquille, lecteur plein écran, file d'attente en feuille (réordonner, retirer, vider), aléatoire et répétition, menu d'appui long « Lire ensuite » / « Ajouter à la file », bouton « En cours » vers le lecteur | 23/10/2026 | Validé par le propriétaire, PR #19 fusionnée (23/10/2026). Pixel 10 Pro, release : passage partiel par adb (mini-lecteur, lecteur, informations, aléatoire, feuille de 2 625 pistes, retrait par glissé, « Vider la suite ») ; message de retrait caché sous la feuille corrigé pendant le test ; non vus : curseur, répéter, fichier illisible, disque débranché, menu d'appui long, paysage, TalkBack, 200 %. Limites : pas de panneau lecteur permanent (MPL-048), notification inchangée, file et modes non conservés ; revue QA ⚠️ (restes dans le bloc Livraison) |
| MPL-044 | Design lot 1 — Accès et dossiers : accueil et explication avant la demande d'accès (au bouton, plus au démarrage), refus simple et définitif, « Pas maintenant », « Choisir un dossier à la place » (disques amovibles), écran des dossiers refait, écrans de premier lancement en plein écran | 23/10/2026 | Validé par le propriétaire, PR #18 fusionnée (23/10/2026). Pixel 10 Pro, release, après effacement des données : accueil, explication, refus simple et définitif, retour des réglages, dossiers, « Pas maintenant », « Dossiers » et « Valider », choix d'un dossier du SSD sans accès OK ; non vus : dossier du téléphone refusé, paysage, TalkBack, 200 %, dernier correctif sur l'appareil. Un bogue « droits non approuvés » signalé en fin de test n'a pas été reproduit et semblait résolu. Limites : la liste ne suit pas en direct le disque avant MPL-035 ; sans accès, l'écran bloqué revient au lancement suivant |
| MPL-003 | Sources de bibliothèque : stockage amovible (SSD USB-C), test Pixel (titre proposé) 🔗 ⚠️ | 08/10/2026 | Terminé avec réserves (08/10/2026) : SSD lu par SAF avec les deux moteurs ; tags non lus pendant le parcours (≈ 39 ms par fichier mesurés) ; retrait pendant la lecture traité en spike seulement (MPL-035) ; voir `docs/sprints/sprint-2/RESULTS-PROTOTYPE-ANDROID.md` §4 |
| MPL-006 | Auto-test sur échantillon, isolé, exporté | 07/10/2026 | Clos (07/10/2026) : 13 pistes par moteur ; élargissement de l'échantillon MP3 : MPL-034 |
| MPL-007 | Console de test : recherche, tri, filtre par format | 07/10/2026 | Clos (07/10/2026) |
| MPL-008 | Lecture coupée après ~1 min écran verrouillé | — | Résolu (cause initiale non déterminée) |
| MPL-009 | WMA non lu par `just_audio` | 05/10/2026 | Abandonné — WMA = 1,2 % de la bibliothèque, seul `media_kit` le lit, non prioritaire (D16, 05/10/2026) |
| MPL-011 | Écart de volume entre moteurs | — | Clos (accepté, D13) |
| MPL-012 | Permission de notification | — | Résolu |
| MPL-013 | Icônes `audio_service` supprimées en release | — | Résolu |
| MPL-021 | Licence GPL-3.0-or-later (© 2026 Eloi BERTIN) | 06/10/2026 | Résolu (06/10/2026) |
| MPL-022 | Docs : PRD v0.2, README, CHANGELOG, HOWTO, snapshots du Sprint 1 | 06/10/2026 | Résolu (06/10/2026) |
| MPL-023 | `main` orpheline, dépôts séparés, protection de branche | 08/10/2026 | Résolu (08/10/2026) : `main` orpheline, deux dépôts, ruleset `protect-main` appliqué ; push direct refusé (test réel) |
| MPL-024 | CI documentaire (markdownlint, liens, gitleaks, cohérence) | 07/10/2026 | Résolu (07/10/2026) |
| MPL-025 | Audit avant publication (historique, e-mails), puis dépôt public 🔗 | 08/10/2026 | Résolu (08/10/2026) : audit fait, dépôt public depuis le 08/10/2026 |
| MPL-005 | Épique « Voiture / Android Auto » | 28/10/2026 | Livrée par MPL-060 (testé en voiture, PR 30). La question du Play Store reste la décision D6 |
| MPL-041 | Pastille de source sur chaque ligne de piste | 01/11/2026 | Couvert par le lot 2 du design (MPL-045, repère de source par disque) ; validé par le propriétaire |
| MPL-042 | Bouton « aller à la piste en cours » dans la liste | 01/11/2026 | Livré par MPL-045 ; validé par le propriétaire |
| MPL-043 | Accès rapide aux longues listes (index alphabétique) | 01/11/2026 | Livré par MPL-045 (Pistes) et MPL-048 (Albums et Artistes) ; validé par le propriétaire |
| MPL-065 | Favoris et historique d'écoute : cœur du lecteur, appui long, pastilles Toutes/Favoris/Récentes, historique réglable et effaçable, schéma Drift v6 | 06/11/2026 | Validé par le propriétaire, PR #33 fusionnée (06/11/2026). Test Pixel (release) partiel : saut à 5 s, historique désactivé, disque absent, TalkBack, 200 %/paysage non testés |
| MPL-076 | Liens du lecteur plein écran vers l'album et l'artiste de la piste en cours | 12/11/2026 | Validé par le propriétaire, PR #35 fusionnée (12/11/2026). Pixel (release) : liens d'artiste et d'album et texte sans lien confirmés ; détail déjà ouvert, invité, TalkBack, 200 %/paysage non vus. La partie voiture est MPL-078 |
| MPL-079 | Onglet Accueil : trois pistes et deux albums oubliés, tirés au démarrage et sur « Autres suggestions », aucun indisponible ; la bibliothèque entière en file à la lecture | 14/11/2026 | Validé par le propriétaire, PR #37 fusionnée (14/11/2026). Pixel 10 Pro, build release : validé par le propriétaire. |
| MPL-081 | Identité de la build : version, commit court, « modifié » et date affichés dans À propos et Réglages, calculés par `tool/build-release.sh` | 14/11/2026 | Validé par le propriétaire, PR #38 fusionnée (14/11/2026). Pixel 10 Pro, build release : identité lue et validée par le propriétaire. |
| MPL-085 | Publication de l'APK signé dans les Releases GitHub à chaque tag `vX.Y.Z` (CI, clé de production, version tirée du tag), mises à jour par Obtainium | 20/12/2026 | Validé par le propriétaire, PR #46 et #47 fusionnées (19/12/2026), Release v0.2.0 publiée (20/12/2026). Pixel 10 Pro : installation par Obtainium avec la clé de production, identité « 0.2.0 · de82093 · 2026-12-20 », lecture et notification OK. Non testés : mise à jour sans perte (prochaine version), coexistence avec « TuneShell dev », voiture. |

## Décisions
| Code | Titre | Statut | Justification · items liés |
|---|---|---|---|
| D1 | Projet **open source** ; licence GPL-3.0-or-later ; titulaire Eloi BERTIN (2026) | Tranchée 05/10/2026 | |
| D2 | Moteur audio : `media_kit` (libmpv/FFmpeg) est le **moteur unique** de l'application réelle, derrière une **interface indépendante du moteur** (`PlayerController`, MPL-017) qui permet de changer de moteur plus tard ; `just_audio` n'est pas repris dans l'application réelle, le prototype reste la référence. Motifs : un seul moteur à tester et à maintenir, WMA lisible (D16 : toujours non prioritaire), ReplayGain possible via mpv (MPL-019, D13), même moteur sur Windows et macOS. Conséquences acceptées : les WARN de MPL-010 (sans effet audible constaté) ; poids de l'APK non mesuré (risque à suivre). Tests SSD du 08/10/2026 : les deux moteurs lisent le SSD et réagissent de la même façon au retrait ; remplace la recommandation de `docs/sprints/sprint-1/RESULTS.md` §6 (snapshot Sprint 1) | Tranchée 09/10/2026 | |
| D3 | Gestion d'état et base de données : Base locale : SQLite via **Drift** (requêtes typées, migrations de schéma versionnées, flux réactifs, exécution en isolate, recherche plein texte FTS5 possible). Gestion d'état : **Riverpod**. Motif de la base : le modèle D23 est relationnel (disques, pistes par disque + chemin relatif, playlists mêlant plusieurs disques) ; Isar (état de maintenance en 2026 non vérifié) et ObjectBox (plus de natif, relations moins naturelles) ne sont pas retenus. Reporté à l'implémentation : la version exacte de Riverpod et l'usage ou non de sa génération de code (en plus de celle de Drift) | Tranchée 09/10/2026 | |
| D4 | Nom définitif de l'application : **TuneShell**, appliqué partout, identifiants compris (ADR-007, MPL-039) | Tranchée 2026-10-21 | Choix du propriétaire |
| D5 | Canaux de distribution : APK signé avec une clé de production, compilé et publié par la CI dans les Releases GitHub à chaque tag `vX.Y.Z` ; mise à jour sur les téléphones par un outil tiers (Obtainium) ; Google Play et F-Droid non retenus pour l'instant (MPL-085, ADR-028) | Tranchée 2026-12-19 | Demande du propriétaire du 2026-12-19 ; choix : CI sur tag, version tirée du tag, désinstallation unique, builds locales en `.dev` |
| D6 | Android Auto et Google Play | Ouverte | Android Auto hors Play Store : « Sources inconnues » à activer dans les réglages développeur d'Android Auto (confirmé le 2026-12-21 avec la v0.2.0 de MPL-085 installée par Obtainium : sans ce réglage TuneShell n'apparaît pas, avec lui l'appli est visible et fonctionne) |
| D7 | Identifiant d'organisation `net.trtl3` | Tranchée | |
| D8 | Flutter/Dart, codebase unique | Tranchée | |
| D9 | Lecteur local ; aucun catalogue sous licence ; pas de copie de l'identité Spotify/Deezer | Tranchée | |
| D10 | **Android plateforme principale et prioritaire** ; Windows et macOS en pause (MPL-014) ; iOS hors périmètre ; Linux nice to have (MPL-030) | Tranchée (révisée 06/10/2026) | |
| D11 | Android : MediaStore comme voie principale, pas de sélecteur de dossier | Remplacée par D25 | |
| D12 | Android Auto : Épique P2 (MPL-005), architecture audio prévue dès le départ | Tranchée | |
| D13 | `media_kit` avec sa sortie par défaut (OpenSL ES), sans `ao=audiotrack` ; écart léger accepté ; normalisation par ReplayGain (MPL-019) | Tranchée | |
| D14 | Valider tout item en **build release** avant fermeture (HOWTO §6) | Tranchée | |
| D15 | Aucune requête réseau sortante (pas de `INTERNET` en release). Pourra être précisée par D20 | Tranchée | |
| D16 | WMA non prioritaire ; MPL-009 abandonné | Tranchée 05/10/2026 | |
| D17 | `main` orpheline et protégée ; merge par PR avec contrôles au vert ; push libre des branches de travail. Protection appliquée le 08/10/2026 (ruleset `protect-main`), push direct refusé en test réel | Tranchée 05/10/2026 | |
| D18 | Méthodologies hors dépôt | Remplacée par D21 | |
| D19 | Dépôt public après licence + `main` + CI documentaire + audit (MPL-025) | Tranchée 05/10/2026 | |
| D20 | Enrichissement en ligne optionnel : opt-in par fonction, cache local, variante de build séparée. Précisera D15. À trancher avant l'Épique MPL-004 | Ouverte | |
| D21 | Organisation : documents à la racine ; méthodologies dans le dépôt privé `ai-tools` ; snapshots dans `docs/sprints/` | Tranchée 05/10/2026 | |
| D22 | Les fichiers du dépôt sont modifiés par Claude Code ; ce Project rédige les prompts, challenge et relit | Tranchée 06/10/2026 | |
| D23 | Modèle de « source de bibliothèque » : une source est un **disque** : le stockage interne (« Local ») ou un volume amovible, identifié par l'UUID de son système de fichiers. Un disque contient les dossiers choisis par l'utilisateur ; une piste est identifiée par (disque, chemin relatif). Les pistes d'un disque absent restent dans la bibliothèque, grisées ; pendant la lecture, elles sont sautées avec un message (du type « 12 pistes ignorées : SSD absent »). Une playlist peut mêler les pistes de plusieurs disques. Si l'utilisateur ajoute un disque dont les chemins relatifs correspondent à ceux d'un disque absent, l'application propose de le réassocier (playlists, favoris et statistiques conservés). Dans l'interface, la source est le disque (« SSD : 26 pistes, indisponible »), et non chaque dossier comme dans le prototype | Tranchée 09/10/2026 (ouverte depuis le 06/10/2026) | |
| D24 | Le prototype reste dans un dépôt privé séparé (`music-player-prototype`) ; `music-player` ne contient que `main` et ses branches de travail | Tranchée 07/10/2026 | |
| D25 | Android : MediaStore pour le stockage interne, sélecteur Android (SAF) pour le stockage amovible USB ; remplace D11. Accès SSD par SAF vérifié sur le Pixel 10 Pro (MPL-003) ; risque du retrait pendant la lecture traité par le spike (MPL-035) | Tranchée 09/10/2026 | |
| D26 | Toute fonction en ligne (dont la web-radio et l'enrichissement de D20) n'existe que dans une variante de build qui déclare `INTERNET` ; la variante « offline » n'a pas de réseau | Provisoire | |
| D27 | Les exports d'essai (CSV, journaux, logcat) contiennent des titres, des chemins et des identifiants de volume : ils sont analysés par Claude Code dans un dossier hors dépôt, jamais versionnés ; Claude (chat) ne reçoit que des extraits ou des synthèses | Provisoire | |
| D28 | Langue : le code et son historique sont en anglais (identifiants, commentaires, commits, branches, PR, tests, journaux) ; la documentation et les règles sont en français (`PRD.md`, `README.md`, `CHANGELOG.md`, `HOWTO.md`, `CLAUDE.md`, `.claude/commands/`, `docs/`, ADR et documents techniques compris) et seront traduites à la version de production ; textes visibles en fichiers ARB. Table complète : `CLAUDE.md` | Tranchée (révisée 2026-10-15) | Ajoutée au registre le 2026-10-15 (citée par `CLAUDE.md`). Révision du 2026-10-15 : ADR et documents techniques passés de l'anglais au français ; l'historique Git ne se traduit pas |
| D29 | À compléter par le propriétaire | — | Numéro cité nulle part dans le dépôt ; réservé |
| À numéroter | Découpage de MPL-017 : la réassociation d'un disque passe dans MPL-018 ; l'écouteur natif d'éjection et le test sur le Pixel restent dans MPL-035 ; MPL-017 livre les ports et la réaction du contrôleur | Tranchée 2026-10-15 | Réassociation dépendante du modèle de données de MPL-018 ; Kotlin vérifiable sur appareil seulement · MPL-017, MPL-018, MPL-035 |
| À numéroter | Stockage amovible : la lecture arrêtée par une éjection reste arrêtée et ne reprend pas au rebranchement du disque | Tranchée 2026-10-15 | Répond à `SPRINT-2-START.md` §8.3 · BR-002, MPL-017, MPL-035 |
| À numéroter | Identifiant Android de production : `net.trtl3.musicplayer`, le même que le prototype ; l'installation de l'une remplace l'autre sur l'appareil | Écartée 2026-10-21 (Tranchée 2026-10-15) | Remplacée par `net.trtl3.tuneshell` (D4, ADR-007) · MPL-017, MPL-039 |
| À numéroter | Identifiant Android de production : `net.trtl3.tuneshell` ; paquets Kotlin et Dart et canaux natifs renommés avec lui ; TuneShell s'installe à côté de l'ancienne application et du prototype | Tranchée 2026-10-21 | Choix du propriétaire ; rien n'est publié, l'identifiant deviendra définitif à la publication (D5, D6) · ADR-007, MPL-039 |
| À numéroter | Découpage de MPL-018 : MPL-018 (stockage interne, base, liste minimale), MPL-037 (SSD par SAF, tags dans les fichiers, test à 10 000 pistes), MPL-038 (réassociation et retrait d'un disque) | Tranchée 2026-10-15 | Ticket trop gros pour un test sur le Pixel en une fois ; MediaStore fournit déjà les tags du stockage interne · MPL-018, MPL-037, MPL-038 |
| À numéroter | `minSdk` 30 au lieu de la valeur du gabarit Flutter (24), écart à D30 | Tranchée 2026-10-15 | `RELATIVE_PATH` de MediaStore (API 29), `StorageVolumeCallback` (API 30) ; seul appareil de test en Android 17 · ADR-005, MPL-018 |
| À numéroter | La reprise envoyée par un écouteur à détection du port (« pause » au retrait de l'oreille, « lecture » à la remise) est acceptée : ce sont des commandes de l'utilisateur, pas une reprise automatique | Tranchée 2026-10-21 | Constaté sur le Pixel (HOWTO §12, étape 8) ; la règle 5 visait le débranchement et la déconnexion, pas les commandes du casque · BR-005, FR-005, MPL-036 |
| À numéroter | Le moteur Flutter d'`audio_service` est créé et branché (canal MediaStore, fin du processus) par une classe `Application`, et non plus par `MainActivity` | Tranchée 2026-10-21 | Une touche média démarre le processus sans activité : la bibliothèque restait sur l'écran de chargement (HOWTO §12, étape 12) · ADR-005, ADR-006, MPL-036 |
| À numéroter | Le focus audio et le débranchement du casque (`audio_session`) font partie de MPL-036 ; l'autorisation de notification est déclarée sans être demandée | Tranchée 2026-10-21 | `media_kit` ne gère ni focus ni débranchement ; la notification d'une session média s'affiche sans l'autorisation (MPL-012) · BR-005, FR-005, MPL-036 |
| À numéroter | Un seul moteur Flutter par processus dès MPL-018 (`MainActivity` fournit un moteur qui survit à l'activité), sans attendre `audio_service` ; MPL-036 suit immédiatement MPL-018 | Tranchée 2026-10-21 | Fermer l'activité (geste de retour) détruisait l'isolat Dart pendant que mpv tournait : plantages de mpv (rappel de réveil libéré) et deux lecteurs simultanés, constatés sur le Pixel · MPL-018, MPL-036 |
| À numéroter | Stockage interne : l'utilisateur choisit les dossiers à indexer (D23 appliquée au disque « Local »), par une liste tirée de MediaStore, `Music/` proposé par défaut | Tranchée 2026-10-15 | Ne pas indexer sonneries, notes vocales et sons reçus par les messageries ; remplace le choix « tout le stockage interne » du même jour · FR-003, MPL-018 |
| À numéroter | MPL-037 n'est pas découpé : SSD par SAF, tags et pochettes (SSD et stockage interne) restent un seul ticket, un seul test sur le Pixel | Tranchée 2026-10-22 | Choix du propriétaire au cadrage, malgré la recommandation de sortir les pochettes dans un ticket à part · MPL-037 |
| À numéroter | Mise en œuvre du design (dossier Claude Design v0.4) : MPL-016 devient le lot 0 (fondations) ; les lots 1 à 6 sont des tickets séparés (MPL-044 à MPL-049), cadrés un par un et adaptés à l'existant (les lots Accès, Bibliothèque, Disques et Lecture refont des écrans déjà livrés) | Tranchée 2026-10-23 | Choix du propriétaire au cadrage ; le dossier suppose un projet vide · MPL-016, MPL-044 à MPL-049 |
| À numéroter | Repère de source : un repère par disque (D23), retenu pour MPL-045 ; un repère par dossier reste une option ouverte, à trancher à l'usage | Ouverte 2026-10-23 | Demande du propriétaire : sur un téléphone, plusieurs disques externes branchés ensemble sont rares · FR-012, ADR-012, MPL-045 |
| À numéroter | Premier lancement : « Choisir un dossier à la place » et « Ajouter un dossier » n'acceptent que les disques amovibles (D25 : MediaStore pour le stockage interne, SAF pour les disques) ; la maquette suppose le contraire | Provisoire 2026-10-23 | Cadrage de MPL-044 ; à confirmer par le propriétaire · MPL-044 |
| À numéroter | Lot 5 du design (MPL-048) découpé en trois tickets : MPL-048 (Albums et Artistes), MPL-051 (Réglages, Material You), MPL-052 (panneau lecteur permanent) ; « Reprendre là où j'en étais » (MPL-053) et « Ignorer les fichiers courts » (MPL-054) restent des idées au backlog | Tranchée 2026-10-23 | Choix du propriétaire au cadrage, pour garder un test sur le Pixel par ticket · MPL-048, MPL-051 à MPL-054 |
| À numéroter | Android Auto d'abord testé dans la voiture, sans émulateur DHU | Tranchée 2026-10-28 | Choix du propriétaire au cadrage de MPL-060 · MPL-060 |
| À numéroter | Les essais TalkBack et texte à 200 % ne sont plus faits ticket par ticket ; ils sont reportés au lot de finitions (MPL-049, puis MPL-059 depuis la séparation du 2026-10-28) | Tranchée 2026-10-24 | Choix du propriétaire après le test de MPL-048 ; les tests de widgets à 200 % restent en CI · MPL-059 |
| À numéroter | Liste des albums triée par titre (et non par artiste de l'album comme la conception) ; nombre de pistes sur chaque carte | Tranchée 2026-10-24 | Demande du propriétaire après son test de MPL-048 · BR-010, FR-020, MPL-048 |
| À numéroter | Onglet Pistes : les pastilles « Dossiers » et « Disques » passent dans Réglages (MPL-051) ; « Actualiser » devient un tirer-pour-actualiser sur les listes, avec « Actualiser maintenant » dans Réglages ; le bandeau « Voir » vers l'écran des disques reste dans Pistes ; l'en-tête de Pistes ne garde que le titre et la loupe | Tranchée 2026-10-24 | Choix du propriétaire ; « Dossiers » et « Disques » sont de la configuration, « Actualiser » relance l'indexation (FR-003.7) et sert peu avec l'actualisation au démarrage et la détection du branchement (MPL-046). Écart à la conception (écran 3) · MPL-051 |
| À numéroter | Disques et dossiers désactivables (MPL-056) : les pistes, albums et artistes d'un emplacement restent affichés tant qu'il est sélectionné et sont masqués dès qu'il ne l'est plus, quelle que soit sa disponibilité ; un emplacement sélectionné mais absent reste grisé comme aujourd'hui (BR-008) | Tranchée 2026-10-24 | Précision du propriétaire : l'affichage suit la sélection, pas la présence du disque · MPL-056, BR-008 |
| D30 | Dépendances et versions : dernière version stable compatible avec le Flutter épinglé, tout épinglé, Dependabot hebdomadaire, avis de sécurité traités hors cycle, dérogations dans `docs/dependency-exceptions.md`. Détail : `CLAUDE.md` | Provisoire | Ajoutée au registre le 2026-10-15 (citée par `CLAUDE.md`) |
