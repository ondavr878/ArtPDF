# Создание компонентов

[← Назад к README](../README.md)

Гайд по созданию переиспользуемых UI компонентов в ArtPDF.

---

## Типы компонентов

| Тип         | Расположение        | Пример                       |
| ----------- | ------------------- | ---------------------------- |
| **Core**    | `Core/Components/`  | SearchBar, Button, Card      |
| **Feature** | `Features/*/Views/` | QuickActionCard, DocumentRow |

**Правило:** Если компонент используется в 2+ фичах → перемещайте в `Core/Components/`.

---

## Шаблон компонента

```swift
//
//  ComponentName.swift
//  ArtPDF
//
//  Created by [Author] on [Date].
//

import SwiftUI

struct ComponentName: View {

    // MARK: - Properties

    let title: String
    var onTap: (() -> Void)?

    // MARK: - Body

    var body: some View {
        // UI implementation
    }
}

// MARK: - Preview

#Preview {
    ComponentName(title: "Example")
}
```

---

## Чек-лист создания компонента

### 1. Определите назначение

- [ ] Компонент решает одну задачу
- [ ] Имя отражает назначение (`DocumentRow`, не `MyView`)
- [ ] Определён scope (Core или Feature)

### 2. Создайте файл

```bash
# Core компонент
touch ArtPDF/Core/Components/MyComponent.swift

# Feature компонент
touch ArtPDF/Features/Home/Views/MyComponent.swift
```

### 3. Реализуйте структуру

```swift
struct MyComponent: View {

    // MARK: - Properties
    // Входные данные и callbacks

    let data: DataModel
    var onAction: (() -> Void)?

    // MARK: - Body

    var body: some View {
        content
    }

    // MARK: - Private Views
    // Выносите сложные части в computed properties

    private var content: some View {
        VStack {
            // ...
        }
    }
}
```

### 4. Добавьте Preview

```swift
#Preview {
    ZStack {
        Color.backgroundPrimary.ignoresSafeArea()
        MyComponent(data: .mock)
    }
}
```

### 5. Используйте семантические цвета

```swift
// ✅ Правильно
.foregroundColor(.textPrimary)
.background(Color.backgroundCard)

// ❌ Неправильно
.foregroundColor(.white)
.background(Color(hex: "21262D"))
```

---

## Примеры

### Простой компонент — Кнопка

```swift
struct PrimaryButton: View {
    let title: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(LinearGradient.primaryBlue)
                .cornerRadius(12)
        }
    }
}
```

### Компонент с данными — Карточка

```swift
struct InfoCard: View {
    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.accentBlue)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.textPrimary)

                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
            }

            Spacer()
        }
        .padding(16)
        .background(Color.backgroundCard)
        .cornerRadius(12)
    }
}
```

### Компонент с callback — Интерактивный элемент

```swift
struct ActionRow: View {
    let title: String
    let icon: String
    var onTap: (() -> Void)?

    var body: some View {
        Button(action: { onTap?() }) {
            HStack {
                Image(systemName: icon)
                Text(title)
                Spacer()
                Image(systemName: "chevron.right")
            }
            .foregroundColor(.textPrimary)
            .padding(16)
            .background(Color.backgroundCard)
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }
}
```

---

## Best Practices

### ✅ Do

- Используйте `MARK:` комментарии для структуры
- Выносите стили в `Color+Theme.swift`
- Делайте компоненты маленькими и фокусированными
- Всегда добавляйте `#Preview`
- Используйте optional callbacks: `var onTap: (() -> Void)?`

### ❌ Don't

- Не хардкодьте цвета — используйте семантические
- Не создавайте "god" компоненты с множеством обязанностей
- Не используйте magic numbers — выносите в константы
- Не мутируйте данные внутри View

---

## См. также

- [Архитектура](ARCHITECTURE.md) — структура проекта
- [Стилизация](STYLING.md) — цвета и темы
