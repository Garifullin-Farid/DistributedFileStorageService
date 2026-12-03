# Распределённое хранилище файлов

Веб-сервис распределённого хранилища файлов с репликацией данных между узлами и автоматическим восстановлением.

## Состав

- `coordinator` — сервис-координатор (Java 21, Spring Boot, PostgreSQL, Flyway)
- `frontend` — веб-интерфейс (React, Vite)
- `docker-compose.yml` — запуск системы целиком

## Запуск

```bash
cp .env.example .env
docker compose up --build
```

Интерфейс: http://localhost (порт задаётся `FRONTEND_PORT`), API: http://localhost:8080/api/health.

## Разработка

```bash
bash scripts/install-hooks.sh
cd coordinator && mvn verify
cd frontend && npm install && npm run lint && npm run test:coverage
```

Для интеграционных тестов нужна PostgreSQL (`DB_URL`, `DB_USER`, `DB_PASSWORD`).

## API

| Метод | Путь | Описание |
|-------|------|----------|
| POST | `/api/auth/register` | регистрация |
| POST | `/api/auth/login` | вход |
| GET | `/api/profile` | профиль и квота |
| GET | `/api/health` | проверка работы |

Правила работы с репозиторием: [CONTRIBUTING.md](CONTRIBUTING.md). История изменений: [CHANGELOG.md](CHANGELOG.md).
