---
description: Створити кросплатформний GitHub Actions workflow за інструкціями github-actions.
agent: build-engineer
---

# Create Actions

## Передумови

- Поточний каталог має бути Git-репозиторієм.
- Файли `ci.sh` і `ci.bat` мають існувати.
- Файл `.github/skills/github-actions/SKILL.md` має існувати.

## Дії

1. Перевірити наявність входів:

   ```bash
   test -f ci.sh
   test -f ci.bat
   ```

2. Відкрити й виконати інструкції зі skill:

   `.github/skills/github-actions/SKILL.md`

3. Дотримуватися всіх правил skill, зокрема не перезаписувати наявний workflow
   без перевірки та не використовувати прямі команди npm/node/tsc/vitest у
   кроках `run`.

4. Створити або перевірити `.github/workflows/ci.yml`.

5. Запустити перевірки YAML і вмісту workflow.

## Очікувані файли

- `.github/workflows/ci.yml`

## Команди перевірки

Перевірити валідність YAML:

```bash
python -c "import yaml; yaml.safe_load(open('.github/workflows/ci.yml', encoding='utf-8'))"
```

Якщо доступний `actionlint`, можна замість цього запустити:

```bash
actionlint
```

Перевірити наявність трьох ОС:

```bash
grep -q "ubuntu-latest" .github/workflows/ci.yml
grep -q "windows-latest" .github/workflows/ci.yml
grep -q "macos-latest" .github/workflows/ci.yml
```

Перевірити, що кроки `run` викликають лише `ci.sh` або `ci.bat`:

```bash
grep -E "^[[:space:]]*run:" .github/workflows/ci.yml
```

Кожен рядок `run` має дорівнювати `./ci.sh` або `ci.bat`. У workflow не має бути
прямих команд `npm`, `node`, `tsc` або `vitest`.

## Повідомлення про помилку

При помилці:

1. негайно зупинитися;
2. показати точну причину та вивід команди;
3. не вважати роботу успішною;
4. не приховувати помилку та не робити success-shaped fallback;
5. продовжити лише після усунення причини та повторного запуску перевірок.

## Ідемпотентність

- Повторний запуск має перевірити наявний `.github/workflows/ci.yml` перед
  зміною.
- Якщо workflow уже має очікуваний вміст, не змінювати його.
- Якщо файл існує з іншим вмістом, повідомити про конфлікт і не перезаписувати
  його.
- Не дублювати тригери, matrix, кроки або artifact.
- Не видаляти файли чи каталоги.
