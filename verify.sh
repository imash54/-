#!/usr/bin/env bash
# Быстрая проверка сервера за 2 секунды (лайфхак из инструкции).
set -euo pipefail
PORT="${OMNIROUTE_PORT:-20128}"
echo "Проверка OmniRoute на http://127.0.0.1:${PORT} ..."
curl -s -w "\nHTTP %{http_code}\n" "http://127.0.0.1:${PORT}/api/health" || echo "Не отвечает — запусти omniroute в отдельном терминале."
