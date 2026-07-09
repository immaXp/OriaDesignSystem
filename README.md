# OriaDesignSystem

A standalone SwiftUI design system extracted from the Oria app. Pure UI — no
view models, no state, no networking. Every component is stateless or driven
entirely by `@Binding`, closures, and parameters supplied by the host app.

- **Platforms:** iOS 17+
- **Dependencies:** none (SwiftUI + UIKit only)
- **Single product / target:** `import OriaDesignSystem`

## What's inside

```
Sources/OriaDesignSystem/
├── DesignTokens/     AppColor, AppFont, Appearance, Radius/Spacing/Motion/Shadow
├── Extensions/       Color(hex:), Color.dynamic(light:dark:)
├── Layouts/          ScaledDesignCanvas
├── Fonts/            FontRegistration (registers bundled Inter)
├── Components/       12 views (see below)
└── Resources/        Inter TTFs + generic glyph asset catalog (.module)
```

### Components
`PrimaryButton` · `CircleIconButton` · `GlassCard` · `GlassField` · `SearchField`
· `HeaderBar` · `BackHeader` · `PillToggle` · `PageIndicator` · `ActionCard`
· `ImagePreview` · `ScaleButtonStyle`

Every component has a `#Preview`, so you can verify it in isolation in Xcode
without the host app.

## Setup

Register the bundled Inter fonts once at launch, then apply the appearance:

```swift
import SwiftUI
import OriaDesignSystem

@main
struct MyApp: App {
    init() { FontRegistration.registerInterFonts() }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .background(AppColor.canvas)
        }
    }
}
```

## Usage

```swift
import OriaDesignSystem

struct SignIn: View {
    @State private var email = ""

    var body: some View {
        VStack(spacing: 16) {
            SearchField(text: $email, placeholder: "Email")
            PrimaryButton(title: "Continue") { submit() }
        }
        .padding()
        .background(AppColor.canvas)
    }
}
```

### Icons and images

Icon-driven components (`CircleIconButton`, `GlassField`, `ActionCard`,
`ImagePreview`) resolve their asset names from a `bundle` parameter that
**defaults to your app's `.main` bundle** — so pass your own asset names:

```swift
CircleIconButton(iconName: "MyMenuIcon") { openMenu() }   // from your app
```

The package also ships a few generic glyphs (menu, star, back, close, search);
pass `bundle: .module` to use those instead. `SearchField`, `BackHeader`, and
`ImagePreview`'s close button already use the package's bundled glyphs.

## Adding to another Xcode project (remote SPM)

1. **File ▸ Add Package Dependencies…**
2. Enter the repo URL, e.g. `https://github.com/<owner>/OriaDesignSystem.git`
3. **Dependency Rule:** *Up to Next Major Version* — `1.0.0`
4. Add the `OriaDesignSystem` library to your app target.
5. `import OriaDesignSystem` and call `FontRegistration.registerInterFonts()` at launch.

Or in a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/<owner>/OriaDesignSystem.git", from: "1.0.0")
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "OriaDesignSystem", package: "OriaDesignSystem")
    ])
]
```

## Versioning

Semantic versioning. Tag releases (`1.0.0`, `1.1.0`, …) so consumers can pin.
Breaking API changes bump the major version.

## Fonts

Bundles the Inter type family (SIL Open Font License 1.1) — see
[Inter-License.txt](Inter-License.txt).
