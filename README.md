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

## الاستعلامات
- الطلبات المفتوحة مع اسم المعدة والفني
- أكثر المعدات أعطالاً
- عدد الطلبات لكل فني

## طريقة التشغيل
نفّذ schema.sql في أي أداة SQLite (مثل sqliteonline.com)
