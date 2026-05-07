# NGNTech — iOS Test Task

Paywall **Premium Bricks** для iOS 16+. SwiftUI, MVVM, два варіанти екрану, що чергуються при кожному запуску.

## Архітектура

**SwiftUI + MVVM**, ціль iOS 16+. Структура:

```
App/                 // @main, composition root, RootViewModel
Theme/               // AppColor, AppFont, AppMetrics — точки зміни бренду
Models/              // PaywallVariant, SubscriptionPlan, PurchaseResult, LegalLink
Services/            // PurchaseServiceProtocol + Mock, PaywallVariantStoreProtocol + UserDefaults
Common/              // ViewModifiers (pressEvents)
Web/                 // WKWebView у sheet
Features/Paywall/    // ViewModel + View + 10 subviews
Assets.xcassets/     // hero + 4 іконки переваг (з Figma)
```

**Чому саме так:**

- **SwiftUI**
- **MVVM з `@MainActor ObservableObject`** — стандартний патерн для SwiftUI, чітко розділяє стан і UI.
- **Один `PaywallView` + enum `PaywallVariant`** замість двох копій екрану. Варіанти A/B відрізняються лише дефолтним планом і текстом CTA — DRY.
- **Сервіси через протоколи** (`PurchaseServiceProtocol`, `PaywallVariantStoreProtocol`) — мок на `Task.sleep` + `Bool.random()` легко замінити на StoreKit, для тестів можна підставити нульові затримки.
- **Theme-токени в одному місці** — `AppColor.primary`, `AppFont.cta`, `AppMetrics.heroHeightRatio`. Зміна бренду — точкове редагування, без полювання по екрану.
- **Динамічний overlap між hero і content** — у Figma content починається на 51pt раніше за кінець hero (на 390pt-wide canvas). У коді через `GeometryReader` зчитується реальна ширина і пропорція зберігається на будь-якому пристрої.

## Що було зрозуміло, а що — ні

**Зрозуміло з першого разу:**
- Два варіанти paywall, що чергуються при кожному запуску → `PaywallVariant.next` + `UserDefaults`.
- Імітація покупки 2-3с з блокуванням UI і анімацією кнопки.
- Restore як спінер замість тексту, 3с, тиха невдача.
- Privacy/Terms — фейкові URL у `WKWebView` всередині застосунку.

**Неоднозначності і прийняті припущення:**
- **Результат покупки** — обрано варіант рандом success/fail 50/50 з алертами (за вибором замовника).
- **Кнопка X** — закриття немає куди, тому інтерпретовано як "перемикач variant 1↔2 у межах сесії, без запису у `UserDefaults`" (для зручності демонстрації).
- **Restore при failure** — мовчки, без алерту (за вибором замовника).
- **Hero-картинка ховається за status bar чи ні** — у Figma ховається, на пристрої X-кнопка перетиналася з паровозиком на правому краї hero. Прийняв компромісний варіант: hero у скролі під status bar, X-кнопка sticky overlay із темним кругом для гарантованої видимості.
- **Локалізація** — лише англійська (за вибором замовника), хоч ТЗ російською.

## Де і як використовував AI

Працював у парі з Claude (Anthropic) у режимі повного циклу — від ТЗ до коду:

**Делеговано:**
- Brainstorming вимог через структуровані уточнюючі питання (один варіант за раз, з 3 підходами на кожен ключовий вибір).
- Витяг design context з Figma через MCP-tool (`get_design_context` повернув HEX-цвета, шрифти, розміри, асети).
- Скаффолдинг файлів за специфікацією — теми, моделі, сервіси, View-композиція.

**Перевіряв сам:**
- Логіку `nextLaunchVariant()`: ловив баг із `defaults.integer(forKey:)` (повертає 0, не nil) — переписав через `object(forKey:) as? Int`.
- Поведінку `.ignoresSafeArea(.top)` всередині VStack — спочатку не помітив, що це створює 47pt-зазор у layout flow. Виправлено після скриншота від замовника.
- Колірні переходи між hero і background після того, як замовник вказав на видиму "білу полосу".
- Динамічний overlap — у Figma знайдено пропорцію 51/390 → перетворено на ratio + GeometryReader.
