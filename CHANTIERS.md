# CHANTIERS — état courant de MD-LIB

État au **27/11/2026 à 23:23** (Paris), base `main` `ab38822` + clôture de la session sms-mail-multi (règle 32) : **règles 80** (réécriture d'historique : clone complet, réécriture ciblée, contrôle par clone miroir avec `refs/pull/*`), **81** (mutation : vérifier d'abord que la base passe), **82** (données de test : jamais de valeur vue sur une capture) et **83** (commit seulement après lecture de la suite), approuvées par l'utilisateur le 27/11/2026 (« Écrit les 4 »). **Propagation aux `AGENTS.md` non faite** : à proposer projet par projet au prochain « pull » (règle 47) ; le chargement commun de `collaboration.md` suffit aux sessions Claude.

Précédent : État au **24/11/2026** (Paris), base `main` `76cd340` + clôture de la session SpeedDial (règle 32) : précisions des règles 5 (projet absent de la session : message prêt à coller) et 59 (fichier réel joint : ne pas l'exploiter, proposer l'effacement), reprise dans `rgpd-securite.md` ; `outils/attendre-deploiement.sh` détecte le workflow propre au dépôt qui publie Pages (`76cd340`). Accord de l'utilisateur.

Précédent : État au **23/11/2026** (Paris), base `main` `47cd250` (relue par « pull » : `attendre-deploiement.sh` vérifie le workflow de publication attendu pour le SHA ; un dépôt à workflow personnalisé, comme sms-mail-multi, doit le nommer, sinon ➖). Avant : état au **22/11/2026 à 10:34** (Paris), base `main` `88881dd`.
Le contrôle du workflow, de la tâche et de l'étape de publication a été corrigé.

État précédent au **21/11/2026 à 00:48** (Paris) : clôture de la session ATELIERS (règle 32), **règles 74** (faux serveur de test à la forme complète de la vraie réponse) et **75** (un test ne cible jamais un nombre seul), approuvées par l'utilisateur ; non propagées, lues par l'import commun. Avant : état au **21/11/2026 à 00:41** (Paris), base `main` `fbd5f9f` : clôture de session (règle 32), deux règles approuvées par l'utilisateur : **règle 73** (message d'erreur fidèle à la cause, cas SpeedDial du 20/11) et manifeste d'une application installée (`pwa-service-worker.md` §5, cas sms-mail-multi du 19/11). Non propagées : chaque projet les lit par l'import commun ; la correction des messages SpeedDial se fait dans sa propre session (prompt remis le 20/11). Avant : état au **20/11/2026 à 00:01** (Paris), base `main` `fc1c76d` (relue par « pull » : écart de taux de présence de NEWGEN sans objet dans le code, une seule règle depuis AG-032/037). Avant : état au **18/11/2026 à 13:43** (Paris), base `main` `c6c28d6` (relue par « pull » : alignements de l'annonce AGORA et du relecteur faits dans sms-mail-multi, NEWGEN, NextStep, PAPPERBOARD, SpeedDial, GDINV2 et MentiAnalyser ; règle 62 précisée, une seule numérotation par message, `4146dbd`). Avant : état au **16/11/2026 à 22:20** (Paris), base `main` `387ce47`.
La réorganisation de MD-LIB et le circuit Claude/Codex symétrique ont été
approuvés par l'utilisateur le 16/11/2026. Les anciennes passations restent
dans Git.

## Contrôles et reprise

- `outils/attendre-deploiement.sh` vérifie la dernière tentative du workflow,
  la tâche et l'étape de publication attendus pour le SHA. GitHub Pages
  automatique est le cas par défaut. Pour les autres workflows, utiliser les
  trois noms exacts en appel direct ou consulter GitHub selon [la procédure](deploiement.md).
- Vérification réelle en lecture seule sur CRConum-V10 au SHA `fafd7f4`.
  Le workflow, la tâche et l'étape de GitHub Pages sont confirmés.
  Les 23 scénarios avec API fictive et le test du hook passent, avec
  contre-épreuves sur les anciens verdicts « tests seuls » et « Pages ignoré ».

- Réorganisation documentaire : règles numérotées conservées, entrées Claude
  et Codex distinctes, index dans README, suivi courant ici. Arbitrages Git
  et données d'usagers harmonisés selon les décisions existantes.
- Contrôles effectués : 19 Markdown, liens locaux, 71 identifiants de règles,
  sections numérotées et cinq familles de tests conservés ; `git diff --check`
  et syntaxe des exemples Bash vérifiés. Aucun script ni format applicatif
  modifié ; aucune suite de tests ou CI bloquante configurée dans ce dépôt.
  Destination de publication : `main`. Le commit de refonte se retrouve dans
  `git log --oneline -- CHANTIERS.md` ; vérifier sa présence sur `origin/main`.
- AG-003 clos le 16/11/2026 (amendé) : relecture Claude `5b7c258`, corrections
  `c8cd55e`, décision « Codex autorisé » `b1e8aa2`. Récit dans Git.

## Invariants à ne pas défaire

- La demande actuelle prime sur les anciennes passations. Lire les consignes
  du projet cible et ses faits actuels ; ce fichier n'atteste aucun déploiement
  ni état courant des autres projets.
- `collaboration.md` est la source commune ; conserver ses identifiants de
  règles, ainsi que les sections citées des procédures. Claude utilise l'import
  disponible ; Codex lit explicitement et garde un `AGENTS.md` essentiel autonome.
- Chaque projet conserve `AGORA.md` et `CHANTIERS.md`. L'utilisateur tranche,
  le contradicteur ne se répond pas. L'IA d'un autre éditeur relit selon §12 ;
  une seule vérification de livraison (règle 58), sans boucle systématique.
- Pas de propagation groupée. Les copies Codex et les adaptations pertinentes
  se vérifient au prochain passage dans chaque projet ; une session ouverte
  doit être invitée à relire les sources mises à jour.
  Les règles 28, 31 et 47 restent dans MD-LIB : ne pas proposer de propagation
  spécifique dans les projets consommateurs.
- Pas de lecture de sauvegardes ou de fichiers réels d'usagers. Contrôles réels
  dans l'application de l'utilisateur, chiffres seuls ; politique propre aux
  projets personnels selon les consignes applicables.
- Ne pas réactiver SMS-mail, gelé le 20/10/2026. Ne plus proposer les anciennes
  propagations des règles 2/17 à pptx-creator refusées le 17/10/2026.
- Ne pas reprendre PAPPERBOARD `codex/regles-collaboration` : sa fusion
  retirerait la coupure d'urgence (constat du 21/10/2026, `5aaca8b`).
  `codex/interface-simulation-fidele` (`f19df16`) est déjà intégrée au constat
  du 26/10/2026 ; archive seulement.
- `maswaddpt47-cmyk/fiches-generator` est une référence en lecture seule de
  FICHES_MEMO_ACTION_KOLB : ne jamais la modifier.
- **Codex est un outil autorisé au CD47** (charte IA, consigne 8) : décision de
  l'utilisateur du 16/11/2026, consignée dans AG-003. Ne pas rouvrir la question.

## Projets consommateurs — repères

Particularités consignées avant cette refonte, à revérifier dans chaque projet.
Les preuves détaillées et anciens commits de propagation sont dans Git.

| Projet `maswaddpt47-cmyk/…` | Particularité utile à la reprise |
|---|---|
| ATELIERS_NEWGEN | Projet pilote AGORA ; branche imposée selon plateforme, intégration dans `main` ; passation locale fait foi. |
| ateliers-cd47_NextStep | Jumeau de NEWGEN ; publication sur `main`, relais local de passation. |
| GDINV2 | Pages depuis `main` ; passation locale et documents privés séparés du dépôt public. |
| sms-mail-multi | Seul SMS-mail actif ; branche imposée selon plateforme, livraison sur `main` ; contrôle CHANTIERS présent depuis `7a8aad7`. |
| SMS-mail | Gelé : aucun développement ni portage. |
| pptx-creator | Workflow de branche imposée selon plateforme ; relire ses règles avant publication. |
| FICHES_MEMO_ACTION_KOLB | Pages depuis `main` ; référence fiches-generator strictement en lecture seule. |
| PAPPERBOARD | WoocLight, projet personnel depuis le 14/10/2026, politique/charte propres ; `main` protégée par `tests`, CI de branche verte puis SHA précis publié. |
| SpeedDial | Projet personnel, Pages, publication directe sur `main`. |
| CRConum-V10 | Pages et « Main toujours » décidés le 13/11/2026. |
| MentiAnalyser | Relire sa passation ; ménage `CLAUDE.md`, synchronisation règle 63 et tests de la CI le 17/11/2026 (`823c904`) ; annonce AGORA, rôles symétriques et relais « pull » (`74eae2c`) ; `AGENTS.md` à jour. |

## Reste à propager

Ce sont des actions à vérifier **dans les sessions des projets concernés**,
pas une autorisation de les ouvrir tous. États ci-dessous issus des notes
antérieures ; aucun contrôle distant de ces projets effectué par cette refonte.

1. **Entrées et copies de consignes** au prochain « pull » : vérifier le ménage
   des `CLAUDE.md` et les puces `AGENTS.md` définies dans `CLAUDE.md` de MD-LIB.
   Ménage déjà consigné pour sms-mail-multi, PAPPERBOARD, SpeedDial et GDINV2
   (17/11/2026 : `4269bb3` ménage, `73ca910` puces `AGENTS.md`) ; autres
   projets actifs à vérifier. Autorisations/tests/Main/fin de tâche déjà
   consignés dans NEWGEN, NextStep, sms-mail-multi, PAPPERBOARD, SpeedDial,
   CRConum-V10 et MentiAnalyser selon leurs spécificités ; vérifier aussi les
   précisions récentes dans ces copies. Ne pas recréer des copies communes
   intégrales dans les `CLAUDE.md`.
2. **Gestionnaire de mots de passe, règle 69** : copie consignée dans les
   projets ci-dessus. PAPPERBOARD : connexion animateur conforme (vérifié le
   17/11/2026, `admin.php:90-96`, corrigée le 15/11 par `a883ce8`). Autres copies
   actives à vérifier au passage, ainsi que « bouton qui lance l'application ».
   SpeedDial : conforme, précisions reportées dans `AGENTS.md` le 17/11/2026
   (`0959152`).
3. **Contrôle CHANTIERS, seuil de 30 Ko** : reporté le 16/11 dans NEWGEN et
   NextStep, présent dans sms-mail-multi, PAPPERBOARD le 17/11/2026 (`fabcea0`) ;
   GDINV2 le 17/11/2026 (`8bd7b16`, hook `SessionStart` commité) ; reste
   FICHES_MEMO_ACTION_KOLB au prochain passage. Hook PAPPERBOARD auparavant refusé par
   la plateforme : ne pas contourner ; son installation reste à l'utilisateur.
4. **Déploiement** : rappel consigné dans SMS-mail, sms-mail-multi, GDINV2 et
   PAPPERBOARD, SpeedDial le 17/11/2026 (`6b59330`) ; autres projets actifs à vérifier. Installation du hook
   vérifiée le 30/10/2026 dans un environnement « Micky » seulement ; second
   compte et autres environnements non vérifiés. Détecter les outils présents,
   ne pas supposer un hook universel.
5. **AGORA, autonomie et relais** : test du §9 encore non consigné pour
   sms-mail-multi, pptx-creator, FICHES_MEMO_ACTION_KOLB, PAPPERBOARD, SpeedDial
   et CRConum-V10. Relais nommant le dépôt consigné dans GDINV2, sms-mail-multi
   et MentiAnalyser (17/11/2026, `74eae2c`) ; vérifier les autres actifs quand
   un bloc doit circuler. Adapter aussi les copies
   aux rôles symétriques aux prochains passages, en gardant les garanties (§9/§13).
   GDINV2 : écart assumé du 22/09/2026 (« Entretien », « compléter, pas
   réécrire ») présent et consigné dans son `AGORA.md` le 17/11/2026 (`6238968`). pptx-creator : la première
   installation était restée sur la branche imposée ; vérifier la circulation
   sur `main` dès qu'un vrai bloc AGORA doit passer entre sessions (§7), selon
   les protections du projet. État actuel de ces copies non vérifié ici.
   **Libellé de l'annonce et rôle du contradicteur** (constat AG-003,
   16/11/2026) : les `CLAUDE.md` de NEWGEN (`origin/main` `0aee1b5`) et NextStep
   (`a73f5c0`) annoncent encore « Bloc AG-00N commité. → Dis « pull » à Codex »
   et fixent « Contradicteur : Codex ». Au prochain passage dans chaque projet :
   écrire « publié dans <owner/dépôt> » (`agora.md` §4) et ouvrir le rôle aux
   deux sens (auteur Codex → Claude, §12). Pas de rupture en attendant.
   PAPPERBOARD fait le 17/11/2026 (`fabcea0` : `CLAUDE.md` §6 et `AGORA.md`) ;
   GDINV2 le 17/11/2026 (`a8d7b33` : `CLAUDE.md`, `AGORA.md`, `AGENTS.md`).
   sms-mail-multi fait le 17/11/2026 (`CLAUDE.md` : annonce, critère 7 et sécurité).
   SpeedDial fait le 17/11/2026 (`6b59330` : `CLAUDE.md`, `AGORA.md`, puce
   « Relecteur d'un autre éditeur » dans `AGENTS.md`).
   NEWGEN et NextStep faits le 17/11/2026 (`CLAUDE.md`, `AGORA.md` de NEWGEN, puce
   « Relecteur d'un autre éditeur » dans les deux `AGENTS.md`).
6. **FICHES_MEMO_ACTION_KOLB** : règle de confidentialité des captures indiquée
   non reportée au constat du 06/10/2026, à vérifier dans son contexte.
7. **Chiffres diffusés** : l'écart de taux de présence du 20/10 (50 % / 75 %) n'a plus
   d'objet dans le code : une seule règle depuis AG-032/037 (`tauxPresence`, `utils.js:683`,
   identique dans NextStep ; même règle dans `api/lib/bilan.php:114`), vérifié le 19/11/2026.
   Chiffres réels non recomptés ici : c'est l'audit Codex du bilan, avant le 05/12, dans NEWGEN.

Les règles sur données enregistrées, chiffres affichés, mails ou archives se
reportent seulement si leur contexte existe. FICHES_MEMO_ACTION_KOLB et
pptx-creator ne nécessitaient pas les règles de calcul sans données/chiffres
concernés ; réexaminer si leur usage change. Les projets personnels gardent
leur politique propre ; les références institutionnelles restent conditionnelles.

## Pistes

- **Appliquée le 29/11/2026 (proposée par Codex) — Révision à examiner dans le relais.** Le §4 d'`agora.md` identifie le dépôt et le bloc ; son §6 indique la révision lue par l'auteur. AG-067 de NEWGEN indique les deux révisions livrées dans la réponse. Ajouter à la phrase de relais la révision à examiner par dépôt touché, ou préciser qu'il s'agit d'un choix avant code. Charge faible.
- **Appliquée le 29/11/2026 en simple rappel (proposée par Codex) — Décision restante en tête du bloc.** AG-066 de NEWGEN contient un arbitrage et des suites sous « Blocs ouverts ». Réutiliser le champ « Si personne ne répond » pour rendre visible la prochaine action ; à la clôture, noter la décision, la révision des corrections et transférer les vérifications restantes dans `CHANTIERS.md` conformément au §8. Charge faible.
- **Proposée le 29/11/2026 — Essai d'autonomie au prochain bloc de SpeedDial.** Le test du §9 reste non consigné pour ce projet. Sur un bloc réel, faire le relais manuel vers l'autre éditeur dans une session sans MD-LIB et noter dépôt, bloc et commit de réponse. L'essai dépend d'un prochain bloc et d'une session indépendante. Charge d'un passage de relecture.
- **Proposée et appliquée le 29/11/2026 (Claude) — Gabarit unique.** Le gabarit vivait dans `AGORA.md` et `agora.md` §6 ; seule la copie autonome de `AGORA.md` reste, `agora.md` y renvoie.
- **Proposée le 29/11/2026 (Claude), en attente — Script `check-agora.sh`.** Contrôle des champs du gabarit et du total des verdicts, sans échec. À reprendre si les blocs se multiplient.
- **Proposée le 29/11/2026 (Claude), en attente — Exemples limites au critère 7.** Une ligne au §3, seulement si un cas réel gêne.
