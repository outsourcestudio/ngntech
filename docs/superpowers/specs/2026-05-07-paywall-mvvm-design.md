# Paywall MVVM — Design Spec

**Date:** 2026-05-07
**Project:** NGNTech (iOS test task — Junior iOS Engineer)
**Stack:** Swift 5, SwiftUI, MVVM, iOS 16+

---

## 1. Overview

Приложение из одного экрана — paywall "Premium Bricks" (LEGO subscription). Дизайн в Figma ([Paywall A](https://www.figma.com/design/TuxO2egJMV0gfD9u18VMjm/Untitled?node-id=1-15), [Paywall B](https://www.figma.com/design/TuxO2egJMV0gfD9u18VMjm/Untitled?node-id=1-122)) представлен двумя визуально идентичными вариантами, отличающимися только дефолтно выбранным планом и текстом кнопки CTA:

| | Paywall A (`1:15`) | Paywall B (`1:122`) |
|---|---|---|
| Default plan | Monthly | Yearly |
| CTA text | Start Free Trial | Continue |

При каждом запуске приложения показывается следующий вариант (A → B → A → B → ...). Сохранение между запусками — `UserDefaults`.

## 2. Functional Requirements

- **Чередование экранов** между запусками: 1-й запуск — A, 2-й — B, 3-й — A, и т. д.
- **CTA-кнопка**: тап → анимация нажатия → блокировка всего интерактивного UI → имитация покупки 2–3 с (`Task.sleep` + рандом-длительность) → рандомный результат success / failure (50/50) → алёрт `"Куплено"` / `"Ошибка"`. После закрытия алёрта paywall остаётся открытым.
- **Restore Purchases** (ссылка внизу): тап → текст ссылки заменяется спиннером на 3 с → блокировка интерактива → рандомный результат. Success → алёрт как при покупке. Failure → молча, без алёрта.
- **Privacy Policy / Terms of Use**: открывают фейковые URL (`https://example.com/privacy`, `https://example.com/terms`) внутри `WKWebView` в SwiftUI-sheet. Без выхода в Safari.
- **Close (X)**: переключает текущий variant 1↔2 в рамках сессии (для удобства проверки) без записи в `UserDefaults`. Реальное чередование между запусками не ломается.
- **Адаптивность**: корректное отображение от iPhone SE (3rd gen) до iPhone Pro Max — корневой `ScrollView` для контента, никаких фиксированных `.frame(width:)`.
- **Логирование**: каждое имитированное действие (`purchase`, `restore`, выбор варианта) пишется через `debugPrint`.

## 3. Non-Functional / Constraints

- **MVVM**: `View` (SwiftUI) ↔ `ViewModel` (`@MainActor final class : ObservableObject`) ↔ `Service` (protocol-based).
- **DI** — через инициализаторы и протоколы. Composition root — `NGNTechApp`.
- **DRY**: один `PaywallView` параметризуется `PaywallVariant`. Никакого дублирования.
- **Бренд-токены** — все цвета, шрифты, метрики вынесены в `Theme/`. Замена бренда — точечная.
- **iOS 16+**, Swift 5, SF Pro (system).
- **Только английский** в UI (per user choice).
- **Логи** через `debugPrint` (не `print`).

## 4. Architecture

```
View (SwiftUI)
  ↓ binds to
ViewModel (ObservableObject)
  ↓ uses (protocol)
Services (PurchaseService, VariantStore)
  ↓ implementation
Mocks (MockPurchaseService, UserDefaultsPaywallVariantStore)
```

### File Layout

```
NGNTech/
├── App/
│   ├── NGNTechApp.swift              // @main, composition root
│   └── RootView.swift                // RootViewModel + PaywallView host
├── Theme/
│   ├── AppColor.swift                // brand colors (single source)
│   ├── AppFont.swift                 // brand fonts (single source)
│   └── AppMetrics.swift              // paddings / radii / sizes
├── Models/
│   ├── PaywallVariant.swift          // .a / .b
│   ├── SubscriptionPlan.swift        // .monthly / .yearly + price/caption
│   ├── PurchaseResult.swift          // .success / .failure(reason)
│   └── LegalLink.swift               // .terms / .privacy
├── Services/
│   ├── PurchaseServiceProtocol.swift
│   ├── MockPurchaseService.swift     // 2-3s purchase, 3s restore, random result
│   ├── PaywallVariantStoreProtocol.swift
│   └── UserDefaultsPaywallVariantStore.swift
├── Features/Paywall/
│   ├── PaywallViewModel.swift
│   ├── PaywallView.swift
│   └── Subviews/
│       ├── PaywallHeroView.swift
│       ├── PaywallTitleView.swift
│       ├── PaywallAdvantagesView.swift
│       ├── PaywallAdvantageRow.swift
│       ├── PaywallPlansSection.swift
│       ├── PaywallPlanCard.swift
│       ├── PaywallCTAButton.swift
│       ├── PaywallRestoreButton.swift
│       ├── PaywallTermsBar.swift
│       └── PaywallConditionsView.swift
├── Web/
│   └── WebViewSheet.swift            // SwiftUI sheet + UIViewRepresentable<WKWebView>
├── Common/
│   └── ViewModifiers.swift           // pressEvents(), Color(hex:), helpers
└── Assets.xcassets/                  // images downloaded from Figma
```

## 5. Theme Tokens

### `AppColor`

| Token | Value | Used for |
|---|---|---|
| `primary` | `#007AFF` | CTA, selected card border, link text |
| `success` | `#34C759` | "BEST VALUE" chip |
| `background` | `#F2F2F7` | screen background |
| `cardBackground` | `#FFFFFF` | plan cards |
| `textPrimary` | `#0C0C0D` | plan title, price |
| `textTitle` | `#212121` | "Premium Bricks" |
| `textSecondary` | `#767C89` | subtitle, captions, conditions |
| `textOnPrimary` | `#FFFFFF` | CTA label, chip label |

### `AppFont`

Семантические токены поверх `Font.system(size:weight:)`:

- `title` — bold 22 (Premium Bricks)
- `subtitle` — regular 15
- `advantageTitle` — semibold 15
- `advantageBody` — regular 15
- `priceMain` — semibold 17
- `priceMeta` — regular 13
- `chip` — semibold 10 (uppercase)
- `cta` — semibold 17
- `conditions` — regular 12
- `link` — regular 13

Замена SF Pro на кастомный шрифт — в трёх базовых функциях (`regular(_:)`, `semibold(_:)`, `bold(_:)`).

### `AppMetrics`

- `heroHeight = 270`
- `cardCornerRadius = 12`
- `chipCornerRadius = 6`
- `buttonCornerRadius = 12`
- `contentHorizontal = 16`
- `advantageIconSize = 32`
- `selectorSize = 24`
- `cardBorderWidth = 2`

## 6. Models

### `PaywallVariant`

```swift
enum PaywallVariant: Int, CaseIterable {
    case a = 0, b = 1
    var defaultPlan: SubscriptionPlan { self == .a ? .monthly : .yearly }
    var ctaTitle: String { self == .a ? "Start Free Trial" : "Continue" }
    var next: PaywallVariant { self == .a ? .b : .a }
}
```

### `SubscriptionPlan`

```swift
enum SubscriptionPlan: String, CaseIterable, Identifiable {
    case yearly, monthly
    var id: String { rawValue }
    var title: String { ... }       // "Yearly" / "Monthly"
    var price: String { ... }       // "$129.99" / "$14.99"
    var caption: String { ... }     // "$10.83 / month" / "7-day free trial..."
    var hasBestValueBadge: Bool { self == .yearly }
    var savingsLabel: String? { self == .yearly ? "Save 30%" : nil }
}
```

### `PurchaseResult`

```swift
enum PurchaseResult: Equatable {
    case success
    case failure(reason: String)
}
```

### `LegalLink`

```swift
enum LegalLink: Identifiable {
    case terms, privacy
    var id: String { title }
    var title: String { ... }
    var url: URL { ... }            // example.com URLs
}
```

## 7. Services

### `PurchaseServiceProtocol`

```swift
protocol PurchaseServiceProtocol: Sendable {
    func purchase(plan: SubscriptionPlan) async -> PurchaseResult
    func restore() async -> PurchaseResult
}
```

### `MockPurchaseService`

- `purchase(plan:)` — задержка `Random(2.0...3.0)` секунд → `Bool.random()` ? `.success` : `.failure(reason: "Payment declined")`. Каждый шаг логируется.
- `restore()` — задержка 3 c → `Bool.random()` ? `.success` : `.failure(reason: "Nothing to restore")`. Логируется.
- Длительности — параметры init (для тестов можно подать 0).

### `PaywallVariantStoreProtocol`

```swift
protocol PaywallVariantStoreProtocol {
    func nextLaunchVariant() -> PaywallVariant
}
```

### `UserDefaultsPaywallVariantStore`

- Хранит `Int` (raw value) под ключом `paywall.lastVariantRawValue`.
- `nextLaunchVariant()`:
  1. Читает `defaults.object(forKey: key) as? Int` (nil на первом запуске).
  2. Если nil или невалидный — `last = .b` (так что первый запуск даст `.a`).
  3. `next = last.next`, сохраняет `next.rawValue`, возвращает `next`.
- Использование `object(forKey:)`, а не `integer(forKey:)` — чтобы отличить "нет значения" от "0".

## 8. ViewModel

### `PaywallViewModel: ObservableObject` (`@MainActor`)

**State:**

```swift
enum Status: Equatable { case idle, purchasing, restoring }
enum Alert: Identifiable, Equatable {
    case purchaseSuccess
    case purchaseFailure(String)
    case restoreSuccess
}

@Published private(set) var status: Status
@Published private(set) var selectedPlan: SubscriptionPlan
@Published private(set) var variant: PaywallVariant
@Published var alert: Alert?
@Published var legalLink: LegalLink?
```

**Computed:**
- `ctaTitle: String` — из `variant.ctaTitle`
- `isInteractionDisabled: Bool` — `status != .idle`
- `isPurchasing` / `isRestoring`

**Intents:**
- `selectPlan(_:)` — guard `idle`, обновляет selectedPlan
- `tapCTA()` (async) — guard `idle`, status=.purchasing → await service → idle + alert
- `tapRestore()` (async) — guard `idle`, status=.restoring → await → idle + alert(success) / молча(failure)
- `tapClose()` — guard `idle`, `variant = variant.next`, `selectedPlan = variant.defaultPlan`
- `tapLegalLink(_:)` — guard `idle`, открывает sheet через `legalLink`

## 9. View Composition

### `PaywallView`

```
ZStack
├── AppColor.background.ignoresSafeArea()
└── ScrollView (disabled when isInteractionDisabled)
    └── VStack(spacing: 24)
        ├── PaywallHeroView (270pt, close button)
        ├── VStack(spacing: 20) padding 28
        │   ├── PaywallTitleView
        │   └── PaywallAdvantagesView (4 rows)
        └── VStack(spacing: 16) padding 16
            ├── PaywallPlansSection (2 PaywallPlanCards)
            ├── PaywallCTAButton (animated, blocks UI on isLoading)
            ├── PaywallConditionsView (auto-renew text)
            └── PaywallTermsBar (Restore + Terms + Privacy)
```

**Modifiers on root:**
- `.alert(item:)` для `Alert`
- `.sheet(item:)` для `LegalLink` → `WebViewSheet`
- `.animation(.easeInOut(0.2), value: status)` / `value: selectedPlan`

### Animations and interactions

- **`PaywallCTAButton`**:
  - `pressEvents` (custom modifier через `DragGesture(minimumDistance: 0)`) → `scaleEffect(0.97)` + `spring(response: 0.2)` на нажатии.
  - При `isLoading: true` текст fades out, поверх — `ProgressView().tint(.white)`. `.disabled(isLoading)`.
- **`PaywallRestoreButton`**:
  - При `isRestoring: true` текст ссылки заменяется на `ProgressView().controlSize(.small).tint(primary)` в `ZStack`. Контейнер фиксированной минимальной ширины, чтобы избежать "прыжка" соседних ссылок.
- **`PaywallPlanCard`**:
  - Невыбранная — фон белый, без рамки.
  - Выбранная — фон белый + рамка `2pt #007AFF`.
  - Изменение `selectedPlan` — анимируется через корневой `.animation(.easeInOut(0.2), value: selectedPlan)`.
- **Корневая блокировка** — `ScrollView.disabled(isInteractionDisabled)` каскадно отключает все вложенные интерактивные элементы.

### Adaptivity (SE3 ↔ Pro Max)

- Корневой `ScrollView` — на маленьких экранах контент скроллится, на больших — статичен (`scrollBounceBehavior(.basedOnSize)`).
- Никаких `frame(width: 390)`. Везде `padding(.horizontal:)` от `AppMetrics` + `maxWidth: .infinity` где нужно растянуть.
- Hero-картинка — `.aspectRatio(contentMode: .fill)` + `.frame(height: 270)` + `.clipped()`.
- Лейаут карточек, CTA, и terms-bar использует `HStack/VStack/Spacer` без жёстких ширин.

## 10. WebView (Privacy / Terms)

`WebViewSheet` — SwiftUI `NavigationStack` + `UIViewRepresentable<WKWebView>`:

- `navigationTitle = link.title`, `Done` button → `dismiss()`.
- Loading state — `ProgressView` поверх, скрывается на `webView(_:didFinish:)`.
- На ошибку — лог через `debugPrint`, `ProgressView` всё равно скрывается.
- Без `Info.plist` правок (https URLs, ATS не требуется).

## 11. Composition Root и Launch Flow

`NGNTechApp` создаёт `RootViewModel` единожды (как `@StateObject`):

```swift
@main struct NGNTechApp: App {
    @StateObject private var rootViewModel = RootViewModel(
        purchaseService: MockPurchaseService(),
        variantStore: UserDefaultsPaywallVariantStore()
    )
    var body: some Scene { WindowGroup { RootView(viewModel: rootViewModel) } }
}
```

`RootViewModel.init` дёргает `nextLaunchVariant()` → создаёт `PaywallViewModel` с этим вариантом → передаёт в `RootView` → тот рендерит `PaywallView`.

**Launch sequence:**
```
App launch (cold start)
  → RootViewModel.init()
      → variantStore.nextLaunchVariant()  // .a/.b alternating
      → PaywallViewModel(variant:, purchaseService:, variantStore:)
  → RootView → PaywallView
```

`tapClose` внутри сессии меняет только `paywallViewModel.variant`, не трогая `UserDefaults`.

## 12. Assets Pipeline (Figma → Xcode)

Качаем в `Assets.xcassets` следующие имена:

| Imageset | Source | Where used |
|---|---|---|
| `paywall-hero` | hero (3 LEGO figures) | `PaywallHeroView` |
| `icon-curated` | "500+ curated pieces" icon | `PaywallAdvantageRow` |
| `icon-shipping` | "Free shipping" icon | `PaywallAdvantageRow` |
| `icon-guides`   | "Exclusive build guides" icon | `PaywallAdvantageRow` |
| `icon-cancel`   | "Cancel anytime" icon | `PaywallAdvantageRow` |
| `selector-empty` | empty radio | `PaywallPlanCard` |
| `selector-checked` | checked radio | `PaywallPlanCard` |
| `close` | X 32×32 | `PaywallHeroView` |

Системные элементы из Figma-макета (status bar, Dynamic Island, home indicator, hash-разделитель) **не выкачиваем** — они часть mock'а статус-бара, а нам даёт их iOS.

`Image(.paywallHero)` доступен через автогенерируемые symbol-extensions Xcode (`ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS = YES` уже стоит в проекте).

URL'ы Figma-MCP протухают через 7 дней — выкачиваем сразу в начале реализации.

## 13. Logging

Все имитации логируются через `debugPrint` с префиксом-источником:

```
[App] launched with paywall variant=a
[VariantStore] next=a
[Paywall] CTA tap variant=a plan=monthly
[Purchase] start plan=monthly delay=2.41
[Purchase] result=success
[Paywall] Restore tap
[Restore] start delay=3.0
[Restore] result=failure(reason: "Nothing to restore")
[Paywall] Close tap, switching variant
[Paywall] Open legal link Privacy Policy
[WebView] failed: <error message>
```

## 14. Out of Scope

- Реальный StoreKit / IAP (только мок).
- Локализация (только английский).
- Тёмная тема (Figma — light only).
- Юнит-тесты (не запрошены задачей; интерфейсы через протоколы оставляют возможность добавить).
- Аналитика, A/B-тестирование вариантов.
- Динамическая загрузка цен / контента с бэкенда.
- Восстановление состояния после background → foreground (cold start подход достаточен).
