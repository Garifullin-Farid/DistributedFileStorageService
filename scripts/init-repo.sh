#!/usr/bin/env bash
set -euo pipefail

if [ -d .git ]; then
  echo "Уже инициализирован" >&2
  exit 1
fi

git init -b main
bash scripts/install-hooks.sh

commit() {
  local msg="$1"
  shift
  git add -- "$@"
  git commit -q -m "$msg"
}

commit "chore: добавить .gitignore, .editorconfig и README" .gitignore .editorconfig README.md CONTRIBUTING.md CHANGELOG.md
commit "ci: добавить проверку коммитов, workflows GitHub Actions и скрипты метрик" .github .githooks scripts
commit "build: добавить Docker Compose и Dockerfile сервисов" docker-compose.yml .env.example coordinator/Dockerfile coordinator/.dockerignore frontend/Dockerfile frontend/nginx.conf frontend/.dockerignore
commit "build(coordinator): настроить Maven, Checkstyle, JaCoCo и интеграционные тесты" coordinator/pom.xml coordinator/checkstyle.xml coordinator/src/main/resources/application.yml coordinator/src/main/java/ru/dfs/coordinator/CoordinatorApplication.java coordinator/src/main/java/ru/dfs/coordinator/config
commit "feat(db): добавить схему БД, миграции Flyway и JPA-сущности" coordinator/src/main/resources/db coordinator/src/main/java/ru/dfs/coordinator/file coordinator/src/main/java/ru/dfs/coordinator/chunk coordinator/src/main/java/ru/dfs/coordinator/node coordinator/src/main/java/ru/dfs/coordinator/user coordinator/src/main/java/ru/dfs/coordinator/common
commit "feat(auth): добавить регистрацию и авторизацию на JWT" coordinator/src/main/java/ru/dfs/coordinator/auth coordinator/src/main/java/ru/dfs/coordinator/security coordinator/src/main/java/ru/dfs/coordinator/health
commit "feat(quota): добавить квоты хранилища и профиль пользователя" coordinator/src/main/java/ru/dfs/coordinator/profile
commit "test(coordinator): добавить модульные и интеграционные тесты" coordinator/src/test
commit "feat(ui): добавить каркас веб-интерфейса, вход, регистрацию и профиль" frontend

git log --oneline
