#!/bin/bash
# check-taille.sh — signale les fichiers communs de MD-LIB devenus trop longs
# (chargés à chaque session : coût en quota). Lancé à la main ; n'échoue jamais.
# Seuils = estimations à ajuster (CHANTIERS.md, pistes du 29/11/2026).
cd "$(dirname "$0")/.." || exit 0
verifier() { # fichier max_lignes max_ko
  [ -f "$1" ] || return 0
  l=$(wc -l < "$1"); k=$(( $(wc -c < "$1") / 1024 ))
  if [ "$l" -gt "$2" ] || [ "$k" -gt "$3" ]; then
    echo "🧹 $1 : $l lignes (plafond $2), $k Ko (plafond $3 Ko) → proposer un ménage à l'utilisateur"
  fi
}
verifier collaboration.md 500 30
verifier CLAUDE.md 150 8
verifier AGENTS.md 250 20
exit 0
