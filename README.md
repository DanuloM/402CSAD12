# 402CSAD12

ПІП: [ПІП]

Група: [група]

Варіант 12: TypeScript, npm scripts, Vitest

## Короткий опис

Цей репозиторій містить інструкції для AI-агента build-engineer у VS Code
Copilot. Агент створює кросплатформний TypeScript-проєкт Hello World із
npm scripts, юніт-тестами Vitest і CI на GitHub Actions для Windows, Linux
та macOS.

## Запуск агента

1. Відкрити папку репозиторію у VS Code.
2. Відкрити Copilot Chat.
3. Вибрати агента `build-engineer`.
4. Виконати команду `/init`.

## Commands

- `/git-init` — перевірити Git-репозиторій і налаштувати `.gitignore`.
- `/create-project` — створити TypeScript scaffold проєкту `hello`.
- `/create-build` — налаштувати збірку, Vitest-тести та CI-скрипти.
- `/create-actions` — створити GitHub Actions workflow.
- `/check` — перевірити готовність проєкту та вивести таблицю PASS/FAIL.
- `/init` — послідовно виконати всі кроки створення та фінальну перевірку.
