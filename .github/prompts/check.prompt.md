---
description: Перевірити готовність проєкту в режимі тільки читання та показати таблицю PASS/FAIL.
agent: build-engineer
---

# Check

## Режим

Працювати **тільки в режимі читання**.

- Не створювати і не змінювати файли проєкту.
- Тимчасові каталоги `node_modules/` і `dist/` дозволені, якщо вони вже
  ігноруються `.gitignore`.
- Не видаляти файли чи каталоги.
- Не застосовувати виправлення під час перевірки.

## Передумови

- Поточний каталог має бути Git-репозиторієм.
- Команда `git rev-parse --is-inside-work-tree` має завершитися успішно.
- Для перевірки npm потрібні доступні `node` і `npm`.
- Для перевірки YAML потрібен `python` із модулем `yaml` або `actionlint`.

## Перевірки

Виконати всі дев’ять перевірок і вивести таблицю `PASS/FAIL`.

### 1. Інструкційні файли

Перевірити, що існують:

- `.github/agents/build-engineer.agent.md`
- `.github/skills/project-scaffold/SKILL.md`
- `.github/skills/build-and-test/SKILL.md`
- `.github/skills/github-actions/SKILL.md`

### 2. Розділи skills

Для кожного з трьох SKILL.md перевірити наявність розділів:

- `Вхід`
- `Вихід`
- `Перевірки`

### 3. Файли проєкту

Перевірити наявність:

- `src/hello.ts`
- `src/add.ts`
- `tests/basic.test.ts`
- `package.json`
- `package-lock.json`
- `tsconfig.json`
- `ci.sh`
- `ci.bat`

### 4. Встановлення залежностей і збірка

Якщо `package-lock.json` існує, виконати:

```bash
npm ci
```

Інакше виконати:

```bash
npm install --package-lock=false --no-save
```

Після цього виконати:

```bash
npm run build
```

Перевірка PASS лише тоді, коли обидві команди завершуються без помилок і `tsc`
працює без помилок.

### 5. Vitest

Виконати:

```bash
npm test
```

Перевірка PASS лише тоді, коли тест `BasicAddition` показано як passed.

### 6. Результат запуску

Перевірити наявність `dist/hello.js`:

```bash
test -f dist/hello.js
```

Запустити:

```bash
node dist/hello.js
```

Перевірка PASS лише тоді, коли команда завершується без помилок і друкує рівно
`Hello, World!`.

### 7. GitHub Actions workflow

Перевірити `.github/workflows/ci.yml`:

- YAML валідний:

  ```bash
  python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
  ```

  або, якщо доступний `actionlint`:

  ```bash
  actionlint
  ```

- містить `ubuntu-latest`, `windows-latest` і `macos-latest`;
- кожен крок `run` викликає лише `ci.sh` або `ci.bat`;
- у кроках `run` немає прямих команд `npm`, `node`, `tsc` або `vitest`.

### 8. Відстежувані небезпечні файли

Виконати:

```bash
git ls-files
```

Перевірка PASS лише тоді, коли список не містить:

- `build/`
- `dist/`
- `node_modules/`
- `.env`
- `*.key`
- `*.pem`

### 9. `.gitignore`

Перевірити, що `.gitignore` містить окремі рядки:

- `build/`
- `dist/`
- `node_modules/`

## Таблиця результатів

Вивести рівно таку структуру:

```text
| # | Перевірка | Результат |
|---|-----------|-----------|
| 1 | Інструкційні файли | PASS/FAIL |
| 2 | Розділи skills | PASS/FAIL |
| 3 | Файли проєкту | PASS/FAIL |
| 4 | npm ci/install + build | PASS/FAIL |
| 5 | Vitest BasicAddition | PASS/FAIL |
| 6 | dist/hello.js + node | PASS/FAIL |
| 7 | GitHub Actions workflow | PASS/FAIL |
| 8 | Відстежувані небезпечні файли | PASS/FAIL |
| 9 | .gitignore | PASS/FAIL |
```

Після таблиці вивести:

- `STATUS: PASSED`, якщо всі дев’ять перевірок мають `PASS`;
- `STATUS: FAILED`, якщо хоча б одна перевірка має `FAIL`.

Якщо є хоча б один `FAIL`, вказати точний номер і назву перевірки, яка не
пройшла, та причину.

## Повідомлення про помилку

При помилці перевірки:

1. не змінювати проєктні файли;
2. показати точну причину та вивід команди;
3. позначити відповідний рядок таблиці як `FAIL`;
4. не вважати роботу успішною;
5. завершити зі статусом `FAILED`;
6. не приховувати помилку та не робити success-shaped fallback.
