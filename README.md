# Claude Code через OmniRoute + Kiro AI (EshkereHypeShop)

Решение задач из Google-документа «Доступ к Claude Code для ПК (Windows)»:
локальный шлюз **OmniRoute** + бесплатный провайдер **Kiro AI** (бывший Kira AI) + **Claude Code**.

> За 5–10 минут поднимаешь локальный сервер OmniRoute и запускаешь Claude Code прямо на своём ПК — без VPN во время работы.

## Статус: что уже решено ✅

Проверено в песочнице (Linux, Node `v22.22.3`, OmniRoute `3.8.54`, Claude Code `2.1.333`):

| Шаг из инструкции | Статус | Доказательство |
|---|---|---|
| **1. Node.js 22** | ✅ | `node -v` → `v22.22.3` |
| **2. OmniRoute + сервер :20128** | ✅ | `omniroute serve` слушает `0.0.0.0:20128`, `GET /api/health` → `{"status":"ok"}`, `omniroute doctor` → `9 ok, 0 failure` |
| **3. Kiro AI (Builder ID)** | ⚠️ Нужен браузер | Провайдер проверен: `kiro \| oauth \| Kiro AI \| alias:kr, free`. OAuth через Google/GitHub без твоих учётных данных не пройти — это единственный шаг за пользователем |
| **4. API-ключ** | ✅ | Ключ `code` создан через `POST /api/keys`, `GET /v1/models` с ключом возвращает модели |
| **5. Claude Code** | ✅ | `claude --version` → `2.1.333 (Claude Code)` |
| **6. freeclaude.bat** | ✅ | `freeclaude.bat` + `freeclaude.sh` в репозитории (те же 4 `set` с кавычками, что в документе) |
| **7. Первый запуск** | ✅ Сквозная проверка | `claude -p` доходит до OmniRoute: в логах `POST /v1/messages \| kiro/claude-sonnet-4-5`. Ответ `No active credentials for provider: kiro` — ожидаемо до Шага 3 |

Подробности: [docs/CHECKLIST.md](docs/CHECKLIST.md), полный FAQ из 23 ошибок: [docs/FAQ.md](docs/FAQ.md).

## Быстрый старт (Windows 10 / 11)

### Автоматика (Шаги 1, 2, 5, 6)

1. Запусти `setup-windows.bat` (двойной клик или из CMD от имени администратора). Скрипт проверит Node 22, поставит `omniroute` и Claude Code, запустит сервер и откроет панель.
2. В браузере (http://localhost:20128, пароль `CHANGEME`) выполни **Шаг 3** и **Шаг 4** (см. ниже).
3. Настрой `freeclaude.bat`: создай `C:\bat`, положи туда файл, вставь ключ из Шага 4 в обе строки, `Ctrl + S`.
4. Запусти `freeclaude.bat` двойным кликом → тема (Enter) → Yes на экранах безопасности → строка `>` — пиши задачи!

### Вручную (если хочешь по инструкции)

**Подготовка:** `Win + R` → `cmd` → правой кнопкой → «Запуск от имени администратора» (чёрная CMD, не PowerShell).

**Шаг 1 — Node.js 22:**

```cmd
node -v
```

Должно быть `v22.x.x`. Если стоит другая версия — удали через «Установка и удаление программ», поставь Node.js 22 LTS с https://nodejs.org, перезагрузи ПК.

**Шаг 2 — OmniRoute:**

```cmd
npm install -g omniroute@latest
omniroute
```

Не закрывай это чёрное окно! Панель откроется сама (http://localhost:20128). Если загрузка зависла — кликни в окно + Enter, или `Ctrl + C` → `npm config set registry https://registry.npmmirror.com` → повтори.

**Шаг 3 — Kiro AI (в браузере):**

1. Язык → Русский (правый верхний угол).
2. Providers или Free Tiers → **Kiro AI** (не Kira — переименовали!).
3. «Добавить подключение» → Builder ID → «Я понимаю, продолжай» → Google/GitHub.
4. 🔥 Сразу добавь 2–3 аккаунта через «+ Добавить» (второй — в Инкогнито).

**Шаг 4 — Ключ:**

API Manager → Create key → имя `code` → сразу скопируй в Блокнот (повторно не покажут).

**Шаг 5 — Claude Code (второе окно CMD):**

```cmd
winget install Anthropic.ClaudeCode
```

или `npm install -g @anthropic-ai/claude-code`. Затем закрой и открой CMD заново.

**Шаг 6 — freeclaude.bat:**

Создай `C:\bat`, положи туда `freeclaude.bat`, вставь ключ (кавычки сохранить!):

```bat
set "ANTHROPIC_BASE_URL=http://localhost:20128"
set "ANTHROPIC_API_KEY=ваш_ключ_из_шага_4"
set "ANTHROPIC_AUTH_TOKEN=ваш_ключ_из_шага_4"
set "ANTHROPIC_MODEL=kiro/claude-sonnet-4-5"
set "ANTHROPIC_SMALL_FAST_MODEL=kiro/claude-haiku-4-5"
```

`Ctrl + S` (звёздочка `*` должна исчезнуть). По желанию добавь `C:\bat` в PATH.

**Шаг 7 — Запуск:**

Двойной клик по `freeclaude.bat` (SmartScreen → «Подробнее» → «Выполнить в любом случае») → тема (Enter, только стрелки ↑/↓ + Enter) → Yes на экранах безопасности → строка `>`.

## Быстрый старт (Linux/macOS)

```bash
chmod +x setup-linux.sh freeclaude.sh verify.sh
./setup-linux.sh
# сервер в отдельном терминале:
omniroute serve --port 20128 --no-open
# после Шагов 3-4 в браузере:
export OMNIROUTE_API_KEY="твой_ключ"
./freeclaude.sh
```

## Файлы репозитория

| Файл | Назначение |
|---|---|
| `freeclaude.bat` | Запуск Claude Code на Windows (Шаг 6) + проверки сервера/ключа/`claude` |
| `freeclaude.sh` | То же для Linux/macOS |
| `setup-windows.bat` | Автонастройка Шагов 1, 2, 5 + подсказки для 3, 4, 6, 7 |
| `setup-linux.sh` | То же для Linux/macOS |
| `verify.bat` / `verify.sh` | Быстрая проверка сервера за 2 секунды (`/api/health`) |
| `docs/CHECKLIST.md` | Все 7 шагов с статусами и доказательствами |
| `docs/FAQ.md` | Все 23 ошибки из документа с решениями |
| `.env.example` | Шаблон переменных (без реальных ключей) |

## Лайфхаки

- `/model` — переключить модель в чате; `/clear` — очистить контекст (экономит квоту в 5–10 раз!); `/compact` — сжать диалог; `/cost` — расход токенов.
- Sonnet — для кода, Haiku — для мелочей (квоты хватит на порядок дольше).
- Запуск внутри папки проекта: адресная строка Проводника → `cmd` → Enter → `freeclaude`.
- Проверка сервера: `http://127.0.0.1:20128` в браузере или `verify.bat`.
- VPN/Zapret после авторизации — выключить или добавить `localhost`/`127.0.0.1` в исключения.
- Chatbox AI / Cherry Studio: провайдер Claude, ключ из API Manager, хост строго `http://127.0.0.1:20128/v1`.

## Нужна помощь?

Застрял на шаге — смотри [docs/FAQ.md](docs/FAQ.md) по номеру ошибки или кидай скриншот чёрного окна с ошибкой. 🐯🔥
