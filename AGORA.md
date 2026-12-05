# AGORA — MD-LIB

Débats entre sessions indépendantes : travail de Claude relu par Codex,
travail de Codex relu par Claude. Le contradicteur lit les fichiers réels du
dépôt ; l'utilisateur fait le relais et tranche. Règles : `agora.md` §2 à §5
et §12. Le dépôt Git porte le débat, `CHANTIERS.md` porte la suite du travail.

Quand soumettre et quand s'en abstenir : `agora.md` §2 et §3 (ce dépôt étant
la source canonique de la règle, elle est ici à portée de main — ce n'est pas
le cas dans un projet consommateur).

## Pour répondre à un bloc

- **Jamais de réponse à son propre bloc.** Vérifier le commit de dépôt
  (`git log -1 --format=%B <sha du bloc>`) et la provenance du relais.
  Claude : vrai trailer `Claude-Session:` quand disponible. Codex : éditeur
  OpenAI, commit et trace de tâche disponible ; un trailer
  `Codex-Session: local:<id>` est une trace locale, pas un identifiant natif.
  Le champ `Auteur`, un identifiant local ou deux libellés différents ne
  prouvent pas seuls l'indépendance ; recouper avec le relais utilisateur et
  l'outil du répondant. Si l'identité reste incertaine, le signaler et demander
  l'arbitrage de l'utilisateur avant réponse (`agora.md` §10).
- **Append-only pendant le débat** : ajouter sa réponse, sans réécrire celle
  d'une autre session. Avant de rédiger, `git fetch origin main` puis
  `git merge --ff-only origin/main`, en préservant les modifications locales,
  et relire le fichier. Publier le commit vérifié **sur `main`**, selon les
  contrôles du projet. En cas de divergence, préserver le travail et reporter
  l'ajout depuis une copie à jour ; ni force-push ni rebase publié (§7).
- **Aucune donnée d'usager** dans un bloc : pas de ligne d'export, pas de log
  brut (`rgpd-securite.md`).

**Cycle** : bloc publié sur `main` → utilisateur dit « pull » au contradicteur
dans `maswaddpt47-cmyk/MD-LIB` → réponse publiée → utilisateur tranche.
Phrase complète : « pull maswaddpt47-cmyk/MD-LIB, lis son `AGORA.md`, réponds
à AG-00N sur <objet de la relecture>, tu es <Codex ou Claude, session B> ».
Pour l'objet, écrire « la livraison au commit `<SHA livré>` » ou « le choix
avant code sur `<SHA de base>` ». Indiquer un SHA par dépôt touché.
Aucune notification automatique entre comptes ou outils. L'AGORA ne bloque
pas le travail indépendant ; un acte irréversible reste soumis avant le code.
Une seule vérification de livraison, puis correction des écarts démontrés
sans nouveau tour d'office.

## Sincérité

1. **« Amendé » n'est valable que s'il nomme ce qui serait faux, manquant ou
   coûteux** si la proposition était appliquée telle quelle. Un amendement qui
   ne change ni code, ni décision, ni chiffre est un « confirmé ».
2. **« Confirmé » est une réponse pleine**, pas un aveu d'inutilité. Ne jamais
   chercher un amendement pour justifier sa présence.
3. **Aucune appréciation** de la proposition ni de son auteur : une réponse
   commence par un constat.

Le tableau des blocs tranchés porte le verdict et le total des trois issues.
**Le total est une alerte, pas un objectif** : le verdict découle de la
contrainte 1 appliquée au bloc, jamais de la série.

## Gabarit

```markdown
## AG-00N — Titre court — ouvert le JJ/MM/AAAA
**Auteur** : <Claude ou Codex, trace de session/travail> — lu sur `<sha court>`
**Proposition** : trois lignes maximum.
**Critère déclencheur** : n° et lequel (`agora.md` §2).
**Contradicteur** : Codex | Claude (session B)
**Ce que ça engage** : ce qui serait coûteux à défaire.
**Non vérifié par l'auteur** : limites de la vérification.
**Si personne ne répond, je fais quoi ?** : suite autorisée et décision restante.
**Où regarder** : fichier.md:120-180

### Réponse — <Codex ou Claude> — JJ/MM/AAAA
**Auteur** : <autre session/travail, trace disponible> — lu sur `<sha court>`
**Verdict** : confirmé | amendé | contredit
**Constat** : avec fichier:ligne, mesure ou log.
**Amendement** : ...

### Tranché le JJ/MM/AAAA — décision : ...
```

« Si personne ne répond » porte la décision restante et la prochaine action,
visibles en tête du bloc. À la clôture, les vérifications restantes vont dans
`CHANTIERS.md`.

## Brainstorming (déclencheur, 05/12/2026)

Phrase de l'utilisateur : **« Brainstorming Agora — [sujet] »**. Hors déclencheur
du `agora.md` §2 et sans décision de code ; bloc `BR-xxx`, tableau à part, hors
total des verdicts. Si le message donne déjà résultat attendu, contexte et
contraintes, passer aux brouillons. Sinon, la session qui le reçoit pose, en un
seul message et seulement ce qui manque : (1) résultat attendu : pistes, choix
entre options ou idée à mettre à l'épreuve ; (2) contexte : existant, déjà
essayé, documents à lire ; (3) contraintes : à préserver, modifiable. L'utilisateur
transmet le **même texte** aux deux sessions. Chacun écrit ses idées avant de lire
celles de l'autre (bonne foi, non vérifiable par Git ; le dire si ce n'est pas le
cas), puis critique croisée (une idée à approfondir, une hypothèse à vérifier) et
synthèse. L'utilisateur décide. Essai des 05/12/2026 : BR-001, BR-002 ci-dessous.

---

# Blocs ouverts

Aucun.

# Blocs tranchés

Total cumulé : 0 confirmé, 3 amendé, 0 contredit. Récits et preuves dans Git.

| Bloc | Décision | Verdict |
|---|---|---|
| AG-001 | 22/09/2026 — copie autonome : gabarit et règles de réponse | amendé |
| AG-002 | 17/10/2026 — alléger le suivi sans perdre les garanties et renvois | amendé |
| AG-003 | 16/11/2026 — réorganiser les instructions communes : §1-13, 71 règles, cinq familles conservés ; trois pertes corrigées (`c8cd55e`) ; Codex outil autorisé au CD47 | amendé |

## Brainstorming d'essai (hors total des verdicts)

| Bloc | Décision |
|---|---|
| BR-001 | 05/12/2026 — alléger `collaboration.md` : écarté pour l'instant, gain mesuré ≈ 2,3 % sur la règle 69 (essai Claude seul) ; à reprendre si `check-taille.sh` alerte. Récit : Git, `fdaf7cb`. Piste consignée dans `CHANTIERS.md`. |
| BR-002 | 05/12/2026 — contrôle des renvois « règle N » : prototype concluant (plages, suffixes, absents), mais aucun renvoi cassé aujourd'hui ; script non écrit, piste en attente dans `CHANTIERS.md`. Récit : Git, `fc2aff2`. |

**Essai de brainstorming clos le 05/12/2026** sur décision de l'utilisateur (deux sujets, BR-001 et BR-002). Aucune règle ajoutée à `agora.md` ni à `collaboration.md` ; AGORA reste le seul cadre. Si le besoin revient, rouvrir un bloc BR-xxx.
