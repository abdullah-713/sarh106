# إعداد سريع / Quick Setup

## العربية

### النشر على Hostinger - الدليل السريع

#### الخطوة 1: رفع الملفات
```bash
# الاتصال بالخادم
ssh -p 65002 u850419603@145.223.119.139

# الانتقال إلى مجلد الموقع
cd domains/sarh.online/public_html
# أو
cd public_html
```

#### الخطوة 2: رفع المشروع
يمكنك رفع الملفات باستخدام:
- FileZilla / WinSCP
- أو استخدام git إذا كان المشروع في repository

```bash
# مثال باستخدام git
git clone https://github.com/your-username/sarh106.git .
```

#### الخطوة 3: تشغيل السكريبت التلقائي
```bash
# تشغيل سكريبت النشر
bash deploy.sh
```

السكريبت سيقوم تلقائياً بـ:
- نسخ `.env.example` إلى `.env`
- تثبيت مكتبات Composer
- إنشاء مفتاح التطبيق
- ضبط الصلاحيات
- تشغيل migrations
- تحسين الأداء

#### الخطوة 4: تحديث ملف .env

بعد تشغيل السكريبت، قم بتحديث ملف `.env` بالمعلومات التالية:

```bash
nano .env
```

تأكد من هذه الإعدادات:
```env
APP_URL=https://sarh.online
DB_HOST=localhost
DB_DATABASE=u850419603_sarh_db
DB_USERNAME=u850419603_sarh_db
DB_PASSWORD=Goolbx512!!
```

#### الخطوة 5: إعداد Document Root

في لوحة تحكم Hostinger (hPanel):
1. اذهب إلى **Domains**
2. اختر **sarh.online**
3. انقر على **Advanced**
4. اختر **Change document root**
5. غير المسار إلى: `public_html/public`

#### الخطوة 6: حذف قاعدة البيانات وإعادة الإنشاء

```bash
# حذف جميع الجداول وإنشائها من جديد
php artisan migrate:fresh --force

# أو استخدام الأمر المخصص
php artisan db:fresh-install --force

# إذا كنت تريد تشغيل البيانات الأولية
php artisan db:seed --force
```

---

## English

### Hostinger Deployment - Quick Guide

#### Step 1: Upload Files
```bash
# Connect to server
ssh -p 65002 u850419603@145.223.119.139

# Navigate to website directory
cd domains/sarh.online/public_html
# or
cd public_html
```

#### Step 2: Upload Project
You can upload files using:
- FileZilla / WinSCP
- Or use git if project is in a repository

```bash
# Example using git
git clone https://github.com/your-username/sarh106.git .
```

#### Step 3: Run Automated Script
```bash
# Run deployment script
bash deploy.sh
```

The script will automatically:
- Copy `.env.example` to `.env`
- Install Composer dependencies
- Generate application key
- Set permissions
- Run migrations
- Optimize performance

#### Step 4: Update .env File

After running the script, update `.env` file with your credentials:

```bash
nano .env
```

Make sure these settings are correct:
```env
APP_URL=https://sarh.online
DB_HOST=localhost
DB_DATABASE=u850419603_sarh_db
DB_USERNAME=u850419603_sarh_db
DB_PASSWORD=Goolbx512!!
```

#### Step 5: Setup Document Root

In Hostinger Control Panel (hPanel):
1. Go to **Domains**
2. Select **sarh.online**
3. Click on **Advanced**
4. Choose **Change document root**
5. Change path to: `public_html/public`

#### Step 6: Fresh Database Installation

```bash
# Drop all tables and recreate them
php artisan migrate:fresh --force

# Or use custom command
php artisan db:fresh-install --force

# If you want to run seeders
php artisan db:seed --force
```

---

## الأوامر المفيدة / Useful Commands

### العربية
```bash
# عرض حالة التطبيق
php artisan about

# مسح الكاش
php artisan cache:clear
php artisan config:clear
php artisan view:clear

# عرض قائمة الأوامر المتاحة
php artisan list

# التحقق من الاتصال بقاعدة البيانات
php artisan tinker
>>> DB::connection()->getPdo();
>>> exit

# عرض سجلات الأخطاء
tail -f storage/logs/laravel.log
```

### English
```bash
# Show application status
php artisan about

# Clear cache
php artisan cache:clear
php artisan config:clear
php artisan view:clear

# List available commands
php artisan list

# Test database connection
php artisan tinker
>>> DB::connection()->getPdo();
>>> exit

# View error logs
tail -f storage/logs/laravel.log
```

---

## ملاحظات مهمة / Important Notes

### العربية
⚠️ **أمان:**
- لا تشارك بيانات الدخول الخاصة بك
- قم بتغيير كلمة المرور بعد النشر
- تأكد من `APP_DEBUG=false` في الإنتاج

✅ **نصائح:**
- احتفظ بنسخ احتياطية منتظمة
- راقب سجلات الأخطاء
- استخدم HTTPS دائماً

### English
⚠️ **Security:**
- Don't share your credentials
- Change password after deployment
- Ensure `APP_DEBUG=false` in production

✅ **Tips:**
- Keep regular backups
- Monitor error logs
- Always use HTTPS
