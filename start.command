#!/bin/zsh
# Запускает тренажёр по локальному адресу — так браузер сохраняет прогресс.
# Закрой это окно Терминала, когда закончишь.
cd "$(dirname "$0")" || exit 1
PORT=8777
while lsof -i :$PORT >/dev/null 2>&1; do PORT=$((PORT+1)); done
echo "Тренажёр: http://localhost:$PORT"
echo "Чтобы остановить — закрой это окно или нажми Control-C."
( sleep 1; open "http://localhost:$PORT/index.html" ) &
python3 -m http.server $PORT --bind 127.0.0.1
