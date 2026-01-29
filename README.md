# SARH - نظام إدارة الموارد البشرية / HR Management System

نظام شامل لإدارة الموارد البشرية مبني على Laravel و React.

A comprehensive HR Management System built with Laravel and React.

## 🚀 النشر السريع / Quick Deployment

للنشر على Hostinger، راجع:
For Hostinger deployment, see:

- [دليل البدء السريع / Quick Start Guide](QUICKSTART.md)
- [دليل النشر الكامل / Full Deployment Guide](DEPLOYMENT.md)

## 📋 المتطلبات / Requirements

- PHP 8.2+
- MySQL 5.7+
- Composer
- Node.js & NPM

## 🛠️ التثبيت المحلي / Local Installation

```bash
# تثبيت المكتبات / Install dependencies
composer install
npm install

# إعداد البيئة / Setup environment
cp .env.example .env
php artisan key:generate

# قاعدة البيانات / Database
php artisan migrate
php artisan db:seed

# تشغيل التطبيق / Run application
npm run dev
php artisan serve
```

## 📚 الوثائق / Documentation

- [دليل النشر على Hostinger](DEPLOYMENT.md)
- [دليل البدء السريع](QUICKSTART.md)

## 🔒 الأمان / Security

- تأكد من `APP_DEBUG=false` في الإنتاج
- استخدم كلمات مرور قوية
- احتفظ بنسخ احتياطية منتظمة

- Ensure `APP_DEBUG=false` in production
- Use strong passwords
- Keep regular backups

## 📝 الترخيص / License

MIT