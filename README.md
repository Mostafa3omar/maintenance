# نظام بلاغات الأعطال والصيانة

تطبيق ويب (PWA) بيتثبت على الموبايل. الواجهة على GitHub Pages، والبيانات والدخول على Supabase (مجاني للحجم الصغير).

## خطوات التشغيل

1. **Supabase:** اعمل حساب على supabase.com وأنشئ مشروع جديد (New project).
2. **قاعدة البيانات:** من القايمة الجانبية افتح SQL Editor، والصق محتوى ملف `schema.sql`، واضغط Run.
3. **المستخدمين:** من Authentication ثم Sign In / Providers ثم Email، اقفل خيار السماح بالتسجيل الذاتي (Allow new users to sign up). بعدها من Authentication ثم Users اضغط Add user وأنشئ حساب لكل فني (إيميل وكلمة مرور، وفعّل Auto Confirm User).
4. **المفاتيح:** من Project Settings ثم API انسخ `Project URL` و `anon public key`، وحطهم في أول سكريبت جوه `index.html` مكان `PUT_PROJECT_URL_HERE` و `PUT_ANON_PUBLIC_KEY_HERE`.
   مفتاح anon مصمم يبقى ظاهر في الكود. الحماية الحقيقية من سياسات الأمان (RLS) في `schema.sql`، ومحدش يقدر يقرا أو يكتب من غير تسجيل دخول.
5. **GitHub:** أنشئ Repository جديد وارفع كل الملفات في الجذر. بعدين Settings ثم Pages ثم اختار branch `main` والمجلد `/ (root)` واحفظ. هيطلعلك رابط الموقع بعد دقيقة.
6. **على الموبايل:** افتح الرابط. آيفون (Safari): مشاركة ثم Add to Home Screen. أندرويد (Chrome): القايمة ثم Install app.

## ملاحظات
- لازم الرابط يبقى HTTPS، وGitHub Pages بيوفر ده.
- لو عدّلت الملفات بعد كده، غيّر رقم `C='maint-v1'` في `sw.js` عشان الموبايلات تاخد النسخة الجديدة.
- لو الاستخدام هيبقى سجل رسمي في التدقيق (GMP)، محتاج إضافات زي سجل تعديلات وصلاحيات أدوار، وتحقق رسمي بالتنسيق مع الجودة.
