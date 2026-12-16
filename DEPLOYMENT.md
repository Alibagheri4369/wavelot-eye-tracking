# راهنمای دیپلوی پروژه WaveloT.tech روی Vercel

## پیش‌نیازها
- Node.js نسخه 18 یا بالاتر
- حساب کاربری Vercel
- Vercel CLI نصب شده

## مراحل دیپلوی

### 1. نصب وابستگی‌ها
```bash
npm install
```

### 2. تست محلی
```bash
npm run dev
```
پروژه روی http://localhost:3000 اجرا می‌شود.

### 3. ساخت نسخه Production
```bash
npm run build
```
فایل‌های خروجی در پوشه `dist/` ایجاد می‌شوند.

### 4. دیپلوی روی Vercel

#### روش اول: استفاده از Vercel CLI
```bash
# لاگین به Vercel
vercel login

# دیپلوی پروژه
vercel

# دیپلوی نسخه Production
vercel --prod
```

#### روش دوم: استفاده از داشبورد Vercel
1. به https://vercel.com وارد شوید
2. روی "Add New Project" کلیک کنید
3. ریپازیتوری Git را وصل کنید (یا فایل‌ها را آپلود کنید)
4. تنظیمات زیر را انجام دهید:
   - **Project Name**: wavelo
   - **Framework Preset**: Vite
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `npm install`

#### روش سوم: استفاده از GitHub Integration
1. پروژه را به GitHub پوش کنید:
```bash
git remote add origin https://github.com/YOUR_USERNAME/wavelo.git
git push -u origin main
```

2. در Vercel، ریپازیتوری GitHub را وصل کنید
3. Vercel به صورت خودکار با هر push، دیپلوی می‌کند

## تنظیمات پروژه

### فایل vercel.json
```json
{
  "buildCommand": "npm run build",
  "outputDirectory": "dist",
  "devCommand": "npm run dev",
  "installCommand": "npm install",
  "framework": "vite",
  "rewrites": [
    {
      "source": "/(.*)",
      "destination": "/index.html"
    }
  ]
}
```

این تنظیمات:
- دستور بیلد را مشخص می‌کند
- پوشه خروجی را روی `dist` تنظیم می‌کند
- SPA routing را فعال می‌کند (همه مسیرها به index.html هدایت می‌شوند)

## متغیرهای محیطی (Environment Variables)

اگر نیاز به API key دارید، در داشبورد Vercel:
1. به Settings > Environment Variables بروید
2. متغیرهای زیر را اضافه کنید (در صورت نیاز):
   - `GEMINI_API_KEY`: کلید API گوگل جمینی (اختیاری)
   - `APP_URL`: URL برنامه (Vercel خودکار تنظیم می‌کند)

**توجه**: این پروژه فعلاً کاملاً Static است و نیازی به Environment Variables ندارد.

## مشخصات فنی

- **Framework**: React 19 + TypeScript
- **Build Tool**: Vite 8
- **Styling**: Tailwind CSS v4
- **3D Graphics**: Three.js
- **Animation**: Motion (Framer Motion)
- **نوع پروژه**: Single Page Application (SPA)
- **رندرینگ**: Client-Side Rendering (CSR)

## بهینه‌سازی‌های اعمال شده

- ✅ تصاویر WebP برای سرعت بیشتر
- ✅ Preload برای تصاویر مهم
- ✅ Code splitting توسط Vite
- ✅ Tree shaking
- ✅ Asset optimization
- ✅ گزینه RTL برای فارسی (در آینده)

## لینک‌های مفید

- [مستندات Vercel](https://vercel.com/docs)
- [مستندات Vite](https://vitejs.dev/)
- [راهنمای React](https://react.dev/)

## پشتیبانی

در صورت بروز مشکل:
1. لاگ‌های Vercel را بررسی کنید
2. دستور `npm run build` را محلی تست کنید
3. مطمئن شوید تمام وابستگی‌ها در `package.json` موجود است

---

**نام پروژه روی Vercel**: wavelo
**URL پیشنهادی**: https://wavelo.vercel.app
