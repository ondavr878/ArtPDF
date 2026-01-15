# Архитектура проекта

[← Назад к README](../README.md)

## Обзор

ArtPDF использует **Feature-based архитектуру** с элементами MVVM. Код организован по функциональным модулям, что обеспечивает:

- 🔄 Переиспользуемость компонентов
- 📦 Изолированность фич
- 🧪 Простоту тестирования
- 📈 Масштабируемость

---

## Структура папок

```
ArtPDF/
├── ArtPDFApp.swift          # Entry point приложения
├── ContentView.swift        # Root view
│
├── Core/                    # 🔧 Общие компоненты
│   ├── Extensions/          # Расширения Swift типов
│   │   └── Color+Theme.swift
│   └── Components/          # Переиспользуемые UI компоненты
│       └── SearchBar.swift
│
├── Features/                # 📦 Feature-модули
│   ├── Home/
│   │   ├── Models/          # Модели данных
│   │   │   ├── QuickAction.swift
│   │   │   └── RecentDocument.swift
│   │   └── Views/           # SwiftUI Views
│   │       ├── HomeView.swift
│   │       ├── QuickActionsGrid.swift
│   │       ├── QuickActionCard.swift
│   │       ├── DocumentRow.swift
│   │       └── RecentDocumentsSection.swift
│   ├── Files/               # (будущий модуль)
│   ├── Tools/               # (будущий модуль)
│   └── Settings/            # (будущий модуль)
│
├── Navigation/              # 🧭 Навигация
│   └── MainTabView.swift
│
└── Resources/               # 📁 Ресурсы
    └── Assets.xcassets
```

---

## Слои архитектуры

### 1. Core Layer

Содержит переиспользуемый код, независимый от конкретных фич:

| Папка         | Назначение                               |
| ------------- | ---------------------------------------- |
| `Extensions/` | Расширения для Color, String, Date и др. |
| `Components/` | Универсальные UI компоненты              |
| `Services/`   | Сетевые сервисы, работа с файлами        |
| `Utilities/`  | Хелперы и утилиты                        |

### 2. Features Layer

Каждая фича — изолированный модуль:

```
Feature/
├── Models/          # Структуры данных
├── Views/           # SwiftUI представления
├── ViewModels/      # Логика (опционально)
└── Services/        # Сервисы фичи (опционально)
```

**Правила:**

- Фича НЕ импортирует другие фичи напрямую
- Общий код выносится в `Core/`
- Коммуникация между фичами через Navigation layer

### 3. Navigation Layer

Управляет навигацией и переключением между фичами:

- `MainTabView.swift` — TabBar навигация
- `Router.swift` — Координатор навигации (будущее)

---

## Принципы разработки

### Single Responsibility

Каждый файл отвечает за одну сущность:

- ✅ `QuickActionCard.swift` — один компонент
- ❌ `Components.swift` — много компонентов в одном файле

### Dependency Injection

Зависимости передаются через инициализатор:

```swift
struct HomeView: View {
    let quickActions: [QuickAction]
    let documents: [RecentDocument]

    // НЕ создаём данные внутри View
}
```

### Preview-Driven Development

Каждый компонент имеет Preview:

```swift
#Preview {
    QuickActionCard(action: .mockActions[0])
}
```

---

## Поток данных

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   Model     │────▶│  ViewModel  │────▶│    View     │
│  (Data)     │     │  (Logic)    │     │   (UI)      │
└─────────────┘     └─────────────┘     └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │  Services   │
                    │  (API/DB)   │
                    └─────────────┘
```

---

## Добавление новой фичи

1. Создайте папку в `Features/`:

```
Features/
└── NewFeature/
    ├── Models/
    ├── Views/
    └── ViewModels/
```

2. Реализуйте главный View фичи
3. Добавьте в `MainTabView` или Router
4. Документируйте в этом файле

---

## См. также

- [Компоненты](COMPONENTS.md) — создание UI компонентов
- [Стилизация](STYLING.md) — работа с цветами и темами
- [Contributing](CONTRIBUTING.md) — правила разработки
