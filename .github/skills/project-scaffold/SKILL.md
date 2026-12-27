---
name: project-scaffold
description: Застосовувати під час створення початкового TypeScript/npm scaffold для проєкту hello, коли потрібно створити вихідні файли, порожні каталоги tests/ і docs/ та README без перезаписування наявних файлів.
---

# Project Scaffold

## Вхід

- `language=TypeScript`
- `project_name=hello`

## Вихід

Створити таку структуру проєкту:

- `src/hello.ts` — друкує рівно `Hello, World!` і використовує `add`.
- `src/add.ts` — експортує:

  ```ts
  export function add(a: number, b: number): number {
    return a + b;
  }
  ```

- Порожні каталоги `tests/` і `docs/`.
- `README.md`, якщо його ще немає.

Для `src/hello.ts` використати `add` таким чином, щоб результат виконання
програми залишався рівно `Hello, World!`. Наприклад:

```ts
import { add } from "./add";

if (add(1, 1) === 2) {
  console.log("Hello, World!");
}
```

## Правила

- Не перезаписувати наявні файли.
- Перед створенням перевірити, чи цільовий файл уже існує.
- Якщо файл існує й його вміст відрізняється від очікуваного, повідомити про
  конфлікт і не змінювати файл.
- Якщо файл існує з очікуваним вмістом, вважати його вже створеним і не
  дублювати зміни.
- Не видаляти наявні файли або каталоги.
- Створювати порожні каталоги `tests/` і `docs/` лише якщо їх немає.
- Створювати `README.md` лише якщо він відсутній; наявний README не змінювати.

## Перевірки

1. Перевірити, що `src/hello.ts` існує.
2. Перевірити, що `src/add.ts` існує та експортує `add(a, b)`.
3. Перевірити, що каталоги `tests/` і `docs/` існують.
4. Виконати збірку:

   ```bash
   npm run build
   ```

5. Після успішної збірки запустити:

   ```bash
   node dist/hello.js
   ```

   Очікуваний вивід: `Hello, World!`.

## Типова помилка

Якщо `src/hello.ts` або `src/add.ts` уже існує з іншим вмістом:

- зупинити scaffold;
- показати точну причину;
- не перезаписувати файл;
- не вважати scaffold успішним.

## Приклад входу

```yaml
language: TypeScript
project_name: hello
```

## Очікуваний результат

```text
src/
├── hello.ts
└── add.ts
tests/
docs/
README.md
```

Після:

```bash
npm run build
node dist/hello.js
```

команда `node dist/hello.js` друкує:

```text
Hello, World!
```
