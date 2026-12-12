#!/usr/bin/env bash

PORT=5050
URL="http://localhost:$PORT"

echo "Statische site starten en browser openen op $URL ..."

# Open na 1 seconde de standaardbrowser op macOS op de achtergrond
(sleep 1 && open "$URL") &

if command -v python3 &> /dev/null; then
    python3 -m http.server "$PORT" --bind 127.0.0.1
elif command -v npx &> /dev/null; then
    npx --yes serve -l "tcp://127.0.0.1:$PORT"
elif command -v php &> /dev/null; then
    php -S "127.0.0.1:$PORT"
else
    echo "Fout: Geen geschikte webserver gevonden (Python 3, Node.js of PHP)."
    exit 1
fi
