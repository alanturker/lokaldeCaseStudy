# lokaldeCaseStudy

## Demo
https://github.com/user-attachments/assets/be42c55e-3e06-48fc-a809-1c5968c1894a

A small SwiftUI case study that implements a Provider (doctor, clinic,
hospital, pharmacy, laboratory) search flow:

```
Provider List  ──►  Filter  ──►  Provider Detail
```

The data layer is mocked. The project is intentionally
production-shaped — layered, testable, easy to extend — without
being over-engineered for the scope.

## Running

- **Xcode 16+**, **iOS 17.0+** deployment target.
- Open `lokaldeCaseStudy.xcodeproj`, run the `lokaldeCaseStudy` scheme.
- Tests: ⌘U on the same scheme.
- No third-party dependencies, no signing setup.

## Case study coverage

| Requirement (from brief)                       | Status |
|------------------------------------------------|--------|
| List with search, name, category, city, rating | ✅ |
| Filter by Country, City, Branch / Category     | ✅ + Provider Type, Sort, multi-select |
| Detail with profile, contact, bio              | ✅ actionable contact (tel/mail/maps/web) |
| Null / missing data                            | ✅ optional specialty/type/rating/bio |
| Loading / empty / error                        | ✅ retry + pull-to-refresh |
| Tests *(bonus)*                                | ✅ 68 tests in 9 suites |
| Localization                                   | ✅ English + Turkish via String Catalog |

## Architecture

Pragmatic **MVVM** with layered folders:

```
lokaldeCaseStudy/
├── App/             // Entry point, navigation, dependency container
├── Domain/          // Pure value types + repository protocols
├── Data/            // Repository implementations + mock data
├── Presentation/    // Screens, ViewModels, reusable UI
└── Resources/       // Localizable.xcstrings (en + tr)
```

Dependency direction is enforced by import: `Presentation → Domain`,
`Data → Domain`. The domain layer is pure value types with only
`Foundation` — no SwiftUI, no networking. The data layer is
swappable behind a `ProviderRepositoryType` protocol.

## What we used

- **SwiftUI** for everything UI. Each screen is a `XScreen: View`;
  layout lives in a private `viewUI` property so `body` only wires
  modifiers (`.task`, `.toolbar`, `.searchable`, `.refreshable`).
- **Swift Concurrency** (`async / await`, `Task`, `CancellationError`)
  for all data loading. No `Combine`, no completion handlers.
- **SwiftUI Observation** (`@Observable` + `@State`) for ViewModels.
  Modern replacement for `ObservableObject` / `@Published`.
- **`@MainActor`** on every VM so UI-facing state is thread-safe by
  construction.
- **Generic `NavigationCoordinator<T>`** built on `NavigationStack`,
  with a typed `AppDestination` enum for routes (push / sheet /
  fullScreen).
- **String Catalog** (Xcode 15+ `Localizable.xcstrings`) for
  localization with English source + Turkish translations.
- **Swift Testing** (`@Suite`, `@Test`, `#expect`) — modern
  XCTest replacement.

## State management

ViewModels expose orthogonal fields rather than a single `DataState`
enum: `data / lookups / isLoading / errorMessage / hasLoadedOnce`.
The contract:

- A successful fetch is the only thing that replaces the payload;
  loading, errors and cancellations never wipe it.
- Cancellation is a lifecycle signal, not a failure — leaves every
  field untouched.
- A failed refetch keeps the previous list visible (no flicker).

`ProviderQuery` is a `Hashable` value type holding search + filter
+ sort. A single line drives every reload:

```swift
.task(id: vm.query) { await vm.load() }
```

The search field is debounced 300ms before mutating the query.

## Navigation

A single generic coordinator drives the entire app:

```swift
typealias Coordinator = NavigationCoordinator<AppDestination>
```

`push / pop / popToRoot / present(_:style:) / dismissSheet /
dismissFullScreen`. The filter is a sheet (modally edit, apply
back). Sheet-from-sheet (multi-select inside filter) uses SwiftUI's
own `.sheet(item:)` because chaining sheets through a single
coordinator is fragile in iOS.

## Filter & data flow

- The filter sheet does not share state with the list. The list
  passes `initialQuery` in and an `onApply` callback out — one-way
  data flow.
- The filter VM mutates a `draft` query that escapes only on Apply.
- Active filters appear as chips below the list. Removing a country
  chip prunes any city selections that belong to it.
- Sort is applied in the repository after filtering, so it lives
  inside `vm.query`'s hash and triggers a clean reload.

## Null / missing data

The domain model embraces partial data: `Provider.specialty`, `type`,
`rating`, `reviewCount`, `bio`, `imageURL` and every contact channel
are optional. The UI renders graceful fallbacks (initials avatar,
"Not rated" rating, type label as category when specialty is nil,
italic placeholder for missing bio, etc.).

`Provider.specialty` is optional because pharmacies and labs
genuinely don't have a medical specialty — their classification is
the `type`. Forcing them onto a "General Practice" specialty would
have been a content lie.

## Loading / empty / error

Every screen renders `LoadingStateView` / `EmptyStateView` /
`ErrorStateView` from `Common/`. The list distinguishes "no
providers" from "no matches" and surfaces a "Clear filters" CTA in
the latter case. The error view always has a "Try again" button.
List and detail are both `.refreshable`. `MockProviderRepository`
ships an artificial latency (0.5s) and an optional
`failureProbability` so all three non-happy paths are observable
at runtime.

## Design system

`DesignTokens` (spacing / radius / opacity), `view.pillBadge(tint:)`,
`view.cardBackground()` and `IconTileView` are the four primitives
every screen uses. Theme/brand changes are a one-file edit. Brand
color lives in `Assets.xcassets/AccentColor.colorset` with light +
dark variants.

## Testing

Built on Swift Testing. A single `StubProviderRepository` (no
latency, no randomness, captures last query) backs every VM test.
Coverage:

- Domain: `ProviderQuery` helpers + `Provider.matches` predicate.
- Data: `MockProviderRepository` filter + sort variants (incl.
  nil-last) + failure injection.
- App: `NavigationCoordinator` push/pop/present/dismiss state machine.
- Common: `ContactURLBuilder` + `LookupBundle`.
- Presentation: every VM's load/error/cancellation/intent contract.

68 tests in 9 suites. Run with ⌘U.
