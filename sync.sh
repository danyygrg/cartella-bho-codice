#!/bin/bash

# Script per automatizzare add, commit e push

# 1. Controlla se è un repository git
if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
  echo "Errore: questa non è una cartella Git."
  exit 1
fi

# 2. Ottieni il nome del branch corrente
BRANCH=$(git rev-parse --abbrev-ref HEAD)

# 3. Chiedi il messaggio del commit se non passato come argomento
MESSAGE=$1
if [ -z "$MESSAGE" ]; then
  read -p "Inserisci il messaggio del commit: " MESSAGE
fi

# Se il messaggio è ancora vuoto, usa un default
if [ -z "$MESSAGE" ]; then
  MESSAGE="Update $(date +'%Y-%m-%d %H:%M:%S')"
fi

# 4. Esegui i comandi Git
echo "Staging delle modifiche..."
git add .

echo "Esecuzione del commit: '$MESSAGE'..."
git commit -m "$MESSAGE"

echo "Pushing sul branch '$BRANCH'..."
git push origin "$BRANCH"

if [ $? -eq 0 ]; then
  echo "Successo! Modifiche caricate su GitHub."
else
  echo "Errore durante il push. Controlla la tua connessione o le credenziali."
fi
