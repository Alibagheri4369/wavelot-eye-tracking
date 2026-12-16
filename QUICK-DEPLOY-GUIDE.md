# 🚀 راهنمای سریع دیپلوی (بدون مشکل)

## ⚠️ توجه: دیپلوی از طریق CLI با خطا مواجه شد

به دلیل حجم بالای فایل‌ها (17.8MB) و خطای شبکه، دیپلوی مستقیم با CLI کامل نشد.

---

## ✅ راه‌حل پیشنهادی: استفاده از GitHub + Vercel

این روش **100% موفق** و بدون مشکل است:

### مرحله 1: ساخت ریپازیتوری GitHub

1. به https://github.com/new بروید
2. نام ریپازیتوری: `wavelo`
3. Public یا Private (هر کدام)
4. **بدون** README, .gitignore یا LICENSE (چون از قبل داریم)
5. روی **"Create repository"** کلیک کنید

### مرحله 2: Push به GitHub

```powershell
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"

# اضافه کردن remote
git remote add origin https://github.com/YOUR-USERNAME/wavelo.git

# Push
git branch -M main
git push -u origin main
```

**نکته**: `YOUR-USERNAME` را با username GitHub خود جایگزین کنید.

### مرحله 3: Import در Vercel

1. به https://vercel.com/new وارد شوید
2. **"Import Git Repository"** را انتخاب کنید
3. اگر GitHub connected نیست، Connect کنید
4. ریپازیتوری `wavelo` را پیدا و Select کنید
5. تنظیمات خودکار پر می‌شود:
   - ✅ Framework: Vite
   - ✅ Build Command: `npm run build`
   - ✅ Output Directory: `dist`
6. روی **"Deploy"** کلیک کنید
7. منتظر 2-3 دقیقه بمانید

### مرحله 4: دریافت لینک

بعد از Deploy موفق، لینک سایت نمایش داده می‌شود:
```
https://wavelo.vercel.app
```
یا
```
https://wavelo-YOUR-USERNAME.vercel.app
```

---

## 🎉 تمام!

**مزایای این روش:**
- ✅ بدون خطای network
- ✅ Upload پایدار از طریق Git
- ✅ Auto-deploy با هر git push
- ✅ Preview deployments
- ✅ رابط گرافیکی آسان

---

## 🔄 به‌روزرسانی سایت (بعداً)

هر تغییری که بدهید:

```powershell
git add -A
git commit -m "توضیحات تغییرات"
git push origin main
```

Vercel خودکار دیپلوی می‌کند!

---

## 📊 چک کردن وضعیت

بعد از push به GitHub:
1. به Dashboard Vercel بروید: https://vercel.com/dashboard
2. پروژه `wavelo` را باز کنید
3. تب **"Deployments"** را ببینید
4. آخرین deployment را انتخاب کنید
5. لاگ‌های Build را مشاهده کنید

---

## ✨ نتیجه

**پروژه شما کاملاً آماده است!**

فقط 3 دستور Git + 1 کلیک در Vercel = سایت شما زنده!

موفق باشید! 🎊
