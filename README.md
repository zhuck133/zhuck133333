# Библиотечная система — Library System

Учебный проект по дисциплине «Методы и средства проектирования ИС и технологий».  
**Вариант:** Библиотека
**Язык:** Python 3.10+

---

## Архитектура

```
┌─────────────────────────────┐        HTTP (REST API)       ┌──────────────────────────┐
│   Сервер (консольный)       │ ◄──────────────────────────► │   Клиент (оконный)       │
│   FastAPI + SQLite          │                              │   Tkinter GUI            │
│   Порт: 8000                │                              │                          │
└─────────────────────────────┘                              └──────────────────────────┘
```

**Шаблон проектирования:** Repository Pattern  
`AbstractRepository` → `BookOrmRepository` (ORM) / `BookSqlRepository` (raw SQL)

---

## Требования

- Python 3.10 или выше
- pip

---

## Установка

```bash
# Перейти в папку проекта
cd "путь/к/Проекту"

# Установить зависимости
py -3 -m pip install -r requirements.txt
```

---

## Запуск

### 1. Запустить сервер (консольный проект)
```bash
py -3 run_server.py
```
Сервер стартует на `http://localhost:8000`  
При первом запуске автоматически создаётся БД и добавляются начальные данные.

### 2. Запустить клиент (оконный проект) — в отдельном окне терминала
```bash
py -3 run_client.py
```

### Данные по умолчанию
| Логин | Пароль | Роль |
|-------|--------|------|
| admin | admin123 | Администратор |

---

## Запуск тестов

```bash
py -3 -m pytest tests/ -v
```

Результат: **38 тестов, все проходят** ✅

---

## Структура проекта

```
Проект/
├── server/                        ← Консольный сервер
│   ├── database/
│   │   ├── models.py              ← ORM-модели (10 таблиц)
│   │   ├── connection.py          ← Подключение к SQLite
│   │   └── seed.py                ← Начальные данные
│   ├── repositories/
│   │   ├── base.py                ← AbstractRepository (паттерн Repository)
│   │   ├── orm_repository.py      ← CRUD через SQLAlchemy ORM
│   │   └── sql_repository.py      ← CRUD через raw SQL запросы
│   ├── services/
│   │   ├── auth_service.py        ← Авторизация, bcrypt хеширование
│   │   └── book_service.py        ← Бизнес-логика аренды/бронирования
│   ├── api/
│   │   ├── schemas.py             ← Pydantic схемы (валидация)
│   │   └── routes/                ← HTTP маршруты
│   │       ├── auth.py
│   │       ├── books.py
│   │       ├── readers.py
│   │       ├── rentals.py
│   │       ├── halls.py
│   │       └── genres.py
│   └── main.py                    ← Точка входа сервера
├── client/                        ← Оконный клиент (Tkinter)
│   ├── api_client.py              ← HTTP-клиент (requests)
│   ├── views/
│   │   ├── login_view.py          ← Окно входа/регистрации
│   │   ├── books_view.py          ← Управление книгами
│   │   ├── readers_view.py        ← Управление читателями
│   │   ├── rentals_view.py        ← Аренда и бронирование
│   │   └── halls_view.py          ← Залы, компьютеры, лицензии
│   └── main.py                    ← Точка входа клиента
├── tests/
│   ├── conftest.py                ← Фикстуры pytest
│   ├── unit/
│   │   ├── test_auth.py           ← Тесты авторизации (8 тестов)
│   │   ├── test_repositories.py   ← Тесты ORM и SQL репозиториев (13 тестов)
│   │   └── test_book_service.py   ← Тесты бизнес-логики (7 тестов)
│   └── integration/
│       └── test_api.py            ← Сквозные API-тесты (10 тестов)
├── diagrams/
│   ├── idef0.md                   ← IDEF0 диаграммы
│   ├── idef3_dfd.md               ← IDEF3 и DFD диаграммы
│   ├── uml_class.puml             ← UML: диаграмма классов
│   ├── uml_use_cases.puml         ← UML: диаграмма вариантов использования
│   ├── uml_sequence.puml          ← UML: диаграмма последовательности
│   └── db_schema.puml             ← Схема базы данных
├── run_server.py                  ← Запуск сервера
├── run_client.py                  ← Запуск клиента
├── requirements.txt
└── pytest.ini
```

---

## База данных

10 таблиц SQLite:

| Таблица | Назначение |
|---------|------------|
| `users` | Пользователи системы (логин, хеш пароля, роль) |
| `readers` | Профили читателей |
| `genres` | Жанры книг |
| `books` | Каталог книг |
| `halls` | Залы (читальные и компьютерные) |
| `rentals` | Записи об аренде книг |
| `reservations` | Бронирование книг |
| `computers` | Компьютеры в залах |
| `electronic_licenses` | Лицензии электронных библиотек |
| `computer_sessions` | Сессии работы за ПК |

---

## API Endpoints

| Метод | URL | Описание |
|-------|-----|----------|
| POST | `/auth/register` | Регистрация |
| POST | `/auth/login` | Вход |
| GET | `/books/` | Список книг (ORM или SQL) |
| POST | `/books/` | Добавить книгу |
| PUT | `/books/{id}` | Изменить книгу |
| DELETE | `/books/{id}` | Удалить книгу |
| POST | `/books/search/` | Поиск с фильтром |
| GET | `/readers/` | Список читателей |
| POST | `/readers/search/` | Поиск читателей |
| POST | `/rentals/` | Оформить аренду |
| POST | `/rentals/{id}/return` | Вернуть книгу |
| POST | `/reservations/` | Забронировать |
| POST | `/reservations/{id}/cancel` | Отменить бронь |
| GET | `/halls/` | Залы |
| GET | `/computers/` | Компьютеры |
| PUT | `/computers/{id}` | Изменить статус ПК |
| GET | `/licenses/` | Лицензии |

Swagger UI доступен по адресу: `http://localhost:8000/docs`

---

## Git ветки

- `master` — основная ветка (стабильная версия)
- `feature/search-and-filters` — ветка разработки функционала поиска

---

## Технологии

| Технология | Назначение |
|------------|------------|
| Python 3.10+ | Язык программирования |
| FastAPI | REST API сервер |
| SQLAlchemy | ORM для работы с БД |
| SQLite | База данных |
| bcrypt | Хеширование паролей |
| Tkinter | GUI клиент |
| requests | HTTP-клиент |
| pytest | Тестирование |
| Pydantic | Валидация данных |
