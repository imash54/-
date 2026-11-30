@echo off
chcp 65001 >nul
title freeclaude — Claude Code via OmniRoute (Kiro AI)

REM ============================================================
REM  freeclaude.bat — EshkereHypeShop: быстрый запуск Claude Code
REM  через локальный OmniRoute (Шаг 6 из инструкции).
REM
REM  КАК НАСТРОИТЬ (один раз):
REM    1. Создай папку C:\bat и положи этот файл внутрь.
REM    2. Вставь свой ключ из Шага 4 (API Manager ^> Create key)
REM       в строки ANTHROPIC_API_KEY и ANTHROPIC_AUTH_TOKEN ниже.
REM    3. Сохрани через Ctrl+S (звездочка * должна исчезнуть).
REM    4. (По желанию) добавь C:\bat в PATH Windows — тогда
REM       freeclaude можно запускать из любой папки проекта.
REM
REM  КАК ЗАПУСТИТЬ:
REM    - Сначала запусти omniroute (отдельное черное окно, не закрывать).
REM    - Затем двойной клик по этому файлу.
REM ============================================================

REM --- Настройки: порт и ключ (кавычки ОБЯЗАТЕЛЬНО сохранять!) ---
set "ANTHROPIC_BASE_URL=http://localhost:20128"
set "ANTHROPIC_API_KEY=ВАШ_КЛЮЧ_ИЗ_ШАГА_4"
set "ANTHROPIC_AUTH_TOKEN=ВАШ_КЛЮЧ_ИЗ_ШАГА_4"
set "ANTHROPIC_MODEL=kiro/claude-sonnet-4-5"
set "ANTHROPIC_SMALL_FAST_MODEL=kiro/claude-haiku-4-5"

REM --- Если ключ задан через системную переменную OMNIROUTE_API_KEY,
REM --- он имеет приоритет над заглушкой выше (удобно для setx-привязки, FAQ #11).
if not "%OMNIROUTE_API_KEY%"=="" (
    set "ANTHROPIC_API_KEY=%OMNIROUTE_API_KEY%"
    set "ANTHROPIC_AUTH_TOKEN=%OMNIROUTE_API_KEY%"
)

REM --- Проверка 1: сервер OmniRoute отвечает? (быстрая проверка за 2 сек) ---
curl -s -o nul -w "%%{http_code}" http://127.0.0.1:20128/api/health | findstr /C:"200" >nul
if errorlevel 1 (
    echo [ОШИБКА] OmniRoute не отвечает на http://127.0.0.1:20128
    echo.
    echo  Решение:
    echo   1. Открой CMD от имени администратора и выполни: omniroute
    echo   2. Не закрывай это черное окно — пока оно открыто, сервер работает.
    echo   3. Проверь в браузере: http://127.0.0.1:20128 — должна открыться панель.
    echo.
    echo  Подробнее: FAQ #5 (порт занят) и #20 (Waiting...).
    pause
    exit /b 1
)

REM --- Проверка 2: ключ не остался заглушкой ---
echo %ANTHROPIC_API_KEY% | findstr /C:"ВАШ_КЛЮЧ" >nul
if not errorlevel 1 (
    echo [ВНИМАНИЕ] Ключ еще не вставлен (осталась заглушка ВАШ_КЛЮЧ_ИЗ_ШАГА_4).
    echo  Открой этот файл через "Изменить", вставь ключ из API Manager
    echo  (Шаг 4) в обе строки, нажми Ctrl+S и запусти снова.
    echo.
    pause
    exit /b 1
)

REM --- Проверка 3: команда claude найдена? (Шаг 5) ---
where claude >nul 2>&1
if errorlevel 1 (
    echo [ОШИБКА] Команда claude не найдена.
    echo.
    echo  Решение: закрой это окно, открой НОВОЕ окно CMD от имени
    echo  администратора и выполни:
    echo    winget install Anthropic.ClaudeCode
    echo  или:
    echo    npm install -g @anthropic-ai/claude-code
    echo  Затем закрой и снова открой CMD и запусти freeclaude.bat.
    echo  Подробнее: FAQ #2.
    echo.
    pause
    exit /b 1
)

echo [OK] OmniRoute отвечает, ключ задан, claude найден. Запускаю...
echo      Base URL : %ANTHROPIC_BASE_URL%
echo      Model    : %ANTHROPIC_MODEL%
echo      Fast     : %ANTHROPIC_SMALL_FAST_MODEL%
echo.
echo  Подсказки в чате:
echo    /model   — переключить модель (Sonnet для кода, Haiku для мелочей)
echo    /clear   — очистить контекст перед новой задачей (экономит квоту!)
echo    /compact — сжать длинный диалог
echo    /cost    — расход токенов за сессию
echo.
echo  В консоли мышка не работает: выбор стрелками Up/Down + Enter.
echo  Не открывай 3-4 окна claude сразу — достаточно одного.
echo ============================================================

claude %*

REM --- FAQ #13: окно не мелькает, а показывает ошибку ---
pause
