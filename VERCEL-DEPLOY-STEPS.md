# 🚀 مراحل دقیق دیپلوی پروژه WaveloT.tech روی Vercel

## ✅ کارهایی که انجام شده است

### 1. آماده‌سازی پروژه
- ✅ Repository Git ایجاد شد
- ✅ فایل `vercel.json` با تنظیمات بهینه ساخته شد
- ✅ فایل `.vercelignore` برای فایل‌های غیرضروری ایجاد شد
- ✅ Initial commit انجام شد
- ✅ مستندات کامل فارسی و انگلیسی نوشته شد

### 2. فایل‌های ایجاد شده
- ✅ `vercel.json` - تنظیمات دیپلوی
- ✅ `.vercelignore` - فایل‌های نادیده گرفته شده
- ✅ `DEPLOYMENT.md` - راهنمای کامل انگلیسی
- ✅ `DEPLOY-FA.md` - راهنمای کامل فارسی  
- ✅ `deploy.ps1` - اسکریپت دیپلوی خودکار
- ✅ `VERCEL-DEPLOY-STEPS.md` - این فایل
- ✅ `README.md` - مستندات پروژه به‌روز شده

---

## 📋 مراحل دیپلوی (3 روش)

### 🎯 روش 1: دیپلوی از طریق وب‌سایت Vercel (توصیه می‌شود)

#### گام 1: آپلود به GitHub
```powershell
# در پوشه پروژه
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"

# اگر ریپازیتوری GitHub ندارید، بسازید
# به https://github.com/new بروید و یک repo با نام "wavelo" بسازید

# سپس:
git remote add origin https://github.com/YOUR-USERNAME/wavelo.git
git branch -M main
git push -u origin main
```

#### گام 2: Import در Vercel
1. به https://vercel.com وارد شوید
2. روی **"Add New..."** > **"Project"** کلیک کنید
3. GitHub را Connect کنید
4. ریپازیتوری **wavelo** را انتخاب کنید
5. کلیک روی **"Import"**

#### گام 3: تنظیمات (خودکار پر می‌شود)
Vercel خودکار تشخیص می‌دهد:
- ✅ Framework: **Vite**
- ✅ Build Command: `npm run build`
- ✅ Output Directory: `dist`
- ✅ Install Command: `npm install`

فقط یک تنظیم:
- **Project Name**: `wavelo` (تغییر دهید اگر می‌خواهید)

#### گام 4: Deploy!
روی دکمه **"Deploy"** کلیک کنید و منتظر بمانید (2-3 دقیقه)

#### گام 5: مشاهده سایت
بعد از Deploy، لینک سایت به شما نمایش داده می‌شود:
- 🌐 `https://wavelo.vercel.app`
- یا `https://wavelo-YOUR-USERNAME.vercel.app`

---

### 🎯 روش 2: دیپلوی با Vercel CLI

```powershell
# 1. لاگین (اگر قبلاً انجام ندادید)
vercel login

# 2. رفتن به پوشه پروژه
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"

# 3. دیپلوی
vercel

# در اولین دیپلوی، چند سوال پرسیده می‌شود:
# ? Set up and deploy "..."? [Y/n] → Y
# ? Which scope? → انتخاب تیم یا account شخصی
# ? Link to existing project? [y/N] → N
# ? What's your project's name? → wavelo
# ? In which directory is your code located? → ./

# منتظر بمانید تا دیپلوی تمام شود...

# 4. دیپلوی Production
vercel --prod
```

---

### 🎯 روش 3: استفاده از اسکریپت خودکار

```powershell
# در پوشه پروژه
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"

# اجرای اسکریپت
.\deploy.ps1
```

این اسکریپت همه مراحل را خودکار انجام می‌دهد.

---

## 🔧 تنظیمات پیشرفته (اختیاری)

### تنظیم دامنه سفارشی

1. در Dashboard Vercel، به **Settings** > **Domains** بروید
2. دامنه خود را اضافه کنید (مثلاً `www.wavelot.tech`)
3. رکوردهای DNS را مطابق دستورالعمل Vercel تنظیم کنید

### تنظیم Environment Variables (در صورت نیاز)

1. در Dashboard Vercel، به **Settings** > **Environment Variables** بروید
2. متغیرهای مورد نیاز را اضافه کنید

**نکته**: این پروژه فعلاً نیازی به Environment Variables ندارد.

### فعال‌سازی Analytics (رایگان)

1. در Dashboard Vercel، به **Analytics** بروید
2. روی **"Enable"** کلیک کنید

---

## 📊 بررسی وضعیت دیپلوی

### مشاهده لیست دیپلوی‌ها
```powershell
vercel ls
```

### مشاهده وضعیت آخرین دیپلوی
```powershell
vercel inspect
```

### مشاهده لاگ‌های دیپلوی
```powershell
vercel logs
```

### مشاهده لاگ‌های Build
```powershell
vercel logs --follow
```

---

## 🐛 عیب‌یابی مشکلات

### مشکل: Build fails با خطای "Command failed"

**راه حل 1**: تست محلی
```powershell
npm install
npm run build
```
اگر محلی کار کرد، مشکل از تنظیمات Vercel است.

**راه حل 2**: پاک کردن Cache
در Dashboard Vercel:
1. Settings > General
2. Clear Build Cache
3. Redeploy

### مشکل: 404 برای صفحات (مثلاً /product)

**راه حل**: مطمئن شوید `vercel.json` این تنظیمات را دارد:
```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

### مشکل: تصاویر نمایش داده نمی‌شوند

**راه حل**: 
1. مطمئن شوید فایل‌های `public/` در Git هستند
2. چک کنید فایل `.gitignore` فایل‌های مهم را ignore نکرده باشد

### مشکل: سایز بیلد زیاد است (بیش از 50MB)

این نرمال است چون:
- مدل‌های سه‌بعدی حجیم هستند
- تصاویر با کیفیت بالا

Vercel خودکار فشرده‌سازی و CDN ارائه می‌دهد.

**راه حل اختیاری**: بهینه‌سازی دستی
```powershell
# فشرده‌سازی تصاویر
npm install -D imagemin imagemin-webp

# یا استفاده از سرویس‌های آنلاین
# - TinyPNG.com
# - Squoosh.app
```

---

## 🎉 بعد از دیپلوی موفق

### چک‌لیست بررسی:

- [ ] سایت در مرورگر باز می‌شود؟
- [ ] صفحه Home نمایش داده می‌شود؟
- [ ] تصاویر لود می‌شوند؟
- [ ] مدل‌های سه‌بعدی کار می‌کنند؟
- [ ] لینک‌های ناوبری کار می‌کنند؟
- [ ] تغییر زبان (EN/NL) کار می‌کند؟
- [ ] سایت روی موبایل هم کار می‌کند؟

### آمار سایت:

بعد از دیپلوی، Vercel به شما می‌دهد:
- 📈 آمار بازدید
- ⚡ Performance metrics
- 🌍 نقشه جغرافیایی بازدیدکنندگان
- 📊 Core Web Vitals

---

## 🔄 به‌روزرسانی سایت

### روش 1: از طریق Git + GitHub

```powershell
# تغییرات را اعمال کنید
# سپس:

git add -A
git commit -m "توضیحات تغییرات"
git push origin main

# Vercel خودکار دیپلوی می‌کند!
```

### روش 2: دیپلوی دستی

```powershell
vercel --prod
```

---

## 📞 لینک‌های مفید

- 🌐 **Dashboard Vercel**: https://vercel.com/dashboard
- 📖 **مستندات Vercel**: https://vercel.com/docs
- 💬 **پشتیبانی**: https://vercel.com/support
- 🐛 **گزارش مشکلات**: https://github.com/vercel/vercel/issues

---

## 🎊 تبریک!

اگر همه مراحل را انجام دادید، سایت شما اکنون زنده است:

🌐 **https://wavelo.vercel.app**

ویژگی‌های فعال:
- ✅ HTTPS خودکار (SSL رایگان)
- ✅ CDN جهانی (Edge Network)
- ✅ Auto Deploy از GitHub
- ✅ Preview Deployments
- ✅ Analytics رایگان
- ✅ 100GB Bandwidth رایگان/ماه

---

<div align="center">
  <h3>🚀 موفق باشید!</h3>
  <p>ساخته شده با ❤️ برای WaveloT.tech</p>
</div>
