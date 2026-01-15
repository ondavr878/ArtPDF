# Contributing

[← Назад к README](../README.md)

Руководство по разработке и внесению изменений в ArtPDF.

---

## Быстрый старт

```bash
# 1. Клонируйте репозиторий
git clone https://github.com/ondavr878/ArtPDF.git
cd ArtPDF

# 2. Откройте в Xcode
open ArtPDF.xcodeproj

# 3. Создайте feature branch
git checkout -b feat/my-feature

# 4. Внесите изменения и запустите
# ⌘R для запуска
```

---

## Git Workflow

### Branches

| Ветка     | Назначение          |
| --------- | ------------------- |
| `main`    | Стабильный релиз    |
| `develop` | Активная разработка |
| `feat/*`  | Новые фичи          |
| `fix/*`   | Исправления багов   |
| `docs/*`  | Документация        |

### Commits

Используем [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types:**

- `feat` — новая функциональность
- `fix` — исправление бага
- `docs` — документация
- `style` — форматирование, без изменения логики
- `refactor` — рефакторинг кода
- `test` — добавление тестов
- `chore` — обновление зависимостей, настройки

**Примеры:**

```bash
git commit -m "feat(home): add recent documents section"
git commit -m "fix(search): correct placeholder color"
git commit -m "docs: update architecture guide"
```

---

## Code Style

### Структура файла

```swift
//
//  FileName.swift
//  ArtPDF
//
//  Created by Author on Date.
//

import SwiftUI

struct MyView: View {

    // MARK: - Properties

    let data: DataModel
    @State private var isLoading = false

    // MARK: - Body

    var body: some View {
        content
    }

    // MARK: - Private Views

    private var content: some View {
        // ...
    }

    // MARK: - Private Methods

    private func handleAction() {
        // ...
    }
}

// MARK: - Preview

#Preview {
    MyView(data: .mock)
}
```

### Naming Conventions

| Элемент           | Стиль      | Пример                      |
| ----------------- | ---------- | --------------------------- |
| Struct/Class      | PascalCase | `QuickActionCard`           |
| Variable/Function | camelCase  | `searchText`, `handleTap()` |
| Constant          | camelCase  | `maxRetries`                |
| File              | PascalCase | `HomeView.swift`            |

### SwiftUI Guidelines

```swift
// ✅ Выносите сложные view в computed properties
var body: some View {
    VStack {
        headerView
        contentView
        footerView
    }
}

private var headerView: some View { ... }

// ✅ Используйте ViewBuilder для условной логики
@ViewBuilder
private var conditionalContent: some View {
    if isLoading {
        ProgressView()
    } else {
        contentView
    }
}

// ✅ Группируйте модификаторы логически
Text("Hello")
    .font(.headline)
    .foregroundColor(.textPrimary)
    .padding()
    .background(Color.backgroundCard)
    .cornerRadius(12)
```

---

## Pull Request

### Чек-лист

- [ ] Код следует code style
- [ ] Добавлены `#Preview` для новых View
- [ ] Используются семантические цвета
- [ ] Нет warnings в Xcode
- [ ] Build успешен
- [ ] Документация обновлена (если нужно)

### Шаблон PR

```markdown
## Описание

Краткое описание изменений

## Тип изменений

- [ ] Новая функциональность
- [ ] Исправление бага
- [ ] Рефакторинг
- [ ] Документация

## Скриншоты

(если применимо)

## Чек-лист

- [ ] Код протестирован
- [ ] Документация обновлена
```

---

## Добавление новой фичи

### 1. Создайте структуру папок

```bash
mkdir -p ArtPDF/Features/NewFeature/{Models,Views,ViewModels}
```

### 2. Создайте основные файлы

```
Features/NewFeature/
├── Models/
│   └── NewFeatureModel.swift
├── Views/
│   └── NewFeatureView.swift
└── ViewModels/
    └── NewFeatureViewModel.swift  (опционально)
```

### 3. Добавьте в навигацию

Обновите `MainTabView.swift` или добавьте в Router.

### 4. Обновите документацию

Добавьте описание в `docs/ARCHITECTURE.md`.

---

## Полезные команды

```bash
# Запуск build из командной строки
xcodebuild -scheme ArtPDF -destination 'generic/platform=iOS Simulator' build

# Форматирование (если используете SwiftFormat)
swiftformat ArtPDF/

# Линтинг (если используете SwiftLint)
swiftlint ArtPDF/
```

---

## Контакты

- GitHub Issues: [Issues](https://github.com/ondavr878/ArtPDF/issues)
- Discussions: [Discussions](https://github.com/ondavr878/ArtPDF/discussions)

---

## См. также

- [Архитектура](ARCHITECTURE.md)
- [Компоненты](COMPONENTS.md)
- [Стилизация](STYLING.md)
