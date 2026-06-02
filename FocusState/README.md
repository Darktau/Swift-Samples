# SwiftUI Focus Coordinator

A lightweight focus management layer for SwiftUI that avoids passing `@FocusState` bindings through deep view hierarchies.

This approach introduces a small environment-based coordinator that allows focus to be controlled globally while still using SwiftUI’s native `@FocusState` internally.

---

## Problem

`@FocusState` is strictly view-owned and cannot be moved into a view model or shared easily across multiple views.

In real-world forms, this leads to:

- Passing `FocusState.Binding` through multiple layers
- Tight coupling between unrelated views
- Boilerplate for simple focus transitions
- Fragile focus handling between `TextField` and `TextEditor`

---

## Solution

This implementation introduces a `FocusCoordinator` that acts as a single source of truth for focus state.

Each field subscribes to it via a modifier:

```swift
TextField("Title", text: $title)
    .managedFocus(.title)

TextEditor(text: $details)
    .managedFocus(.details)
```

Focus can be changed programmatically from anywhere:

```swift
focusCoordinator.active = .details
```

Or cleared:

```swift
focusCoordinator.resign()
```

---

## Core Components

### FocusCoordinator

```swift
@MainActor
@Observable
final class FocusCoordinator {
    var active: Field? = nil

    func resign() {
        active = nil
    }
}
```

Acts as the single source of truth for focus state.

---

### Field

```swift
enum Field: Hashable {
    case title, details, date
}
```

Represents focusable elements in the form.

---

### ManagedFocusModifier

Bridges SwiftUI’s `@FocusState` with the external coordinator.

```swift
struct ManagedFocusModifier: ViewModifier {
    @Environment(FocusCoordinator.self) private var focus
    @FocusState private var focusedField: Field?

    let field: Field

    func body(content: Content) -> some View {
        content
            .focused($focusedField, equals: field)
            .onChange(of: focusedField) { _, newValue in
                guard newValue == field else { return }
                focus.active = newValue
            }
            .onChange(of: focus.active) { _, newValue in
                guard newValue != focusedField else { return }
                focusedField = newValue
            }
    }
}
```

---

### Convenience API

```swift
extension View {
    func managedFocus(_ field: Field) -> some View {
        modifier(ManagedFocusModifier(field: field))
    }
}
```

---

### Resign Focus Modifier

Allows dismissing focus by tapping outside input fields.

```swift
struct ResignFocusModifier: ViewModifier {
    @Environment(FocusCoordinator.self) private var focusHandler

    func body(content: Content) -> some View {
        content
            .background {
                Color.clear
                    .contentShape(Rectangle())
                    .onTapGesture {
                        focusHandler.resign()
                    }
            }
    }
}
```

Usage:

```swift
VStack {
    // form content
}
.resignFocusOnTap()
```

---

## Key Idea

Instead of passing `FocusState.Binding` through the view hierarchy, focus is handled as a shared coordinator in the environment.

`@FocusState` remains local to each view, while the coordinator provides global control.

---

## Notes

This approach relies on careful synchronization between:

- SwiftUI `@FocusState`
- External observable state

Guard clauses are used to avoid feedback loops.

---

## Limitations

- Still depends on SwiftUI internal focus behavior
- Requires correct handling of transient `nil` states
- Best suited for form-like UIs, not arbitrary focus systems

---

## License

Free to use.
