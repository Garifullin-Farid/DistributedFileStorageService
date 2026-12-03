# Работа с репозиторием

## Коммиты

Conventional Commits: `<тип>(<область>): <описание>`.

Типы: feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert.

```
feat(auth): добавить регистрацию
fix(upload): не создавать запись при обрыве загрузки
```

Проверка выполняется хуком (`bash scripts/install-hooks.sh`) и в CI для pull request.

## Ветки

GitHub Flow: `main` защищена, работа ведётся в ветках `feat/…`, `fix/…`, `docs/…`, `chore/…`, `ci/…`, слияние через pull request (squash).

## Релизы

Версии по SemVer, тег `vX.Y.Z` запускает сборку и публикацию релиза:

```bash
git tag -a v0.1.0 -m "Этап 1"
git push origin v0.1.0
```
