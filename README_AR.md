# 🥖 نظام إدارة المخابز (Bakery ERP)

نظام متكامل لإدارة العمليات في المخابز، مصمم لتبسيط الإنتاج، المبيعات، والمخزون باستخدام تقنيات حديثة وواجهة مستخدم سهلة الاستخدام.

> **مشروع تطويري/تجريبي (demo):** راجع إعدادات المصادقة والنشر وسير العمل قبل استخدامه مع بيانات تشغيلية أو مالية حقيقية.

## 🌟 المميزات الرئيسية

- **نقطة البيع (POS):** واجهة سريعة وسهلة لمعالجة المبيعات المباشرة.
- **التنبؤ الذكي بالمخزون:** استخدام البيانات التاريخية للتنبؤ باحتياجات المواد الخام وتجنب النقص.
- **إدارة الإنتاج:** تتبع أوامر الإنتاج ومكونات المنتجات (BOM).
- **تقارير الربحية:** تحليل دقيق لتكاليف الإنتاج مقابل المبيعات لحساب هوامش الربح.
- **إدارة الموردين والعملاء:** سجل متكامل للتعاملات المالية والائتمانية.
- **الطلبات عبر الإنترنت:** منصة متكاملة لاستقبال وإدارة طلبات العملاء عن بُعد.

## 🏗️ البنية الهندسية (Architecture)

يعتمد المشروع على بنية **Flask** منظمة تتبع نمط (Service-Repository Pattern) لضمان سهولة الصيانة والتوسع:

![Architecture Diagram](https://raw.githubusercontent.com/amkkoussay/bakery-erp-pro/main/architecture.png)

### المكونات:
- **Blueprints (Controllers):** لمعالجة طلبات الويب وتوجيهها.
- **Services:** تحتوي على منطق العمل (Business Logic).
- **Repositories:** للتعامل المباشر مع قاعدة البيانات (Raw SQL).
- **Database:** SQLite لضمان الخفة والسرعة.

## 📸 لقطات من النظام

| لوحة التحكم | التنبؤ بالمخزون | تقارير الربحية |
| :---: | :---: | :---: |
| ![Dashboard](https://raw.githubusercontent.com/amkkoussay/bakery-erp-pro/main/dashboard.webp) | ![Predictions](https://raw.githubusercontent.com/amkkoussay/bakery-erp-pro/main/predictions.webp) | ![Profitability](https://raw.githubusercontent.com/amkkoussay/bakery-erp-pro/main/profitability.webp) |

## 🛠️ التقنيات المستخدمة

- **Backend:** Python (Flask)
- **Database:** SQLite
- **Frontend:** HTML5, CSS3 (Tailwind-like custom styles), JavaScript
- **Dependencies:** Werkzeug, Jinja2

## 🚀 التشغيل السريع

1. قم بتثبيت المتطلبات:
   ```bash
   pip install -r requirements.txt
   ```

2. عيّن مفتاحًا سريًا قويًا قبل التشغيل (إلزامي — التطبيق يرفض الإقلاع بدونه)، واحتفظ به خارج Git:
   ```bash
   export SECRET_KEY="$(python -c 'import secrets; print(secrets.token_hex(32))')"
   ```

3. قم بتهيئة قاعدة البيانات (اختياري، يتم تلقائياً عند التشغيل):
   ```bash
   python run.py
   ```

4. لإضافة بيانات تجريبية:
   ```bash
   python sample_data.py
   ```

5. أنشئ أول حساب من صفحة التسجيل (signup) — **لا توجد كلمة مرور افتراضية للمسؤول**.
   ملاحظة: قواعد البيانات التي أُنشئت من نسخ أقدم من `schema.sql` قد تحتوي على حساب مسؤول افتراضي معروف؛ احذف ذلك الحساب أو غيّر كلمة مروره فورًا قبل أي استخدام.

## 📈 خارطة الطريق المستقبلية

- [ ] دعم تعدد الفروع والمخازن.
- [ ] تكامل مع بوابات الدفع الإلكتروني.
- [ ] تطبيق جوال مخصص للمناديب.
- [ ] نظام تنبيهات عبر WhatsApp/Email.

---
تم التطوير بكل ❤️ لدعم قطاع المخابز والحلويات.
