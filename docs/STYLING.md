# Стилизация

[← Назад к README](../README.md)

Руководство по работе с цветами, типографикой и темами в ArtPDF.

---

## Цветовая палитра

Все цвета определены в `Core/Extensions/Color+Theme.swift`.

### Background Colors

| Переменная             | Hex       | Использование        |
| ---------------------- | --------- | -------------------- |
| `.backgroundPrimary`   | `#0D1117` | Основной фон экранов |
| `.backgroundSecondary` | `#161B22` | TabBar, поля ввода   |
| `.backgroundCard`      | `#21262D` | Карточки, кнопки     |

### Text Colors

| Переменная       | Hex       | Использование             |
| ---------------- | --------- | ------------------------- |
| `.textPrimary`   | `#FFFFFF` | Заголовки, основной текст |
| `.textSecondary` | `#8B949E` | Подписи, placeholder      |

### Accent Colors

| Переменная       | Hex       | Использование    |
| ---------------- | --------- | ---------------- |
| `.accentBlue`    | `#2196F3` | Основной акцент  |
| `.gradientStart` | `#1976D2` | Начало градиента |
| `.gradientEnd`   | `#2196F3` | Конец градиента  |

### Icon Colors

| Переменная    | Hex       | Использование |
| ------------- | --------- | ------------- |
| `.iconPurple` | `#9C27B0` | Edit PDF      |
| `.iconGreen`  | `#4CAF50` | Merge         |
| `.iconOrange` | `#FF9800` | More          |

### File Type Colors

| Переменная   | Hex       | Использование  |
| ------------ | --------- | -------------- |
| `.filePDF`   | `#F44336` | PDF документы  |
| `.fileWord`  | `#2196F3` | Word документы |
| `.fileImage` | `#9C27B0` | Изображения    |

---

## Использование цветов

### Правильно ✅

```swift
Text("Hello")
    .foregroundColor(.textPrimary)

VStack { }
    .background(Color.backgroundCard)

Circle()
    .fill(Color.accentBlue)
```

### Неправильно ❌

```swift
// Не используйте хардкод цветов
Text("Hello")
    .foregroundColor(.white)

VStack { }
    .background(Color(hex: "21262D"))
```

---

## Градиенты

### Primary Blue Gradient

```swift
// Определён в Color+Theme.swift
extension LinearGradient {
    static let primaryBlue = LinearGradient(
        colors: [.gradientStart, .gradientEnd],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// Использование
Button("Action") { }
    .background(LinearGradient.primaryBlue)
```

### Кастомные градиенты

```swift
LinearGradient(
    colors: [.orange, .pink],
    startPoint: .topLeading,
    endPoint: .bottomTrailing
)
```

---

## Типографика

Используем системные шрифты с явным указанием размера и веса:

### Заголовки

```swift
// H1 - Главный заголовок
.font(.system(size: 24, weight: .bold))

// H2 - Заголовок секции
.font(.system(size: 18, weight: .semibold))

// H3 - Подзаголовок
.font(.system(size: 16, weight: .semibold))
```

### Текст

```swift
// Body - Основной текст
.font(.system(size: 16))

// Caption - Подписи
.font(.system(size: 14))

// Small - Мелкий текст
.font(.system(size: 12))

// Tab Label
.font(.system(size: 11, weight: .medium))
```

---

## Скругления и отступы

### Corner Radius

| Значение | Использование               |
| -------- | --------------------------- |
| `8`      | Маленькие элементы (badges) |
| `10`     | Иконки в карточках          |
| `12`     | Карточки, кнопки            |
| `14`     | Большие карточки            |
| `16`     | Primary action cards        |

### Padding

| Значение | Использование                 |
| -------- | ----------------------------- |
| `12`     | Внутри маленьких элементов    |
| `14`     | SearchBar                     |
| `16`     | Стандартные карточки          |
| `20`     | Большие карточки, экраны      |
| `24`     | Горизонтальные отступы TabBar |

---

## Добавление нового цвета

1. Откройте `Core/Extensions/Color+Theme.swift`
2. Добавьте новый цвет в соответствующую секцию:

```swift
// MARK: - New Category Colors

/// Description of the color
static let newColor = Color(hex: "HEXCODE")
```

3. Используйте семантичное имя:
   - ✅ `buttonDisabled`, `errorRed`, `successGreen`
   - ❌ `color1`, `myBlue`, `tempColor`

---

## Тёмная тема

Текущая реализация использует только тёмную тему. При добавлении светлой темы:

1. Создайте Color Assets в `Assets.xcassets`
2. Определите цвета для Light/Dark modes
3. Или используйте `@Environment(\.colorScheme)`:

```swift
@Environment(\.colorScheme) var colorScheme

var textColor: Color {
    colorScheme == .dark ? .white : .black
}
```

---

## См. также

- [Компоненты](COMPONENTS.md) — создание UI
- [Архитектура](ARCHITECTURE.md) — структура проекта
