# 🌊 WaveloT.tech — Eye-Tracking Optics

<div align="center">
  <img src="public/assets/aistudio/wavelo-logo-white.webp" alt="WaveloT.tech Logo" width="200" />
  
  <p><strong>Precision eye-tracking hardware and optical calibration</strong></p>
  
  [![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/YOUR-USERNAME/wavelo)
  [![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
  [![React](https://img.shields.io/badge/React-19.0-61dafb.svg)](https://react.dev/)
  [![Vite](https://img.shields.io/badge/Vite-8.3-646cff.svg)](https://vitejs.dev/)
  [![Three.js](https://img.shields.io/badge/Three.js-0.187-black.svg)](https://threejs.org/)
</div>

---

## 🚀 نمای زنده (Live Demo)

**🌐 [wavelo.vercel.app](https://wavelo.vercel.app)**

---

## ✨ ویژگی‌ها

- 🎯 **رابط کاربری سه‌بعدی تعاملی** با Three.js
- 🎨 **طراحی مدرن** با Tailwind CSS v4
- 🌍 **دوزبانه** - انگلیسی و هلندی
- ⚡ **سرعت بالا** - بهینه‌سازی شده با Vite
- 📱 **Responsive** - سازگار با موبایل، تبلت و دسکتاپ
- 🎭 **انیمیشن‌های روان** با Motion (Framer Motion)
- 🔄 **SPA Router** - تجربه کاربری بدون Reload
- 🖼️ **تصاویر WebP** برای بارگذاری سریع‌تر

---

## 🛠️ تکنولوژی‌های استفاده شده

- **Frontend Framework**: React 19 + TypeScript 7
- **Build Tool**: Vite 8.3
- **Styling**: Tailwind CSS v4 با تم سفارشی
- **3D Graphics**: Three.js (GLB/GLTF models)
- **Animation**: Motion 12 (Framer Motion)
- **Icons**: Lucide React
- **Deployment**: Vercel

---

## 📦 نصب و راه‌اندازی محلی

### پیش‌نیازها
- Node.js 18+ یا Bun
- npm یا yarn یا pnpm

### مراحل نصب

```bash
# 1. کلون کردن ریپازیتوری
git clone https://github.com/YOUR-USERNAME/wavelo.git
cd wavelo

# 2. نصب وابستگی‌ها
npm install

# 3. اجرای سرور توسعه
npm run dev

# 4. باز کردن در مرورگر
# http://localhost:3000
```

### اسکریپت‌های موجود

```bash
# اجرای سرور توسعه
npm run dev

# ساخت نسخه Production
npm run build

# پیش‌نمایش بیلد
npm run preview

# بررسی تایپ‌ها
npm run lint
```

---

## 🌐 دیپلوی روی Vercel

### روش ۱: دیپلوی با یک کلیک

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/YOUR-USERNAME/wavelo)

### روش ۲: از طریق CLI

```bash
# نصب Vercel CLI
npm i -g vercel

# دیپلوی
vercel

# یا دیپلوی Production
vercel --prod
```

### روش ۳: استفاده از اسکریپت خودکار

```powershell
# Windows PowerShell
.\deploy.ps1
```

```bash
# Linux/Mac
chmod +x deploy.sh
./deploy.sh
```

📖 **راهنمای کامل دیپلوی**: [DEPLOY-FA.md](DEPLOY-FA.md) (فارسی) | [DEPLOYMENT.md](DEPLOYMENT.md) (English)

---

## 📂 ساختار پروژه

```
wavelo/
├── public/
│   ├── assets/          # تصاویر و ویدیوها
│   └── models/          # مدل‌های سه‌بعدی (.glb, .gltf)
├── src/
│   ├── assets/          # تصاویر استاتیک
│   ├── components/      # کامپوننت‌های React
│   ├── pages/           # صفحات (Home, Product, About)
│   ├── i18n/            # ترجمه‌های دوزبانه
│   ├── utils/           # توابع کمکی
│   ├── App.tsx          # کامپوننت اصلی
│   ├── main.tsx         # Entry point
│   └── index.css        # استایل‌های سراسری
├── vercel.json          # تنظیمات Vercel
├── vite.config.ts       # تنظیمات Vite
└── package.json         # وابستگی‌ها
```

---

## 🎨 صفحات

### 🏠 خانه (Home)
- هیرو با مدل سه‌بعدی تعاملی چشم
- معرفی محصول با انیمیشن
- مارکی کینماتیک
- CTA برای محصول و درباره ما

### 📦 محصول (Product)
- مشخصات فنی کامل
- صحنه سه‌بعدی تعاملی
- آکاردئون مهندسی
- گالری تصاویر

### ℹ️ درباره ما (About)
- داستان شرکت
- لوکیشن در Tilburg
- گالری تیم
- ارزش‌های برند

---

## 🌍 چندزبانه

پروژه از دو زبان پشتیبانی می‌کند:
- 🇬🇧 انگلیسی (پیش‌فرض)
- 🇳🇱 هلندی

تغییر زبان از هدر یا فوتر امکان‌پذیر است.

---

## 🎯 بهینه‌سازی‌ها

- ✅ **Code Splitting** - بارگذاری تنها کدهای مورد نیاز
- ✅ **Lazy Loading** - بارگذاری تصاویر به صورت تدریجی
- ✅ **Asset Preloading** - پیش‌بارگذاری دارایی‌های مهم
- ✅ **WebP Images** - فرمت تصویر بهینه
- ✅ **Tree Shaking** - حذف کدهای استفاده نشده
- ✅ **Minification** - فشرده‌سازی JS/CSS
- ✅ **CDN Delivery** - توزیع سریع از Vercel Edge Network

---

## 📄 مستندات بیشتر

- [راهنمای دیپلوی (فارسی)](DEPLOY-FA.md)
- [Deployment Guide (English)](DEPLOYMENT.md)
- [اطلاعات فنی پروژه](Info.md)

---

## 🤝 مشارکت

مشارکت‌ها خوش‌آمد است! لطفاً:

1. فورک کنید
2. برنچ بسازید (`git checkout -b feature/amazing-feature`)
3. تغییرات را commit کنید (`git commit -m 'Add amazing feature'`)
4. به برنچ خود push کنید (`git push origin feature/amazing-feature`)
5. Pull Request باز کنید

---

## 📝 لایسنس

این پروژه تحت لایسنس MIT منتشر شده است - فایل [LICENSE](LICENSE) را برای جزئیات ببینید.

---

## 📧 تماس

برای سوالات و پیشنهادات:

- 🌐 Website: [wavelo.vercel.app](https://wavelo.vercel.app)
- 📧 Email: info@wavelot.tech
- 💼 LinkedIn: [WaveloT Technologies](https://linkedin.com/company/wavelot)

---

<div align="center">
  <p>ساخته شده با ❤️ توسط تیم WaveloT</p>
  <p>Powered by <strong>React</strong>, <strong>Three.js</strong>, and <strong>Vercel</strong></p>
</div>
