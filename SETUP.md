# Инструкция по установке и запуску

## Быстрый старт

### Шаг 1: Установка зависимостей

```bash
# PHP зависимости
composer install

# Node.js зависимости
npm install
```

### Шаг 2: Настройка окружения

1. Скопируйте `.env.example` в `.env` (или создайте вручную)
2. Настройте базу данных в `.env`:
   ```
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=board_games_store
   DB_USERNAME=root
   DB_PASSWORD=ваш_пароль
   ```

### Шаг 3: Генерация ключа и миграции

```bash
# Генерация ключа приложения
php artisan key:generate

# Создание таблиц в БД
php artisan migrate
```

### Шаг 4: Копирование ресурсов

**Windows PowerShell:**
```powershell
.\copy-assets.ps1
```

**Вручную:**
- Скопируйте папку `Icons` в `public/Icons`
- Скопируйте папку `Images` в `public/Images`
- Скопируйте папку `fonts` в `public/fonts`

### Шаг 5: Запуск серверов

Откройте два терминала:

**Терминал 1 (Laravel):**
```bash
php artisan serve
```

**Терминал 2 (Vite):**
```bash
npm run dev
```

### Шаг 6: Откройте в браузере

Перейдите по адресу: `http://localhost:8000`

## Решение проблем

### Ошибка подключения к БД
- Убедитесь, что MySQL запущен
- Проверьте настройки в `.env`
- Убедитесь, что база данных создана

### Ошибки с ресурсами (изображения, иконки)
- Убедитесь, что файлы скопированы в `public/`
- Проверьте права доступа к файлам

### Ошибки компиляции Vue
- Удалите `node_modules` и `package-lock.json`
- Выполните `npm install` заново


