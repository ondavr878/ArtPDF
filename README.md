# ArtPDF

<p align="center">
  <img src="docs/assets/logo-placeholder.png" alt="ArtPDF Logo" width="120" height="120">
</p>

<p align="center">
  <strong>Мощное iOS приложение для работы с PDF документами</strong>
</p>

<p align="center">
  <a href="#возможности">Возможности</a> •
  <a href="#установка">Установка</a> •
  <a href="#документация">Документация</a> •
  <a href="#лицензия">Лицензия</a>
</p>

---

## Возможности

- 📷 **Сканирование документов** — Захват и сохранение в PDF
- 🔄 **Конвертация** — PDF в Word/Excel и обратно
- ✏️ **Редактирование PDF** — Аннотации и подписи
- 📑 **Объединение страниц** — Организация и merge документов
- 📁 **Управление файлами** — Просмотр и организация документов

## Требования

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Установка

1. Клонируйте репозиторий:

```bash
git clone https://github.com/ondavr878/ArtPDF.git
cd ArtPDF
```

2. Откройте проект в Xcode:

```bash
open ArtPDF.xcodeproj
```

3. Выберите целевое устройство и запустите (⌘R)

## Документация

| Документ                                | Описание                           |
| --------------------------------------- | ---------------------------------- |
| [📐 Архитектура](docs/ARCHITECTURE.md)  | Структура проекта, слои, принципы  |
| [🧩 Компоненты](docs/COMPONENTS.md)     | Гайд по созданию новых компонентов |
| [🎨 Стилизация](docs/STYLING.md)        | Цвета, типографика, темы           |
| [🤝 Contributing](docs/CONTRIBUTING.md) | Правила разработки и code style    |

## Структура проекта

```
ArtPDF/
├── Core/                    # Переиспользуемые компоненты
│   ├── Extensions/          # Расширения Swift типов
│   └── Components/          # UI компоненты
├── Features/                # Feature-модули
│   └── Home/
│       ├── Models/          # Модели данных
│       └── Views/           # SwiftUI Views
├── Navigation/              # Навигация приложения
└── Resources/               # Assets, локализация
```

> Подробнее в [Архитектура](docs/ARCHITECTURE.md)

## Tech Stack

- **UI Framework**: SwiftUI
- **Data Persistence**: SwiftData
- **Architecture**: Feature-based + MVVM
- **Minimum iOS**: 17.0

## Лицензия

Этот проект распространяется под лицензией MIT. См. файл [LICENSE](LICENSE) для подробностей.

---

<p align="center">Made with ❤️ by ArtPDF Team</p>
