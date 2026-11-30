@echo off
chcp 65001 >nul
title Быстрая проверка OmniRoute (2 секунды)

REM Быстрая проверка сервера за 2 секунды (лайфхак из инструкции):
REM если чат внезапно не отвечает — открой http://127.0.0.1:20128
REM в браузере. Страница не грузится — значит, фоновое окно
REM omniroute случайно закрылось.

echo Проверка OmniRoute на http://127.0.0.1:20128 ...
curl -s -o nul -w "HTTP %%{http_code}\n" http://127.0.0.1:20128/api/health
curl -s http://127.0.0.1:20128/api/health
echo.
echo Если выше нет {"status":"ok"} — запусти omniroute в отдельном
echo черном окне CMD от имени администратора и повтори проверку.
echo Подробнее: FAQ #5, #20.
pause
