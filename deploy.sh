#!/bin/bash

# Деплой Vox на Vercel

echo "🚀 Начинаем деплой Vox..."

# 1. Компилируем проект
echo "📦 Компиляция..."
npm run build

# 2. Если есть vercel CLI
if command -v vercel &> /dev/null; then
    echo "🌐 Деплой через Vercel CLI..."
    vercel --prod
else
    echo "📤 Готово! Файлы в папке dist/"
    echo ""
    echo "Для деплоя:"
    echo "1. Зайдите на https://vercel.com"
    echo "2. Нажмите 'Add New Project'"
    echo "3. Выберите этот репозиторий"
    echo "4. Нажмите 'Deploy'"
    echo ""
    echo "ИЛИ установите Vercel CLI:"
    echo "npm i -g vercel"
    echo "vercel --prod"
fi
