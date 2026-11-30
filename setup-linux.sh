#!/usr/bin/env bash
# setup-linux.sh — автоматизирует Шаги 1, 2, 5, 6 из инструкции для Linux/macOS.
# Шаги 3 (Kiro OAuth) и 4 (ключ) требуют браузера — скрипт подскажет, что нажать.
set -euo pipefail

echo "============================================================"
echo "  EshkereHypeShop: настройка Claude Code через OmniRoute"
echo "  (Linux/macOS, Node.js 22, Kiro AI)"
echo "============================================================"
echo

echo "[Шаг 1] Проверка Node.js..."
if ! command -v node >/dev/null 2>&1; then
  echo "  [ОШИБКА] Node.js не найден. Установи Node.js 22 LTS с https://nodejs.org"
  exit 1
fi
node -v
if ! node -v | grep -q '^v22\.'; then
  echo "  [ОШИБКА] Нужна именно 22-я ветка Node.js (например v22.22.2)."
  exit 1
fi
echo "  [OK] Node.js 22 найден."
echo

echo "[Шаг 2] Установка OmniRoute (2-5 минут)..."
if ! command -v omniroute >/dev/null 2>&1; then
  npm install -g omniroute@latest
else
  echo "  [OK] omniroute уже установлен."
fi
omniroute --version
echo

echo "[Шаг 5] Установка Claude Code..."
if ! command -v claude >/dev/null 2>&1; then
  npm install -g @anthropic-ai/claude-code
else
  echo "  [OK] Claude Code уже установлен."
fi
claude --version
echo

echo "[Шаг 2] Запуск сервера OmniRoute..."
echo "  Панель: http://localhost:20128 (пароль по умолчанию: CHANGEME)"
echo "  Это окно НЕЛЬЗЯ закрывать, пока работаешь в чате."
echo "  Стартовый мастер настройки внутри проходить НЕ нужно."
echo
echo "  Запуск сервера в фоне: omniroute serve --port 20128 --no-open"
echo "  (или просто: omniroute — в отдельном терминале)"
echo

echo "============================================================"
echo "  Осталось вручную (2 минуты в браузере):"
echo "============================================================"
echo
echo "  [Шаг 3] В панели OmniRoute:"
echo "    - Переключи язык на Русский (правый верхний угол)."
echo "    - Открой Providers или Free Tiers, выбери Kiro AI"
echo "      (бывший Kira AI переименовали — ищи именно Kiro AI)."
echo "    - Нажми «Добавить подключение» (Connect) -> Builder ID."
echo "    - Авторизуйся через Google или GitHub и подтверди доступ."
echo "    - ЛАЙФХАК: добавь 2-3 аккаунта через «+ Добавить»."
echo "    - Для второго аккаунта используй режим Инкогнито (FAQ #9)."
echo
echo "  [Шаг 4] В панели OmniRoute:"
echo "    - Перейди во вкладку API Manager."
echo "    - Нажми «Create key», задай имя, например: code."
echo "    - Сразу скопируй ключ — повторно увидеть его нельзя."
echo
echo "  [Шаг 6] Настройка freeclaude.sh:"
echo "    - Вставь ключ в OMNIROUTE_API_KEY или отредактируй скрипт."
echo "    - chmod +x freeclaude.sh && ./freeclaude.sh"
echo
echo "  [Шаг 7] Первый запуск: ./freeclaude.sh, в консоли только"
echo "    стрелки Up/Down + Enter, на экранах безопасности выбирай Yes."
echo "    Строка ввода со значком > — все готово!"
echo
echo "  Полный FAQ (23 ошибки): docs/FAQ.md"
echo "============================================================"
