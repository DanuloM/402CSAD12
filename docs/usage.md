# Використання

## Запуск агента у VS Code

1. Відкрити папку репозиторію у VS Code.
2. Відкрити Copilot Chat.
3. Вибрати агента `build-engineer`.
4. Виконати команду:

   ```text
   /init
   ```

Для перевірки готовності проєкту без змін виконати:

```text
/check
```

## Локальна збірка й перевірка

Для Linux і macOS:

```bash
./ci.sh
```

Для Windows:

```bat
ci.bat
```

Скрипти виконують:

```text
npm ci
npm run build
npm test
```

Якщо `package-lock.json` відсутній, скрипти використовують `npm install`.

## Запуск hello

Після успішної збірки:

```bash
node dist/hello.js
```

Очікуваний вивід:

```text
Hello, World!
```

## Запуск тестів

```bash
npm test
```

## Окрема збірка TypeScript

```bash
npm run build
```
