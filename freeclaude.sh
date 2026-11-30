#!/usr/bin/env bash
# freeclaude.sh — Linux/macOS аналог freeclaude.bat (Шаг 6).
# Запускает Claude Code через локальный OmniRoute (Kiro AI).
#
# Настройка (один раз):
#   1. Вставь свой ключ из Шага 4 (API Manager > Create key)
#      в ANTHROPIC_API_KEY / ANTHROPIC_AUTH_TOKEN ниже,
#      либо задай OMNIROUTE_API_KEY в окружении.
#   2. chmod +x freeclaude.sh
#   3. Сначала запусти omniroute (отдельный терминал, не закрывать),
#      затем ./freeclaude.sh
set -euo pipefail

PORT="${OMNIROUTE_PORT:-20128}"
export ANTHROPIC_BASE_URL="http://localhost:${PORT}"
export ANTHROPIC_API_KEY="${OMNIROUTE_API_KEY:-ВАШ_КЛЮЧ_ИЗ_ШАГА_4}"
export ANTHROPIC_AUTH_TOKEN="${OMNIROUTE_API_KEY:-ВАШ_КЛЮЧ_ИЗ_ШАГА_4}"
export ANTHROPIC_MODEL="kiro/claude-sonnet-4-5"
export ANTHROPIC_SMALL_FAST_MODEL="kiro/claude-haiku-4-5"

# Проверка сервера (быстрая проверка за 2 секунды)
if ! curl -sf "http://127.0.0.1:${PORT}/api/health" >/dev/null 2>&1; then
  echo "[ОШИБКА] OmniRoute не отвечает на http://127.0.0.1:${PORT}" >&2
  echo "  Решение: запусти omniroute в отдельном терминале и не закрывай его." >&2
  echo "  Проверка: открой http://127.0.0.1:${PORT} в браузере." >&2
  exit 1
fi

if [[ "$ANTHROPIC_API_KEY" == "ВАШ_КЛЮЧ_ИЗ_ШАГА_4" ]]; then
  echo "[ВНИМАНИЕ] Ключ не задан (заглушка). Задай OMNIROUTE_API_KEY или отредактируй скрипт." >&2
  exit 1
fi

if ! command -v claude >/dev/null 2>&1; then
  echo "[ОШИБКА] Команда claude не найдена. Установи: npm install -g @anthropic-ai/claude-code" >&2
  exit 1
fi

echo "[OK] OmniRoute отвечает, ключ задан, claude найден. Запускаю..."
echo "     Base URL: ${ANTHROPIC_BASE_URL}"
echo "     Model:    ${ANTHROPIC_MODEL}"
echo "     Fast:     ${ANTHROPIC_SMALL_FAST_MODEL}"
echo "     Подсказки: /model /clear /compact /cost"

exec claude "$@"
