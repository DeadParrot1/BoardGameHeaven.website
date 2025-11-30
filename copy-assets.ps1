# Скрипт для копирования ресурсов в public директорию

Write-Host "Копирование ресурсов..." -ForegroundColor Green

# Создаем директории если их нет
New-Item -ItemType Directory -Force -Path "public\Icons" | Out-Null
New-Item -ItemType Directory -Force -Path "public\Images" | Out-Null
New-Item -ItemType Directory -Force -Path "public\fonts" | Out-Null

# Копируем файлы
if (Test-Path "Icons") {
    Copy-Item -Path "Icons\*" -Destination "public\Icons\" -Recurse -Force
    Write-Host "Иконки скопированы" -ForegroundColor Green
}

if (Test-Path "Images") {
    Copy-Item -Path "Images\*" -Destination "public\Images\" -Recurse -Force
    Write-Host "Изображения скопированы" -ForegroundColor Green
}

if (Test-Path "fonts") {
    Copy-Item -Path "fonts\*" -Destination "public\fonts\" -Recurse -Force
    Write-Host "Шрифты скопированы" -ForegroundColor Green
}

Write-Host "Готово!" -ForegroundColor Green


