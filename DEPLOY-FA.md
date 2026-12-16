# 🚀 راهنمای سریع دیپلوی روی Vercel

## گزینه ۱: دیپلوی از طریق وب سایت Vercel (ساده‌ترین روش)

### مرحله ۱: آماده‌سازی
1. به https://vercel.com بروید و وارد شوید
2. روی دکمه **"Add New..."** کلیک کنید
3. **"Project"** را انتخاب کنید

### مرحله ۲: آپلود پروژه
دو راه دارید:

#### راه الف: از طریق GitHub (توصیه می‌شود)
```bash
# ریپازیتوری GitHub بسازید
git remote add origin https://github.com/YOUR-USERNAME/wavelo.git
git branch -M main
git push -u origin main
```
سپس در Vercel ریپازیتوری را وصل کنید.

#### راه ب: آپلود مستقیم
فایل‌های پروژه را زیپ کنید و در Vercel آپلود کنید.

### مرحله ۳: تنظیمات پروژه در Vercel
وقتی Vercel پروژه را باز کرد:
- **Project Name**: `wavelo`
- **Framework**: Vite (خودکار تشخیص داده می‌شود)
- **Root Directory**: `./` (پیش‌فرض)
- **Build Command**: `npm run build` (خودکار پر می‌شود)
- **Output Directory**: `dist` (خودکار پر می‌شود)

### مرحله ۴: دیپلوی
روی **"Deploy"** کلیک کنید و منتظر بمانید!

---

## گزینه ۲: دیپلوی از طریق خط فرمان (CLI)

### نصب Vercel CLI
```powershell
npm install -g vercel
```

### لاگین
```powershell
vercel login
```

### دیپلوی
```powershell
# رفتن به پوشه پروژه
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"

# دیپلوی (اولین بار)
vercel

# یا استفاده از اسکریپت آماده
.\deploy.ps1
```

### دیپلوی Production
```powershell
vercel --prod
```

---

## گزینه ۳: استفاده از اسکریپت خودکار

یک اسکریپت PowerShell آماده کردیم که همه کار را خودکار انجام می‌دهد:

```powershell
# اجرای اسکریپت دیپلوی
.\deploy.ps1
```

این اسکریپت:
- ✅ Vercel CLI را چک می‌کند
- ✅ تغییرات Git را commit می‌کند
- ✅ پروژه را روی Vercel دیپلوی می‌کند
- ✅ لینک سایت را نمایش می‌دهد

---

## بررسی وضعیت دیپلوی

### مشاهده لیست دیپلوی‌ها
```powershell
vercel ls
```

### مشاهده لاگ‌ها
```powershell
vercel logs
```

### مشاهده جزئیات پروژه
```powershell
vercel inspect
```

---

## لینک‌های مفید

بعد از دیپلوی، سایت شما در این آدرس‌ها در دسترس است:

- **Production URL**: `https://wavelo.vercel.app`
- **Preview URLs**: هر push به GitHub یک preview URL می‌سازد
- **Dashboard**: `https://vercel.com/dashboard`

---

## عیب‌یابی مشکلات رایج

### مشکل: دیپلوی fail می‌شود
```powershell
# بیلد را محلی تست کنید
npm install
npm run build

# اگر موفق بود، دوباره دیپلوی کنید
vercel --prod
```

### مشکل: تصاویر نمایش داده نمی‌شوند
- مطمئن شوید فایل‌های `public/` و `src/assets/` در Git commit شده‌اند
- در تنظیمات Vercel، `Output Directory` را روی `dist` بگذارید

### مشکل: Routing کار نمی‌کند (صفحه 404)
فایل `vercel.json` باید این تنظیمات را داشته باشد:
```json
{
  "rewrites": [
    { "source": "/(.*)", "destination": "/index.html" }
  ]
}
```

### مشکل: سایز بیلد زیاد است
این عادی است. پروژه شامل:
- مدل‌های سه‌بعدی (Three.js)
- تصاویر با کیفیت بالا
- انیمیشن‌های پیشرفته

Vercel به صورت خودکار فایل‌ها را فشرده می‌کند و CDN استفاده می‌کند.

---

## نکات مهم

1. ✅ **این پروژه کاملاً Static است** - نیازی به سرور Node.js ندارد
2. ✅ **بدون دیتابیس** - همه محتوا در کد است
3. ✅ **رایگان** - Vercel برای پروژه‌های شخصی رایگان است
4. ✅ **HTTPS خودکار** - Vercel SSL رایگان فراهم می‌کند
5. ✅ **CDN جهانی** - سایت شما در سراسر دنیا سریع لود می‌شود

---

## پشتیبانی

اگر به کمک نیاز دارید:
- 📖 مستندات Vercel: https://vercel.com/docs
- 💬 کامیونیتی Vercel: https://github.com/vercel/vercel/discussions
- 📧 پشتیبانی: support@vercel.com

---

**موفق باشید! 🎉**
