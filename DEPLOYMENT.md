# دليل النشر على Hostinger / Hostinger Deployment Guide

## العربية

### المتطلبات الأساسية
- استضافة Hostinger مع دعم PHP 8.2 أو أعلى
- قاعدة بيانات MySQL
- وصول SSH

### خطوات النشر

#### 1. رفع الملفات عبر SSH

```bash
# الاتصال بالخادم
ssh -p 65002 u850419603@145.223.119.139

# الانتقال إلى مجلد الموقع (عادة public_html أو domains/sarh.online)
cd domains/sarh.online/public_html
# أو
cd public_html
```

#### 2. رفع ملفات المشروع

قم برفع جميع ملفات المشروع باستثناء:
- مجلد `vendor/`
- مجلد `node_modules/`
- ملف `.env`

يمكنك استخدام:
- FileZilla أو WinSCP لرفع الملفات
- Git clone مباشرة على الخادم (إذا كان المشروع في مستودع خاص)

```bash
# إذا كنت تستخدم git
git clone [repository-url] .
```

#### 3. إعداد ملف .env

```bash
# انسخ ملف .env.example
cp .env.example .env

# قم بتحرير الملف
nano .env
```

قم بتعديل الإعدادات التالية في ملف `.env`:

```env
APP_NAME=SARH
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_URL=https://sarh.online

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=u850419603_sarh_db
DB_USERNAME=u850419603_sarh_db
DB_PASSWORD=Goolbx512!!
```

#### 4. تثبيت المكتبات

```bash
# تثبيت مكتبات Composer
composer install --optimize-autoloader --no-dev

# إنشاء مفتاح التطبيق
php artisan key:generate

# تثبيت مكتبات Node.js (إذا لزم الأمر)
npm install --production

# بناء الأصول
npm run build
```

#### 5. إعداد قاعدة البيانات

لحذف الجداول القديمة وإنشاء قاعدة بيانات جديدة:

```bash
# حذف جميع الجداول وإعادة إنشائها من الصفر
php artisan migrate:fresh

# أو استخدام السكريبت المخصص
php artisan db:fresh-install

# تشغيل البيانات الأولية (إذا كانت موجودة)
php artisan db:seed
```

#### 6. إعداد الصلاحيات

```bash
# تعيين الصلاحيات الصحيحة
chmod -R 755 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
```

#### 7. إعدادات إضافية

```bash
# مسح وإعادة بناء الكاش
php artisan config:cache
php artisan route:cache
php artisan view:cache

# إنشاء رابط التخزين
php artisan storage:link
```

#### 8. إعداد .htaccess

تأكد من أن ملف `.htaccess` موجود في المجلد الجذر. إذا كنت بحاجة لتوجيه الطلبات إلى مجلد `public`:

يجب أن يكون المجلد الجذر للدومين يشير إلى مجلد `public` في Laravel.

في لوحة تحكم Hostinger:
1. اذهب إلى Domains
2. اختر sarh.online
3. اذهب إلى Advanced → Change document root
4. غير المجلد إلى: `public_html/public` (أو المسار الصحيح لمجلد public في مشروعك)

---

## English

### Prerequisites
- Hostinger hosting with PHP 8.2+ support
- MySQL database
- SSH access

### Deployment Steps

#### 1. Connect via SSH

```bash
# Connect to server
ssh -p 65002 u850419603@145.223.119.139

# Navigate to website directory
cd domains/sarh.online/public_html
# or
cd public_html
```

#### 2. Upload Project Files

Upload all project files except:
- `vendor/` directory
- `node_modules/` directory
- `.env` file

You can use:
- FileZilla or WinSCP for file upload
- Direct git clone on server (if project is in a repository)

```bash
# If using git
git clone [repository-url] .
```

#### 3. Configure .env File

```bash
# Copy .env.example
cp .env.example .env

# Edit the file
nano .env
```

Update these settings in `.env`:

```env
APP_NAME=SARH
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_URL=https://sarh.online

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=u850419603_sarh_db
DB_USERNAME=u850419603_sarh_db
DB_PASSWORD=Goolbx512!!
```

#### 4. Install Dependencies

```bash
# Install Composer dependencies
composer install --optimize-autoloader --no-dev

# Generate application key
php artisan key:generate

# Install Node.js dependencies (if needed)
npm install --production

# Build assets
npm run build
```

#### 5. Setup Database

To drop old tables and create fresh database:

```bash
# Drop all tables and recreate from scratch
php artisan migrate:fresh

# Or use custom script
php artisan db:fresh-install

# Seed database (if seeders exist)
php artisan db:seed
```

#### 6. Set Permissions

```bash
# Set correct permissions
chmod -R 755 storage bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
```

#### 7. Additional Configuration

```bash
# Clear and rebuild cache
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Create storage link
php artisan storage:link
```

#### 8. Configure .htaccess

Make sure `.htaccess` exists in the root directory. If you need to redirect requests to `public` folder:

The domain root should point to Laravel's `public` folder.

In Hostinger control panel:
1. Go to Domains
2. Select sarh.online
3. Go to Advanced → Change document root
4. Change directory to: `public_html/public` (or correct path to your public folder)

---

## Important Security Notes / ملاحظات أمنية مهمة

### العربية
- **لا تترك** `APP_DEBUG=true` في بيئة الإنتاج
- تأكد من أن ملف `.env` **غير** متاح للعموم
- قم بتغيير كلمات المرور الافتراضية
- استخدم HTTPS لجميع الطلبات
- احتفظ بنسخ احتياطية منتظمة من قاعدة البيانات

### English
- **Never** leave `APP_DEBUG=true` in production
- Ensure `.env` file is **not** publicly accessible
- Change all default passwords
- Use HTTPS for all requests
- Keep regular database backups

---

## Troubleshooting / حل المشاكل

### صفحة 500 خطأ داخلي / 500 Internal Server Error

```bash
# تحقق من سجلات الأخطاء
tail -f storage/logs/laravel.log

# تأكد من الصلاحيات
chmod -R 755 storage bootstrap/cache

# امسح الكاش
php artisan cache:clear
php artisan config:clear
php artisan view:clear
```

### مشاكل قاعدة البيانات / Database Issues

```bash
# تحقق من الاتصال
php artisan tinker
>>> DB::connection()->getPdo();

# أعد تشغيل الترحيلات
php artisan migrate:fresh
```

### مشاكل الأصول / Assets Not Loading

```bash
# أعد بناء الأصول
npm run build

# تأكد من رابط التخزين
php artisan storage:link
```
