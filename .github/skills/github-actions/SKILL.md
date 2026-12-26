---
name: github-actions
description: Застосовувати для створення GitHub Actions CI, який запускає кросплатформні ci.sh/ci.bat без прямих команд npm/node/tsc/vitest та без секретів.
---

# GitHub Actions

## Вхід

Потрібно, щоб у репозиторії вже існували:

- `ci.sh`
- `ci.bat`

Для цього skill `ci.sh` і `ci.bat` мають бути готовими до запуску.

## Вихід

Створити `.github/workflows/ci.yml` з такими вимогами:

- тригери `push` і `pull_request`;
- для обох тригерів гілки `develop` і `master`;
- одна job з matrix:

  ```yaml
  strategy:
    fail-fast: false
    matrix:
      os:
        - ubuntu-latest
        - windows-latest
        - macos-latest
  ```

- `runs-on: ${{ matrix.os }}`;
- крок checkout через `actions/checkout`;
- крок `actions/setup-node@v4` з `node-version: "20"`;
- запуск `./ci.sh` на не-Windows системах:

  ```yaml
  if: runner.os != 'Windows'
  shell: bash
  run: ./ci.sh
  ```

- запуск `ci.bat` на Windows:

  ```yaml
  if: runner.os == 'Windows'
  shell: cmd
  run: ci.bat
  ```

- upload artifact через `actions/upload-artifact@v4`:

  ```yaml
  with:
    name: hello-${{ matrix.os }}
    path: dist/
    if-no-files-found: error
  ```

Приклад повного файлу:

```yaml
name: CI

on:
  push:
    branches:
      - develop
      - master
  pull_request:
    branches:
      - develop
      - master

jobs:
  build:
    runs-on: ${{ matrix.os }}
    strategy:
      fail-fast: false
      matrix:
        os:
          - ubuntu-latest
          - windows-latest
          - macos-latest

    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: "20"

      - name: Run Unix CI
        if: runner.os != 'Windows'
        shell: bash
        run: ./ci.sh

      - name: Run Windows CI
        if: runner.os == 'Windows'
        shell: cmd
        run: ci.bat

      - name: Upload dist
        uses: actions/upload-artifact@v4
        with:
          name: hello-${{ matrix.os }}
          path: dist/
          if-no-files-found: error
```

## Правила

- Не перезаписувати наявний `.github/workflows/ci.yml` без перевірки його вмісту.
- Якщо файл існує й відрізняється, повідомити про конфлікт і не змінювати його.
- У кожному кроку `run` використовувати лише `./ci.sh` або `ci.bat`.
- У `ci.yml` не використовувати напряму `npm`, `node`, `tsc` або `vitest`.
- Не дублювати логіку збірки, тестування чи встановлення залежностей у workflow.
- Не використовувати секрети, токени, паролі або інші облікові дані.
- Не публікувати дані або конфіденційну інформацію.
- Не додавати до workflow кроки, що читають або передають секрети.
- Для `ci.sh` перевірити виконуваний режим; на Unix runner його треба запускати
  як `./ci.sh`.

## Перевірки

1. Перевірити, що YAML є валідним. Якщо доступний `actionlint`, запустити:

   ```bash
   actionlint
   ```

   Інакше перевірити YAML через Python:

   ```bash
   python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
   ```

2. Перевірити, що у файлі присутні:

   - `ubuntu-latest`;
   - `windows-latest`;
   - `macos-latest`.

3. Перевірити, що в усіх кроках `run` присутні лише `./ci.sh` або `ci.bat`.
4. Перевірити, що у файлі немає слів `token`, `password` або `secret`.
5. Перевірити, що `ci.sh` має виконуваний режим.
6. Перевірити, що artifact має ім’я `hello-${{ matrix.os }}`, шлях `dist/` і
   `if-no-files-found: error`.

## Типова помилка

Якщо `ci.sh` не має прав на виконання:

- зупинити перевірку;
- показати причину;
- не вважати workflow успішним;
- встановити виконуваний режим командою:

  ```bash
  git update-index --chmod=+x ci.sh
  ```

Після цього повторно перевірити режим і запуск.

## Приклад входу

```yaml
ci.sh: present
ci.bat: present
```

## Очікуваний результат

```text
.github/workflows/ci.yml
```

Workflow має:

- тригери `push` і `pull_request` для `develop` і `master`;
- matrix для `ubuntu-latest`, `windows-latest`, `macos-latest`;
- кроки checkout і setup-node@v4;
- запуск тільки `./ci.sh` або `ci.bat`;
- upload artifact `hello-${{ matrix.os }}` з `dist/`;
- відсутність секретів і прямих команд npm/node/tsc/vitest.
