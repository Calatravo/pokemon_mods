# Pokémon Z Mods

[Español](README.md) · [English](README.en.md) · [Français](README.fr.md)

Mod de défis configurables pour les éditions espagnole, anglaise et française de **Pokémon Z**. Il ajoute les modes Nuzlocke forcé, Random et Randomlocke dès la première partie, des assistants de configuration, des aides d'apprentissage en combat et une table des types intégrée.

> Ce dépôt ne contient ni Pokémon Z, ni ROM, ni exécutable, ni graphismes, ni musique, ni sauvegarde. Une copie obtenue légalement d'une édition compatible est nécessaire.

La version **1.1.11** permet de réactiver manuellement un Nuzlocke terminé depuis toute zone. [Nouveautés et configuration](https://github.com/Calatravo/pokemon_mods/releases/tag/v1.1.11).

## Éditions compatibles

| Édition testée | Profil | Langue initiale du mod |
| --- | --- | --- |
| Pokémon Z **2.18 / 2.19 espagnole** | `es_218` | Español |
| Pokémon Z **2.13 anglaise** | `en_213` | English |
| Pokémon Z **2.12 française + Patch 1** | `fr_212p1` | Français |

Depuis la version 1.1.6, les installateurs Windows, Python et Android détectent automatiquement l’édition espagnole 2.19, même si le dossier a été renommé. Les éditions espagnoles 2.18 et 2.19 partagent le profil `es_218`.

Les noms de Pokémon, capacités et descriptions proviennent des données localisées de chaque jeu. Tous les menus, explications et messages ajoutés par le mod sont traduits. La langue du mod peut être changée dans les Options sans modifier celle du jeu de base.

## Installation rapide sous Windows

1. Fermez le jeu et sauvegardez son dossier ainsi que vos sauvegardes.
2. Téléchargez `Pokemon-Z-Mods-v1.1.11.zip` depuis [la dernière release](https://github.com/Calatravo/pokemon_mods/releases/latest), puis décompressez-le.
3. Sous Windows, double-cliquez sur `Install Pokemon Z Mods.cmd` et sélectionnez le dossier contenant `Game.exe`.

Vous pouvez également utiliser PowerShell en adaptant le chemin :

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -GamePath "C:\Jeux\Pokémon Z V2.12 - Français" -Language auto
```

`auto` détecte l'édition à partir de ses fichiers, même si le dossier a été renommé, puis choisit la langue et le profil. Il est aussi possible d'utiliser `-Language es`, `-Language en` ou `-Language fr`. L'installateur sauvegarde `preload.rb` et `mkxp.json`, active le chargeur, corrige l'ancien wrapper Zlib défectueux des versions 2.12/2.13 et ne modifie jamais `Data\Scripts.rxdata`. La même commande peut être relancée pour mettre le mod à jour.

Consultez [PLATFORMS.md](PLATFORMS.md) pour Android/JoiPlay, Steam Deck, Linux, macOS et l'état d'iOS, ou [INSTALL.md](INSTALL.md) pour l'installation manuelle, la mise à jour, la désinstallation et le dépannage.

## Installation sur Android

### Installateur simple pour JoiPlay et Kirin

Téléchargez l’[installateur Android v1.1.11 (.apk)](https://github.com/Calatravo/pokemon_mods/releases/download/v1.1.11/Pokemon-Z-Mods-v1.1.11-Android-Installer.apk). Choisissez le dossier du jeu, confirmez son édition et appuyez sur **Installer / mettre à jour**. Il contient le mod, les sauvegardes de fichiers et une vérification du chargement. L’APK est **expérimentale** : JoiPlay a été testé sur Android virtuel ; Kirin reste non validé. [Code et instructions](installer/android/README.md).

> La version 1.1.3 inclut les corrections vérifiées dans JoiPlay. Les ZIP 1.1.2 déjà publiés ne contiennent pas ces corrections et n’ont pas chargé le mod dans l’environnement testé. Consultez le [rapport de validation](docs/android-validation.md).

1. Installez [JoiPlay et RPG Maker Plugin](https://joiplay.net/), ou Kirin pour un essai expérimental. Décompressez Pokémon Z dans un dossier accessible, par exemple `Documents/PokemonZ`.
2. Fermez le jeu et conservez une copie de vos parties. Installez et ouvrez l’APK **Pokémon Z Mods**.
3. Appuyez sur **Choisir le dossier du jeu**, sélectionnez le dossier contenant directement `Game.exe` et autorisez l’accès. Ne sélectionnez ni le ZIP ni le dossier `Mods`.
4. Confirmez l’édition du jeu : **Espagnole 2.18 / 2.19**, **Anglaise 2.13** ou **Française 2.12 + Patch 1**. Ce choix concerne l’édition du jeu, pas votre langue préférée pour les menus.
5. Appuyez sur **Installer / mettre à jour**. Les copies sont conservées dans `PokemonZMods-backups/date-heure/`. Les parties et `Data/Scripts.rxdata` restent intacts.
6. Dans JoiPlay, appuyez sur `+` et ajoutez `Game.exe`. Si le **RTP de RPG Maker XP** est demandé, téléchargez-le depuis [RPG Maker](https://www.rpgmakerweb.com/run-time-package), puis importez-le dans **Settings → Import Runtime Packages → RPG Maker XP** de JoiPlay. Il n’est pas nécessaire d’exécuter l’installateur Windows sur Android. Dans Kirin, ajoutez le même dossier du jeu à la bibliothèque.
7. Ouvrez le jeu, fermez-le, puis revenez dans l’APK et appuyez sur **Vérifier l’installation**. Le chargement est confirmé par `PASS (14 hooks)` et `Compatibility profile PASS`.

Consultez les [étapes illustrées](README.md#instalador-sencillo-para-joiplay-y-kirin) pour voir la sélection du dossier, l’installation et la vérification.

### Quand apparaît Randomlocke ?

Commencez une nouvelle partie et avancez jusqu’après l’introduction et le choix initial de Nuzlocke. **Les assistants n’apparaissent pas sur l’écran titre.** Si vous choisissez Nuzlocke, configurez ses règles, puis activez Random pour jouer en Randomlocke. Répondez **Oui** à la question de compréhension des conseils du jeu pour continuer ; **Non** répète les conseils.

![Configuration Random dans JoiPlay ; édition espagnole utilisée pour le test](docs/screenshots/android/joiplay-random-settings.png)

### Résultats et état de Kirin

**JoiPlay 1.22.001 + RPG Maker Plugin 1.23.00 :** démarrage, chargement des 14 composants et assistant Random vérifiés avec l’édition espagnole 2.18 sur Android virtuel. Il ne s’agit pas d’une partie complète ; les autres éditions ne sont pas encore validées sur Android.

**Kirin 0.3.5 et 0.4.0-beta4 restent non confirmés.** Le moteur échoue avant le chargement du mod sur l’émulateur Android 16.1, même avec 8 Go de RAM et 8 cœurs. Un deuxième émulateur Android 13 refuse l’APK ARM64 pour incompatibilité d’architecture. Aucun téléphone ARM64 physique n’a été testé. L’installateur prépare les fichiers pour Kirin, sans corriger cet échec du moteur.

Si les options manquent après l’introduction, conservez `Mods/HardcoreNuzlocke/nuzlocke.log` et indiquez les versions du jeu, du mod et du moteur. Les Options doivent aussi afficher les défis, les aides en combat et la table des types. Voir l’[environnement et les limites des tests](docs/android-validation.md).

Sans APK, préparez le jeu sur PC avec l’installateur de la **version 1.1.6**, puis copiez le dossier obtenu sur Android. Conservez les emplacements de `Game.exe`, `preload.rb` et `Mods/HardcoreNuzlocke/loader.rb`, sans dossier supplémentaire portant le nom du ZIP. Consultez [INSTALL.md](INSTALL.md).

## Configuration dès la première partie

Nuzlocke et Random sont disponibles dès la première partie, sans terminer le jeu. À la fin de l'introduction, après la question Nuzlocke initiale, répondre **Oui** donne accès à son assistant. Le jeu demande ensuite toujours si le mode Random doit être activé et, si la réponse est Oui, ouvre son assistant.

Quatre modes de départ sont possibles :

- Partie normale : Nuzlocke et Random désactivés.
- Nuzlocke : seules les règles Locke forcées sont actives.
- Random : seul le randomiseur est actif.
- Randomlocke : Nuzlocke et Random fonctionnent ensemble.

Les réglages habituels sont présélectionnés. Choisir un réglage affiche son explication complète, son effet sur la partie et une confirmation Oui/Non avant tout changement. `Appliquer et continuer` enregistre la configuration. Les réglages Nuzlocke et Random sont verrouillés pour cette sauvegarde après le début de la partie ; les aides d'apprentissage restent modifiables.

## Récupérer un défi terminé par un combat mental

Le rêve de la Ligue et le combat mental de l'homme au masque de fer en prison sont désormais exempts de mort permanente et de défaite du défi. Les autres combats conservent les règles normales.

Si ce bug a déjà terminé votre défi, mettez le mod à jour en **1.1.11**, chargez la même sauvegarde et ouvrez **Pause → Défis → Réparer la défaite du combat mental**. Lisez l'avertissement, confirmez le Pokémon concerné et sauvegardez normalement. Seule la dernière fausse mort est réparée ; règles, captures par zone, Random et morts précédentes sont conservés, sans dépenser de rappel ni recommencer la partie.

Si la réparation ne reconnaît pas la défaite, même après le retour en ville, ouvrez **Pause → Défis → Réactiver le Nuzlocke manuellement**. Conservez toutes les morts si votre équipe compte un Pokémon vivant ou ranimez le dernier Pokémon mort si le mod l’identifie dans votre équipe ou le PC. Vérifiez le nom, confirmez deux fois et sauvegardez. La sauvegarde enregistre la réactivation et conserve les règles, captures, zones utilisées, paramètres Random et morts antérieures.

Les anciennes sauvegardes n'indiquent que la zone : confirmez uniquement si la défaite a eu lieu dans l'un de ces deux événements. Le Pokémon identifié par la dernière mort doit encore être présent. Sans données compatibles, aucune modification n'est effectuée. Cette option ne réinitialise pas les défaites normales.

## Aides configurables pour débutants

Après la configuration initiale, **« Voulez-vous activer des aides pour débutants ? »** ouvre un menu facultatif si vous répondez Oui. Les nouvelles aides sont désactivées au départ. Le menu reste accessible dans une partie commencée via **Options → Aides pour débutants** ou **Pause → Défis → Aides pour débutants**. Chaque modification affiche une explication et demande confirmation. Sauvegardez normalement pour la conserver.

- **Rappels par arène :** de 0 à 10 sauvetages Nuzlocke, 0 au départ. Le quota est disponible avant le premier badge et renouvelé à chaque nouveau badge sans cumul. Modifier le quota conserve les utilisations dépensées.
- **Ranimer Pokémon :** dépense un sauvetage hors combat pour restaurer les PV et le statut d'un Pokémon mort de l'équipe ou d'une boîte. Retirez-le ensuite du PC s'il est en boîte. L'historique des morts est conservé, sans restauration des PP. Un défi terminé ne peut pas être rouvert.
- **Soins après combat :** désactivés, 25 %, 50 % ou 100 % des PV maximaux, appliqués aux Pokémon vivants de l'équipe au retour sur la carte après une victoire ou une capture.
- **Soigner les statuts après combat :** désactivé au départ ; soigne les Pokémon vivants après une victoire ou une capture, sans ranimer ni restaurer les PP.
- **Expérience de combat :** x1 par défaut, x1.5 ou x2, en respectant les plafonds Nuzlocke et les limites du jeu. Sans effet sur les Super Bonbons ni l'expérience hors combat.
- **Aides de combat et table des types :** accès aux fiches, efficacité, multiplicateurs exacts, conseils de changement, avertissements d'immunité et types adverses. Les réglages existants sont conservés.

Les nouveaux réglages, utilisations et sauvetages sont enregistrés par sauvegarde. Les soins et l'expérience fonctionnent aussi en partie normale et Random. Les sauvetages constituent une exception facultative à la mort permanente et ne consomment aucun objet du Sac. Une ancienne sauvegarde reçoit le menu sans activation automatique ni répétition de l'introduction.

## Nuzlocke forcé

### Règles obligatoires

| Règle | Effet |
| --- | --- |
| **Mort permanente** | Un Pokémon à 0 PV est marqué comme mort et rejoint automatiquement `CIMETIERE`. Il ne peut revenir qu'en dépensant un sauvetage facultatif configuré dans Aides pour débutants. |
| **Première rencontre** | Seule la première rencontre valide de chaque zone peut être capturée. La mettre K.O. ou fuir consomme l'occasion. Les clauses doublon et chromatique sont évaluées auparavant. |
| **Une capture par zone** | Chaque zone logique possède une capture normale. Les cartes regroupées partagent leur état, sauf si les réglages de méthode ou de sous-zone les séparent. |

### Règles configurables

| Réglage | Défaut | Effet |
| --- | --- | --- |
| **Clause doublon (lignée évolutive)** | Activée | Une rencontre appartenant à une lignée déjà obtenue est ignorée et ne consomme pas la zone. Sa capture est bloquée afin de chercher une autre rencontre. |
| **Clause d'espèce exacte** | Activée | Une espèce déjà obtenue est un doublon, même sans vérifier toute sa lignée évolutive. |
| **Clause chromatique** | Activée | Un Pokémon chromatique peut être capturé dans une zone déjà utilisée. Il est enregistré comme capture supplémentaire. |
| **Limites de niveau** | Activées | L'expérience est limitée par la progression : niveaux 17, 27, 36, 42, 50, 56, 70, 75, 80, 85, 94 et 100. |
| **Aucun objet en combat** | Activé | Les soins, améliorations et objets similaires du Sac sont bloqués. Les Poké Balls restent disponibles pour les captures légales et les objets tenus restent équipés. |
| **Style Défini** | Activé | Force le style Défini et supprime le changement gratuit après le K.O. d'un adversaire. |
| **Les cadeaux consomment la zone** | Désactivé | Les Pokémon offerts et Œufs utilisent la zone de réception. Une zone déjà utilisée bloque le cadeau. Désactivé, ils sont exemptés. |
| **Les statiques consomment la zone** | Activé | Les Pokémon visibles, statiques ou lancés par événement comptent comme rencontre de la zone. |
| **Herbe/eau/pêche partagent la zone** | Activé | Sol, grotte, Surf et pêche partagent une occasion. Désactivé, chaque méthode possède la sienne. |
| **Chaque sous-carte compte séparément** | Désactivé | Chaque carte ou étage interne devient une zone. Désactivé, les parties d'un même lieu sont regroupées. |

Une Poké Ball interdite est rendue et le motif est expliqué. Les rencontres doubles, chromatiques, cadeaux et doublons respectent leurs clauses. `Progression Nuzlocke` affiche zone actuelle, captures, rencontres manquées, chromatiques supplémentaires, morts et limite de niveau. `Registre des zones` conserve l'état de chaque lieu. Si aucun Pokémon apte ne reste, la run est marquée comme terminée sans rendre la sauvegarde inutilisable.

## Mode Random

Les tables aléatoires sont générées puis enregistrées : espèces, talents, évolutions et autres résultats restent cohérents pendant toute la partie.

### Mode des talents

| Mode | Défaut | Effet |
| --- | --- | --- |
| **Full Random** | Sélectionné | Chaque espèce reçoit de nouveaux talents aléatoires. |
| **Correspondance cohérente** | Non sélectionné | Chaque talent d'origine correspond toujours au même remplacement aléatoire dans cette sauvegarde. |
| **Ne pas randomiser** | Non sélectionné | Conserve les talents normaux. |

### Réglages Random configurables

| Réglage | Défaut | Effet |
| --- | --- | --- |
| **Random progressif** | Activé | Limite la puissance de base des espèces et des capacités selon les badges obtenus. |
| **Capacités random** | Activé | Attribue une liste de capacités aléatoire ; le mode progressif adapte aussi leur puissance. |
| **Évolutions random** | Désactivé | Remplace les évolutions par des espèces aléatoires stables pour la sauvegarde. |
| **Évolutions au BST similaire** | Activé | Si les évolutions sont randomisées, préfère une somme de statistiques de base comparable. |
| **Compatibilité CT random** | Activée | Randomise les CT que chaque Pokémon peut apprendre. |
| **Types random** | Désactivés | Attribue des types aléatoires stables, modifiant STAB, faiblesses, résistances et immunités. |
| **Objets au sol random** | Activés | Randomise les objets visibles et cachés à ramassage unique tout en protégeant les objets clés, les CS et les Méga-Gemmes. Les arbres, rochers, caisses de matériaux et plants de Baies renouvelables conservent leurs ressources normales afin d'éviter une récolte aléatoire illimitée. |
| **Cadeaux d'événements aléatoires** | Désactivés | Randomise les cadeaux et récompenses non essentiels remis directement par les événements. Les objets clés, les CS et les Méga-Gemmes restent protégés. |
| **Objets tenus random** | Activés | Permet aux Pokémon sauvages de porter des objets aléatoires sûrs. |
| **Récompenses de Dresseurs random** | Désactivées | Certains Dresseurs vaincus peuvent donner une récompense aléatoire supplémentaire. |
| **Garder les équipes des Dresseurs** | Désactivé | Conserve les espèces, capacités, talents (y compris les Méga-Évolutions), types et objets d'origine des Dresseurs, rivaux et Champions selon la difficulté choisie. Vos Pokémon et objets suivent les autres options aléatoires. |
| **Mode Semi Random** | Désactivé | Limite l'aléatoire aux rencontres et cadeaux ; Dresseurs, capacités, talents et objets restent normaux. |

Pour jouer avec vos Pokémon aléatoires et les équipes d'origine des Dresseurs, activez **Garder les équipes des Dresseurs**, laissez **Semi Random désactivé** et choisissez les options de talents, capacités, CT et objets souhaitées. Activez aussi **Cadeaux d'événements aléatoires** pour les récompenses d'objets des PNJ. Les boss sauvages suivent toujours les règles aléatoires. Choisissez l'option avant d'appliquer Random ; les sauvegardes existantes la reçoivent désactivée et gardent leurs réglages verrouillés.

Après l'ajout réussi d'un objet au sol, d'un cadeau d'événement ou d'une récompense dans le Sac, le jeu conserve ses messages habituels puis ouvre une fenêtre séparée avec la description localisée de l'objet. Elle n'apparaît qu'une fois, même pour plusieurs exemplaires, et décrit l'objet réellement reçu après remplacement lorsque le mode Random est actif.

Les générations **1 à 9** sont activées par défaut et peuvent être autorisées séparément. Le randomiseur n'utilise que les générations cochées et empêche de désactiver la dernière.

## Aides d'apprentissage en combat

Ces aides fonctionnent en partie normale, Nuzlocke, Random et Randomlocke. Elles restent modifiables depuis les Options et chaque changement affiche une explication et une confirmation.

| Aide | Défaut | Effet |
| --- | --- | --- |
| **Détails de capacité avec X** | Activés | `X` sur une capacité affiche icône et nom du type, catégorie physique/spéciale/statut, puissance, précision, PP, priorité, efficacité et description localisée. |
| **Efficacité des capacités** | Activée | Affiche `SUPER EFFICACE`, `PEU EFFICACE`, `NORMAL` ou `SANS EFFET`. Une capacité de statut affiche `STATUT`. |
| **Multiplicateurs exacts** | Désactivés | Affiche le multiplicateur combiné (`x0`, `x0.25`, `x0.5`, `x1`, `x2`, `x4`, etc.). |
| **Aide au changement** | Activée | En parcourant l'équipe, compare les rapports offensif et défensif du candidat avec l'adversaire actif. |
| **Avertir si sans effet** | Activé | Demande confirmation avant une capacité offensive de multiplicateur `x0`, sans interrompre les capacités de statut. |
| **Afficher les types adverses** | Activé | Affiche les types de l'adversaire actif au-dessus du sélecteur de capacités. |

## Table des types et menus

La table utilise les icônes du jeu et les noms de types traduits. Gauche/Droite change le type, `C` alterne Défense et Attaque, Haut/Bas fait défiler une liste longue et `X` ou Échap revient. Les relations `x2`, `x1/2` et `x0` restent dans une disposition sûre, y compris pour la longue liste offensive de Roche.

Pendant un combat, appuyez sur `R` dans le sélecteur de capacités pour ouvrir immédiatement la table. La fermer revient à la même capacité sélectionnée sans consommer le tour ni modifier le choix. Le sélecteur affiche `R : Types` à côté du raccourci `X : Infos`.

Entrées ajoutées :

- **Options → Défis** : configuration et état Nuzlocke/Random, progression, zones et Cimetière.
- **Options → Aides d'apprentissage en combat** : les six aides.
- **Options → Table des types** : référence offensive et défensive.
- **Options → Langue du mod** : Español, English ou Français.
- **Menu de pause → Défis** : ouvre le même centre.

Le combat introductif contre Keunotor après le choix du Pokémon de départ est exempt de mort permanente et de défaite du défi. Le Pokémon récupère ses PV en cas de K.O. ; les combats suivants appliquent les règles normales. Les capacités aléatoires du Pokémon de départ respectent son niveau et la progression configurée.


## Captures d'écran

| Menu français | Table des types |
| --- | --- |
| ![Menu des défis en français](docs/screenshots/06-defis-fr.png) | ![Table des types](docs/screenshots/03-tabla-tipos.jpg) |

## Diagnostic

Le jeu crée `Mods\HardcoreNuzlocke\nuzlocke.log`. Un démarrage correct contient :

```text
Installation self-test PASS (14 hooks)
Compatibility profile PASS: fr_212p1; language=fr
```

En cas de fermeture ou d'écran inaccessible, joignez ce journal, l'édition exacte du jeu et la liste des autres mods à votre signalement.

## Mentions légales

Projet de fans gratuit et non officiel. Pokémon et ses marques appartiennent à leurs propriétaires. Ce projet n'est ni affilié ni approuvé par Nintendo, Game Freak, Creatures Inc. ou The Pokémon Company.

## Mises à jour automatiques sous Windows

À partir de la version 1.1.0, un processus indépendant vérifie les versions stables sur GitHub au démarrage. Une connexion lente ou absente ne bloque pas le jeu. Le message apparaît uniquement dans le menu initial ; si la partie est déjà chargée, il attend un prochain démarrage.

Si vous acceptez, le jeu se ferme automatiquement. Une fenêtre distincte télécharge et vérifie le SHA-256 du paquet, sauvegarde le mod précédent et installe la mise à jour. Le jeu se relance ensuite. Un refus permet de continuer et de vérifier à nouveau au prochain démarrage. Les sauvegardes, leurs réglages et le profil de langue/édition sont conservés.

PowerShell et les droits d’écriture dans le dossier du jeu sont nécessaires, sans élévation administrateur. Les erreurs et copies de secours se trouvent dans `Mods/.pzn-updates/<session>/`. Installez 1.1.0 manuellement une première fois pour activer les futures mises à jour. Les autres systèmes gardent l’installation manuelle.
