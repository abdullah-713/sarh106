# ✅ قائمة التحقق من النشر / Deployment Checklist

## قبل البدء / Before Starting

- [ ] تأكد من أن لديك وصول SSH إلى Hostinger
- [ ] تأكد من أن لديك بيانات قاعدة البيانات
- [ ] قم بعمل نسخة احتياطية من أي بيانات مهمة

---

## الخطوة 1: رفع الملفات / Upload Files

**الطريقة 1: عبر FileZilla/WinSCP**
- [ ] حمل FileZilla أو WinSCP
- [ ] اتصل بالسيرفر:
  - Host: `sftp://145.223.119.139`
  - Port: `65002`
  - Username: `u850419603`
- [ ] ارفع جميع ملفات المشروع إلى `public_html`

**الطريقة 2: عبر SSH وGit**
```bash
ssh -p 65002 u850419603@145.223.119.139
cd public_html
git clone <repository-url> .
```

- [ ] تم رفع جميع الملفات

---

## الخطوة 2: تشغيل النشر التلقائي / Run Deployment

```bash
# تأكد من أنك في مجلد المشروع
cd /home/u850419603/domains/sarh.online/public_html

# شغل السكريبت
bash deploy.sh
```

**أثناء التشغيل:**
- [ ] اختر "1" لـ Fresh install (حذف وإعادة إنشاء قاعدة البيانات)
- [ ] اختر "y" لتشغيل Seeders (إذا كانت موجودة)
- [ ] اختر "y" لبناء الأصول

---

## الخطوة 3: التحقق من .env / Verify .env

```bash
nano .env
```

**تحقق من هذه الإعدادات:**
```env
APP_URL=https://sarh.online
DB_HOST=localhost
DB_DATABASE=u850419603_sarh_db
DB_USERNAME=u850419603_sarh_db
DB_PASSWORD=Goolbx512!!
APP_DEBUG=false
APP_ENV=production
```

- [ ] جميع الإعدادات صحيحة
- [ ] `APP_DEBUG=false` ✅
- [ ] `APP_ENV=production` ✅

---

## الخطوة 4: ضبط Document Root / Set Document Root

**في لوحة تحكم Hostinger:**
1. [ ] اذهب إلى Domains
2. [ ] اختر sarh.online
3. [ ] Advanced → Change document root
4. [ ] غير إلى: `public_html/public`
5. [ ] احفظ التغييرات

---

## الخطوة 5: الصلاحيات والإعدادات / Permissions & Settings

```bash
# ضبط الصلاحيات
chmod -R 755 storage bootstrap/cache

# إنشاء رابط التخزين
php artisan storage:link

# تحسين الأداء
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

- [ ] تم ضبط الصلاحيات
- [ ] تم إنشاء رابط التخزين
- [ ] تم تحسين الكاش

---

## الخطوة 6: قاعدة البيانات / Database

```bash
# حذف وإعادة إنشاء الجداول
php artisan migrate:fresh --force

# أو استخدام الأمر المخصص
php artisan db:fresh-install --force

# تشغيل Seeders
php artisan db:seed --force
```

- [ ] تم حذف الجداول القديمة
- [ ] تم إنشاء الجداول الجديدة
- [ ] تم تشغيل Seeders (إذا لزم الأمر)

---

## الخطوة 7: اختبار الموقع / Test Website

```bash
# اختبار الاتصال بقاعدة البيانات
php artisan tinker
>>> DB::connection()->getPdo();
>>> exit
```

**زيارة الموقع:**
- [ ] https://sarh.online يعمل بشكل صحيح
- [ ] صفحة تسجيل الدخول تعمل: https://sarh.online/login
- [ ] لا توجد أخطاء 500
- [ ] الصور والأصول تظهر بشكل صحيح

---

## الخطوة 8: الأمان النهائي / Final Security

```bash
# تحقق من .env
cat .env | grep APP_DEBUG
# يجب أن يكون: APP_DEBUG=false

# اختياري: حذف سكريبتات الإعداد
rm setup-env.sh
```

- [ ] `APP_DEBUG=false` في .env
- [ ] ملف .env غير متاح للعموم
- [ ] تم حذف setup-env.sh (اختياري)
- [ ] تم تفعيل SSL/HTTPS

---

## الخطوة 9: نسخ احتياطية / Backups

```bash
# في cPanel أو عبر SSH
mysqldump -u u850419603_sarh_db -p u850419603_sarh_db > backup-$(date +%Y%m%d).sql
```

- [ ] تم إعداد نسخ احتياطية تلقائية
- [ ] تم حفظ نسخة احتياطية أولية

---

## ✅ النشر مكتمل! / Deployment Complete!

عند إتمام جميع الخطوات أعلاه، يكون موقعك جاهزاً!

**الوصول:**
- 🌐 الموقع: https://sarh.online
- 👤 لوحة الإدارة: https://sarh.online/login

---

## 🐛 إذا واجهت مشاكل / If You Face Issues

### خطأ 500
```bash
tail -f storage/logs/laravel.log
chmod -R 755 storage bootstrap/cache
php artisan cache:clear
php artisan config:clear
```

### مشكلة قاعدة البيانات
```bash
php artisan tinker
>>> DB::connection()->getPdo();
```

### الصفحات لا تعمل (404)
- تحقق من Document Root (يجب أن يشير إلى `public`)
- تحقق من `.htaccess` في مجلد public

### الصور لا تظهر
```bash
php artisan storage:link
npm run build
```

---

## 📞 موارد مفيدة / Helpful Resources

- 📖 [الدليل الكامل العربي](دليل-النشر-العربي.md)
- 📖 [Full Deployment Guide](DEPLOYMENT.md)
- 📖 [Quick Start Guide](QUICKSTART.md)
- 💻 [Laravel Documentation](https://laravel.com/docs)

---

**تم إنشاء هذا الدليل بتاريخ:** January 29, 2026

**آخر تحديث:** تحقق من تاريخ آخر commit في Git
