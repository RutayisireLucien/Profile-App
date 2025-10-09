# Profile App (SwiftUI)

A clean, single‑screen **SwiftUI** profile page demonstrating modern iOS layout primitives, typography, and reusable components.  
The app showcases a personal profile header, stats, action buttons, and content sections — all built with **SwiftUI** stacks, modifiers, and system typography.

---

## Features

- **SwiftUI-first UI** using `ZStack`, `VStack`, and `HStack`
- **Profile header** with name, role, and avatar placeholder
- **Stats & actions** blocks with compact labels and buttons
- **Scrollable content** with sections like *About*, *Experience*, *Skills*, and *Updates*
- **Adaptive layout** that respects safe areas and system fonts
- Pure SwiftUI — **no Storyboards**, **no UIKit**

---

## Tech Stack

| Layer | Technology |
|------:|------------|
| Language | Swift 5+ |
| UI | SwiftUI |
| Minimum iOS | (Xcode default for your template; adjust in Project Settings if needed) |
| IDE | Xcode 15+ |

---

## Project Structure

```
Profile-App-main/
└── Profile App/
    ├── Profile_AppApp.swift     # @main entry point (SwiftUI App)
    ├── ContentView.swift        # Primary UI (profile screen)
    └── (Xcode project/workspace files)
```
- `Profile_AppApp.swift` creates the window and loads `ContentView`.
- `ContentView.swift` contains the full layout of the profile screen.

---

## Getting Started

### Prerequisites
- **Xcode 15 or newer**
- **iOS 17 SDK** (or your installed SDK; update deployment target in project settings as desired)

### Run Locally
1. Open the project in **Xcode** by double‑clicking the `.xcodeproj` or opening the folder.  
2. Select an **iPhone Simulator** (e.g., iPhone 15).  
3. Press **⌘R** to build & run.

---

## Key Files

### Profile_AppApp.swift (entry)
```swift
//
//  Profile_AppApp.swift
//  Profile App
//
//  Created by user278698 on 9/19/25.
//

import SwiftUI

@main
struct Profile_AppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

```

### ContentView.swift (main UI)
```swift
import SwiftUI

struct ContentView: View {
    var body: some View {
        
        ZStack {
            Color.white.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 24) {
                        HStack(alignment: .top, spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Jerry")
                                    .font(.system(size: 36, weight: .bold))
                                    .foregroundColor(.primary)
                                Text("XXX-XXX-XXXX")
                                    .font(.title3)
                                    .foregroundColor(.gray)
                                HStack(spacing: 6) {
                                    Text("View Dineline")
                                        .font(.headline)
                                        .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                                    Image(systemName: "chevron.right")
                                        .font(.subheadline)
                                        .foregroundColor(Color(red: 1.0, green: 0.8, blue: 0.0))
                                }
                                .padding(.top, 4)
                                Rectangle()
                                    .fill(Color(.sRGB, white: 0.93, opacity: 1))
                                    .frame(height: 2)
                                    .p
```

> The UI uses system typography (e.g., `.font(.system(size:weight:))`) and color roles (e.g., `.primary`, `.gray`) for consistency with iOS conventions.

---

## Architecture & Layout Notes

- **Layout**: A `ZStack` hosts a white background, with a top‑level `VStack` holding a `ScrollView`.  
- **Composability**: Nested `VStack`/`HStack` groups form the header (name, role), stats, and quick actions.  
- **Styling**: Uses modifiers (`.font`, `.foregroundColor`, `.padding`, `.background`, `.cornerRadius`) for a card‑like aesthetic.  
- **Scroll Performance**: `ScrollView(showsIndicators: false)` ensures clean look while keeping content performant.  
- **Interactivity**: Current file focuses on layout; wire up actions and models as needed (MVVM ready).

---

## Accessibility

- Leverages **Dynamic Type** via system fonts.  
- High‑contrast friendly by using semantic colors (`.primary`, `.secondary`).  
- Recommend adding **labels** for images/icons and **VoiceOver** hints when wiring actions.

---

## Customization

- Replace placeholder texts (e.g., *Jerry*, roles) with model data.  
- Extract reusable components (ProfileHeader, StatCard, ActionBar) into separate Swift files for clarity.  
- Add navigation with `NavigationStack` if you plan multiple screens.

---
