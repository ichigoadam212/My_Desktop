# My_Desktop

بيئة Kali Linux بواجهة XFCE رسومية تعمل داخل **GitHub Codespaces**، ويمكن فتح سطح المكتب من متصفح التابلت أو الكمبيوتر عبر noVNC.

## التشغيل

1. افتح الريبو في GitHub واضغط **Code → Codespaces → Create codespace on main**.
2. انتظر بناء الـcontainer أول مرة؛ تثبيت XFCE ومتصفح Firefox قد يستغرق بعض الوقت.
3. افتح تبويب **Ports** في Codespaces.
4. افتح المنفذ **6080** (Kali XFCE desktop). المنفذ مضبوط ليكون **Private** افتراضيًا.
5. إذا ظهرت صفحة noVNC، افتح المسار التالي في نفس عنوان المنفذ:
   `/vnc.html?autoconnect=true&resize=remote`

## إعادة البناء بعد تعديل الإعدادات

من قائمة Codespaces اختر **Rebuild Container** لإعادة بناء صورة Kali من `Dockerfile`.

## الملفات

- `.devcontainer/devcontainer.json`: إعداد Codespaces وتحويل المنفذ.
- `Dockerfile`: صورة Kali وتثبيت XFCE وVNC وnoVNC.
- `scripts/desktop-entrypoint.sh`: تشغيل جلسة VNC وواجهة noVNC.
- `scripts/desktop-session.sh`: بدء جلسة XFCE.

## ملاحظات

- هذا المشروع يشغّل سطح مكتب داخل container؛ لا يمنح صلاحيات root على جهازك ولا يغيّر نظام Android.
- اتصال VNC مربوط على localhost داخل الـcontainer فقط. واجهة noVNC تستخدم منفذ Codespaces الخاص؛ لا تغيّر إعداد الرؤية إلى Public.
- ملفات النظام داخل الـcontainer قد لا تبقى بعد حذف الـCodespace أو إعادة إنشائه. استخدم Git لحفظ ملفات المشروع، واحفظ ملفاتك المهمة في مجلد المشروع أو مكان تخزين دائم مناسب.
- هذه إعدادات بداية قابلة للاختبار؛ لم يتم التحقق من بناء الـcontainer أو فتح الواجهة فعليًا في Codespaces بعد.
