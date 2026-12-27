---
name: build-and-test
description: Застосовувати для налаштування TypeScript/npm збірки, Vitest-тестів і кросплатформних скриптів CI після створення src/hello.ts та src/add.ts.
---

# Build and Test

## Вхід

Потрібно, щоб у репозиторії вже існували:

- `src/hello.ts`
- `src/add.ts`

Перевірити наявність обох файлів перед зміною конфігурації.

## Вихід

Створити або оновити такі файли:

### `package.json`

```json
{
  "name": "hello",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "build": "tsc",
    "start": "node dist/hello.js",
    "test": "vitest run"
  },
  "devDependencies": {
    "typescript": "...",
    "vitest": "...",
    "@types/node": "..."
  }
}
```

Версії залежностей визначаються npm під час `npm install`; поле `devDependencies`
має містити саме `typescript`, `vitest` і `@types/node`.

### `tsconfig.json`

```json
{
  "compilerOptions": {
    "target": "ES2020",
    "module": "commonjs",
    "strict": true,
    "rootDir": "src",
    "outDir": "dist",
    "types": ["node"]
  },
  "include": ["src"]
}
```

### `tests/basic.test.ts`

```ts
import { describe, it, expect } from "vitest";
import { add } from "../src/add";

describe("BasicAddition", () => {
  it("adds two numbers", () => {
    expect(add(2, 3)).toBe(5);
  });
});
```

Тест має назву `BasicAddition`.

### `package-lock.json`

Згенерувати командою:

```bash
npm install
```

Не редагувати `package-lock.json` вручну.

### `ci.sh`

```bash
#!/usr/bin/env bash
set -euo pipefail

if [[ -f package-lock.json ]]; then
  npm ci
else
  npm install
fi

npm run build
npm test
```

Після створення або зміни `ci.sh` встановити виконуваний режим:

```bash
git update-index --chmod=+x ci.sh
```

### `ci.bat`

```bat
@echo off

if exist package-lock.json (
  call npm ci
) else (
  call npm install
)
if not "%errorlevel%"=="0" exit /b %errorlevel%

call npm run build
if not "%errorlevel%"=="0" exit /b %errorlevel%

call npm test
if not "%errorlevel%"=="0" exit /b %errorlevel%
```

Кожну команду `npm` у `ci.bat` викликати через `call`. Після кожної команди
перевіряти `%errorlevel%` і завершувати скрипт ненульовим кодом при помилці.

## Правила

- Не перезаписувати наявні файли без перевірки їхнього поточного вмісту.
- Якщо файл існує з іншим вмістом, повідомити про конфлікт і не змінювати його.
- Не дублювати поля в `package.json`; об’єднати лише потрібні поля та скрипти.
- Для наявного `package.json` зберегти сумісні поля й не видаляти інші дані.
- Не редагувати `package-lock.json` вручну.
- Для `ci.sh` обов’язково встановити виконуваний режим через
  `git update-index --chmod=+x`.
- Не використовувати `npm` без `call` у `ci.bat`.
- Результат `tsc` має лежати в `dist/`.

## Ідемпотентність

Повторний запуск не має:

- дублювати поля або скрипти в `package.json`;
- створювати повторні тестові блоки;
- додавати повторні команди до `ci.sh` або `ci.bat`;
- змінювати наявні файли, якщо їхній вміст уже відповідає очікуваному.

## Перевірки

1. Перевірити, що `src/hello.ts` і `src/add.ts` існують.
2. Запустити збірку:

   ```bash
   npm run build
   ```

   Команда `tsc` має завершитися без помилок.

3. Перевірити, що існує `dist/hello.js`.
4. Запустити:

   ```bash
   node dist/hello.js
   ```

   Очікуваний вивід: `Hello, World!`.

5. Запустити Vitest:

   ```bash
   npm test
   ```

   У результаті має бути показано `BasicAddition passed`.

6. Перевірити, що `ci.sh` має виконуваний режим і містить `set -euo pipefail`.
7. Перевірити, що `ci.bat` викликає кожну команду `npm` через `call` і перевіряє
   `%errorlevel%` після кожної команди.

## Типові помилки

- `node` або `npm` не знайдено: зупинитися, показати причину та не вважати
  роботу успішною.
- `package-lock.json` відсутній для `npm ci`: у `ci.sh` або `ci.bat` використати
  `npm install`.
- Помилка типів у `tsc`: показати точний діагностичний вивід і не продовжувати
  до виправлення.
- У `ci.bat` забули `call` перед `npm`: скрипт обривається після першої
  команди; додати `call` і перевірку `%errorlevel%`.

## Приклад входу

```yaml
src/hello.ts: present
src/add.ts: present
```

## Очікуваний результат

```text
package.json
package-lock.json
tsconfig.json
tests/basic.test.ts
ci.sh
ci.bat
dist/hello.js
```

Після виконання перевірок:

```text
tsc: passed
BasicAddition: passed
node dist/hello.js: Hello, World!
```
