<div align="center" style="margin-bottom: 28px;">
  <img src="Bakery/Assets.xcassets/logo.imageset/logo.png" width="60" height="50" style="border-radius: 15px; vertical-align: middle; margin-right: 16px;">
  <h1 style="margin: 0; display: inline-block; vertical-align: middle;">iOS приложение для кондитерской Fairy cakes </h1>
</div>

**Мобильное приложение для просмотра катологов выпечки и десертов**

## Основные возможности

- ✅ Идентификация+Аутентификация+Авторизация с валидацией в реальном времени
- ✅ Просмотр ассортимента продукции с загрузкой данных из сети
- ✅ Детальная карточка товара
- ✅ Адаптивный интерфейс (поддержка маленьких экранов + динамический тип)
- ✅ Современная дизайн-система (токены, компоненты, тёмная тема)
- ✅ Чистая архитектура и модульность

## Технологии и архитектура

- **Язык:** Swift
- **Архитектура:** YARCH
- **UI:** UIKit + Auto Layout + Custom Design System
- **Сеть:** URLSession + Codable
- **Асинхронность:** async/await или GCD
- **Дизайн-система:** собственные UI-компоненты (Custom Button, Label, TextField и др.)
- **Дополнительно:** SwiftLint, Pull-to-Refresh, обработка ошибок, loading-состояния

## Демонстрация

![](Screens/demo.gif)

## Инструкция по использованию

https://jsonbin.io/app/dashboard

```bash
echo 'X-MASTER-KEY' > Bakery/userSecrets.txt

python3 DataTools/load_data.py  


pip3 install requests


open Baraban.xcodeproj
```