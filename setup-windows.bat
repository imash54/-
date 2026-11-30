@echo off
chcp 65001 >nul
title EshkereHypeShop — Автонастройка OmniRoute + Claude Code (Windows)

REM ============================================================
REM  setup-windows.bat — автоматизирует Шаги 1, 2, 5, 6 из инструкции.
REM  Шаги 3 (Kiro OAuth) и 4 (ключ) требуют браузера — скрипт
REM  откроет панель и подскажет, что нажать.
REM
REM  Запуск: двойной клик или из CMD от имени администратора.
REM ============================================================

echo ============================================================
echo   EshkereHypeShop: настройка Claude Code через OmniRoute
echo   (Windows 10 / 11, Node.js 22, Kiro AI)
echo ============================================================
echo.

REM --- Шаг 1: проверка Node.js 22 ---
echo [Шаг 1] Проверка Node.js...
where node >nul 2>&1
if errorlevel 1 (
    echo   [ОШИБКА] Node.js не найден.
    echo   Установи Node.js 22 LTS с https://nodejs.org и повтори.
    echo   Подробнее: FAQ #1, #2.
    pause
    exit /b 1
)
node -v
node -v | findstr /C:"v22." >nul
if errorlevel 1 (
    echo   [ОШИБКА] Нужна именно 22-я ветка Node.js (например v22.22.2).
    echo   Удали текущую версию через "Установка и удаление программ",
    echo   поставь Node.js 22 LTS, перезагрузи ПК и повтори.
    echo   Подробнее: FAQ #1.
    pause
    exit /b 1
)
echo   [OK] Node.js 22 найден.
echo.

REM --- Шаг 2: установка OmniRoute ---
echo [Шаг 2] Установка OmniRoute (2-5 минут)...
where omniroute >nul 2>&1
if errorlevel 1 (
    echo   Ставлю omniroute@latest...
    npm install -g omniroute@latest
    if errorlevel 1 (
        echo   [ОШИБКА] Установка не удалась. Попробуй зеркало:
        echo     npm config set registry https://registry.npmmirror.com
        echo     npm install -g omniroute@latest
        echo   Подробнее: FAQ #1, #4, #5.
        pause
        exit /b 1
    )
) else (
    echo   [OK] omniroute уже установлен.
)
omniroute --version
echo.

REM --- Шаг 5: установка Claude Code ---
echo [Шаг 5] Установка Claude Code...
where claude >nul 2>&1
if errorlevel 1 (
    echo   Ставлю Claude Code...
    winget install Anthropic.ClaudeCode
    if errorlevel 1 (
        echo   winget не сработал, пробую через npm...
        npm install -g @anthropic-ai/claude-code
    )
    echo   [ВАЖНО] Закрой это окно и открой НОВОЕ окно CMD —
    echo   только тогда система увидит команду claude.
) else (
    echo   [OK] Claude Code уже установлен.
)
claude --version
echo.

REM --- Шаг 2 (продолжение): запуск сервера ---
echo [Шаг 2] Запуск сервера OmniRoute...
echo   Откроется панель в браузере (http://localhost:20128).
echo   Стартовый мастер настройки внутри проходить НЕ нужно.
echo   Это черное окно НЕЛЬЗЯ закрывать, пока работаешь в чате.
echo.
echo   Пароль панели по умолчанию: CHANGEME (FAQ #6).
echo   Если просит пароль — введи CHANGEME заглавными английскими.
echo.
start "" cmd /c "omniroute"
timeout /t 5 /nobreak >nul
start http://localhost:20128
echo.

echo ============================================================
echo   Осталось вручную (2 минуты в браузере):
echo ============================================================
echo.
echo   [Шаг 3] В панели OmniRoute:
echo     - Переключи язык на Русский (правый верхний угол).
echo     - Открой Providers или Free Tiers, выбери Kiro AI
echo       (бывший Kira AI переименовали — ищи именно Kiro AI).
echo     - Нажми "Добавить подключение" (Connect) -^> Builder ID.
echo     - Если выскочит предупреждение о стороннем провайдере —
echo       нажми оранжевую кнопку "Я понимаю, продолжай".
echo     - Авторизуйся через Google или GitHub и подтверди доступ.
echo     - ЛАЙФХАК: сразу добавь 2-3 аккаунта (Google + GitHub +
echo       вторая почта) через "+ Добавить" — OmniRoute сам будет
echo       переключаться, когда у одного кончится квота.
echo     - Для второго аккаунта используй режим Инкогнито (FAQ #9).
echo.
echo   [Шаг 4] В панели OmniRoute:
echo     - Перейди во вкладку API Manager.
echo     - Нажми "Create key" и задай имя, например: code.
echo     - Сразу скопируй ключ в Блокнот — повторно увидеть
echo       его нельзя. Вставь ключ в freeclaude.bat (Шаг 6).
echo.
echo   [Шаг 6] Настройка freeclaude.bat:
echo     - Создай папку C:\bat, положи туда freeclaude.bat.
echo     - Правой кнопкой -^> "Изменить", вставь ключ из Шага 4
echo       в обе строки (кавычки сохранить!), Ctrl+S.
echo     - По желанию добавь C:\bat в PATH Windows.
echo.
echo   [Шаг 7] Первый запуск:
echo     - Двойной клик по freeclaude.bat (SmartScreen:
echo       "Подробнее" -^> "Выполнить в любом случае").
echo     - В консоли мышка не работает: стрелки Up/Down + Enter.
echo     - На экранах безопасности/доверяй папке/ключе выбирай Yes.
echo     - Строка ввода со значком ^> — все готово, пиши задачи!
echo.
echo   Полный FAQ (23 ошибки): docs\FAQ.md
echo ============================================================
pause
