# Swift Article Code Examples

This repository contains code examples accompanying my technical articles about Swift, SwiftUI, and iOS development concepts.

The goal is to provide minimal, focused, and reproducible examples that demonstrate specific behaviors, limitations, or implementation techniques discussed in the articles.

---

## Structure

The repository is organized into two types of content:

### 1. Standalone Swift examples

Folders without an Xcode project contain self-contained Swift files.  
These are typically used for:

- Language-level experiments
- Swift concurrency behavior
- Algorithmic or structural demonstrations
- Small SwiftUI snippets

Each file is intended to be readable and isolated. In some cases it may be executable in a Playground or embedded into an Xcode project if needed.

Example:

```
FocusState/
    example.swift
```

---

### 2. Runnable demo projects

Folders that include `.xcodeproj` contain full iOS or SwiftUI applications.

These are used when:

- UI behavior is involved
- Interaction is required
- System frameworks need to be demonstrated in a real app context

Example:

```
ConcurrencyDemo/
    ConcurrencyDemo.xcodeproj
    Sources/
```

---

## How to use this repository

1. Navigate to the topic or article folder you are interested in.
2. Open `.swift` files directly, or run the Xcode project if available.
3. Each folder is designed to be independent and self-explanatory.

---

## Related articles

Code in this repository corresponds to articles published on various platforms.  
Each folder may contain a short `README.md` with a direct link to the relevant article and additional notes.

---

## Purpose

This repository is not a library or framework.  
It is a collection of isolated technical experiments and examples intended for learning and reference.

---

## License

You may use the code for learning and personal projects.  
If you reuse parts in published material, attribution is appreciated.
