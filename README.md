# HOOP.MN

Монголын сагсан бөмбөгийг нэг дор үзүүлэх демо Flutter апп.

## Ажиллуулах

```bash
flutter pub get
flutter run
```

## Бодит байдлын тэмдэглэл

- Нэвтрэлт: demo/on-device only. Мэдээлэл хадгалах, илгээхгүй.
- Тоглолт, статистик, хүснэгт: жишээ өгөгдөл; бодит API холбогдоогүй.
- AI чат: mock demo горим; бодит AI service/API холбогдоогүй.
- Бөмбөг эзэмших UI: бодит play-by-play өгөгдөлгүй учраас «Жишээ · live биш» байна.
- Network зураг fallback бол HOOP.MN placeholder дүрс харуулна.

API, AI, auth холбохдоо secret-ийг Flutter кодонд бүү оруул. Backend proxy болон environment configuration ашиглана.
