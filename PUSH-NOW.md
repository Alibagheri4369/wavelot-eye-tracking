# 🚀 آخرین مرحله: Push به GitHub

## ✅ کارهای انجام شده

- ✅ ریپازیتوری GitHub ساخته شد: https://github.com/Alibagheri4369/wavelo.git
- ✅ Remote به Git اضافه شد
- ✅ همه چیز آماده است

---

## 📝 Push دستی (به دلیل authentication)

Git push به authentication نیاز دارد. لطفاً یکی از روش‌های زیر را انتخاب کنید:

### روش 1️⃣: استفاده از Git Credential Manager (ساده‌ترین)

در PowerShell:

```powershell
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"
git push -u origin main
```

یک پنجره باز می‌شود و می‌توانید با حساب GitHub خود لاگین کنید.

---

### روش 2️⃣: استفاده از Personal Access Token

اگر روش 1 کار نکرد:

#### مرحله 1: ساخت Token
1. به https://github.com/settings/tokens بروید
2. **"Generate new token (classic)"** را کلیک کنید
3. Note: `Vercel Deploy`
4. Expiration: `90 days` (یا هر مدتی)
5. Select scopes: فقط **`repo`** را تیک بزنید
6. **"Generate token"** را کلیک کنید
7. Token را **Copy** کنید (فقط یکبار نمایش داده می‌شود!)

#### مرحله 2: Push با Token
```powershell
cd "C:\Users\Alibexar\Downloads\helder-—-product-launch"
git push -u origin main
```

وقتی username و password خواست:
- **Username**: `Alibagheri4369`
- **Password**: Token شما را paste کنید (نه password GitHub!)

---

### روش 3️⃣: استفاده از GitHub Desktop (بدون Terminal)

1. دانلود GitHub Desktop: https://desktop.github.com
2. نصب و login کنید
3. **File** > **Add local repository**
4. مسیر را انتخاب کنید: `C:\Users\Alibexar\Downloads\helder-—-product-launch`
5. روی **"Publish branch"** کلیک کنید

---

## ✅ بعد از Push موفق

وقتی push موفق شد، می‌توانید ریپازیتوری را ببینید:
```
https://github.com/Alibagheri4369/wavelo
```

---

## 🎯 مرحله نهایی: Deploy در Vercel

بعد از push موفق:

1. به https://vercel.com/new بروید
2. روی **"Import Git Repository"** کلیک کنید
3. اگر GitHub connected نیست، آن را وصل کنید
4. ریپازیتوری **"Alibagheri4369/wavelo"** را پیدا کنید
5. روی **"Import"** کلیک کنید
6. تنظیمات خودکار پر می‌شود:
   - Project Name: `wavelo`
   - Framework: `Vite`
   - Build Command: `npm run build`
   - Output Directory: `dist`
7. روی **"Deploy"** کلیک کنید
8. منتظر 3-4 دقیقه بمانید

---

## 🌐 نتیجه

بعد از Deploy:
```
https://wavelo.vercel.app
```

یا:
```
https://wavelo-alibagheri4369.vercel.app
```

---

## 💡 نکات مهم

- ✅ Remote تنظیم شده است
- ✅ همه فایل‌ها commit شده‌اند
- ⏸️ فقط push باقی مانده (به دلیل authentication)
- ⏸️ بعد از push → import در Vercel

---

## 🎉 تقریباً تمام شد!

**فقط 2 مرحله:**
1. ⏸️ Push به GitHub (با یکی از 3 روش بالا)
2. ⏸️ Import در Vercel

**زمان باقی‌مانده**: 5 دقیقه تا سایت زنده! 🚀
