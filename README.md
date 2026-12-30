# SimpleDatabase-Project
مشروع قاعدة بيانات - schema.sql
# Equipment Maintenance Tracking System

## الهدف
قاعدة بيانات لتتبع طلبات صيانة المعدات في منشأة صناعية: أي معدة فيها أعطال، ومن الفني المسؤول، وما حالة كل طلب (Open / In Progress / Closed).

## الأدوات
- SQL (SQLite)
- draw.io لرسم ERD

## هيكل القاعدة
3 جداول: equipment, technicians, requests (انظر ERD.png)
<img width="732" height="798" alt="maintenance_system_erd" src="https://github.com/user-attachments/assets/37315996-3e91-4ac8-a3d6-31a75ac3ae6a" />


## الاستعلامات
- الطلبات المفتوحة مع اسم المعدة والفني
- <img width="1080" height="316" alt="Screenshot_20261230_231312_FREE ADBLOCKER BROWSER" src="https://github.com/user-attachments/assets/8228487a-945c-43f5-a44c-18de3fac32f6" />

- أكثر المعدات أعطالاً
- <img width="1080" height="366" alt="Screenshot_20261230_231335_FREE ADBLOCKER BROWSER" src="https://github.com/user-attachments/assets/61b88c8f-b39c-4bb4-b6b4-4143e45b16c7" />

- عدد الطلبات لكل فني
- <img width="1080" height="327" alt="Screenshot_20261230_231357_FREE ADBLOCKER BROWSER" src="https://github.com/user-attachments/assets/2bc8b52f-479b-4302-8bf6-692b708b85d0" />


## طريقة التشغيل
نفّذ schema.sql في أي أداة SQLite (مثل sqliteonline.com)
