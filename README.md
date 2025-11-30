# Board Games Store

Веб-приложение интернет-магазина настольных игр, созданное с использованием Laravel и Vue.js.

## Технологии

- **Backend**: Laravel 10
- **Frontend**: Vue.js 3, Vue Router, Pinia
- **Аутентификация**: Laravel Sanctum
- **Сборка**: Vite

## Требования

- PHP >= 8.1
- Composer
- Node.js >= 16.x и npm
- MySQL или другая поддерживаемая БД

## Установка

### 1. Установите зависимости PHP:
```bash
composer install
```

### 2. Установите зависимости Node.js:
```bash
npm install
```

### 3. Настройте окружение:
Создайте файл `.env` на основе `.env.example` и настройте:
- `APP_KEY` - будет сгенерирован автоматически
- `DB_*` - настройки базы данных

### 4. Сгенерируйте ключ приложения:
```bash
php artisan key:generate
```

### 5. Настройте базу данных:
Создайте базу данных и укажите настройки в `.env`:
```
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=board_games_store
DB_USERNAME=root
DB_PASSWORD=
```

### 6. Запустите миграции:
```bash
php artisan migrate
```

### 7. Скопируйте ресурсы (изображения, иконки, шрифты):
```powershell
# Windows PowerShell
.\copy-assets.ps1
```

Или вручную скопируйте:
- `Icons/` → `public/Icons/`
- `Images/` → `public/Images/`
- `fonts/` → `public/fonts/`

### 8. Запустите сервер разработки:

**Терминал 1 - Laravel:**
```bash
php artisan serve
```

**Терминал 2 - Vite (для разработки):**
```bash
npm run dev
```

Или для production сборки:
```bash
npm run build
```

Приложение будет доступно по адресу: `http://localhost:8000`

## Структура проекта

```
├── app/
│   ├── Http/
│   │   ├── Controllers/     # API контроллеры
│   │   └── Middleware/      # Middleware
│   └── Models/              # Eloquent модели
├── resources/
│   ├── js/
│   │   ├── components/      # Vue компоненты
│   │   ├── views/           # Vue страницы
│   │   ├── stores/          # Pinia stores
│   │   └── router/          # Vue Router
│   ├── css/                 # Стили
│   └── views/               # Blade шаблоны
├── routes/
│   ├── api.php              # API маршруты
│   └── web.php              # Web маршруты
└── public/                  # Публичные файлы
    ├── Icons/               # Иконки
    ├── Images/              # Изображения
    └── fonts/               # Шрифты
```

## API Endpoints

### Публичные:
- `GET /api/products` - Получить список товаров

### Аутентификация:
- `POST /api/register` - Регистрация пользователя
  ```json
  {
    "name": "Имя",
    "email": "email@example.com",
    "password": "password",
    "password_confirmation": "password"
  }
  ```

- `POST /api/login` - Вход в систему
  ```json
  {
    "email": "email@example.com",
    "password": "password"
  }
  ```

### Защищенные (требуют токен в заголовке `Authorization: Bearer {token}`):
- `POST /api/logout` - Выход из системы
- `GET /api/user` - Получить информацию о текущем пользователе

## Функциональность

- ✅ Главная страница с каталогом товаров
- ✅ Система регистрации и авторизации
- ✅ Адаптивный дизайн
- ✅ Интеграция с Laravel Sanctum для аутентификации
- ✅ Управление состоянием через Pinia
- ✅ Роутинг через Vue Router

## Разработка

### Сборка для production:
```bash
npm run build
```

### Запуск тестов:
```bash
php artisan test
```

## Лицензия

MIT

