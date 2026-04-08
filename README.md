# The Spice & Stone - Premium Sri Lankan E-commerce

Welcome to the **Spice & Stone** mobile application project. This repository contains a high-end, editorial-style Flutter application designed to provide a sensory journey through Sri Lankan cuisine.

## 🚀 Project Overview

This project was built from scratch by **Antigravity**, an AI coding assistant from Google DeepMind, working in pair-programming with the user. The goal was to translate a high-fidelity visual design into a functional, production-ready Flutter prototype.

### Design Vision
- **Aesthetic**: Sensory, Dark, Editorial, Premium.
- **Palette**: Body (#1b1c1c), Primary (#870500), Surface (#FBF9F8).
- **Typography**: Noto Serif for headlines, Plus Jakarta Sans for UI/label text.

---

## 🛠️ Actions Taken by Antigravity

Antigravity executed a multi-phase implementation strategy, documented through various plans and walkthroughs:

### Phase 1: Environment & Foundational Setup
- **Flutter SDK Installation**: Manually installed and configured the Flutter SDK locally to ensure a stable build environment.
- **Project Scaffolding**: Created the `spice_and_stone` Flutter project with a clean architecture.
- **Dependency Management**: Added key packages like `google_fonts` to match the precision typography requirements.
- **AI Asset Generation**: Generated high-quality, custom food photography (Signature Black Pork Curry, Jaffna Crab Feast, etc.) using AI tools to replace design placeholders.

### Phase 2: Design-to-Code Implementation
- **Theme Engineering**: Built a centralized `theme.dart` representing the "Sensory Archive" design tokens.
- **UI Architecture**:
  - **HomeScreen**: Implemented the premium grid and carousel layouts, including a glassmorphic floating bottom navigation.
  - **DetailScreen**: Created a full-bleed, hero-animated detail view with interactive ingredient chips and quantity selectors.
  - **Reservation Screen**: Built a custom form-based reservation system.

### Phase 3: Functional Logic & State Management
- **Data Modeling**: Defined the `Dish` and `CartItem` models to separate data from UI logic.
- **In-Memory State management**: Implemented a global `CartController` using `ValueNotifier` to track shopping cart items and calculate totals (Subtotal, Delivery, Tax) in real-time.
- **Checkout Flow**: Developed a `CheckoutSuccessScreen` featuring elastic scale and opacity animations to provide a premium "order confirmed" experience.

### Phase 4: Git Integration & Version Control
- **Repository Initialization**: Configured the project for Git, including a meticulous `.gitignore` to protect SDKs and build secrets.
- **GitHub Connection**: Connected and pushed the entire development history to [https://github.com/chrisMper/stitch_test.git](https://github.com/chrisMper/stitch_test.git).

---

## 📱 Features

- **Dynamic Cart**: Add/Remove items, adjust quantities, and see total variations instantly.
- **Hero Animations**: Seamless visual transitions between list views and detail screens.
- **Responsive Layout**: Designed for a premium mobile experience with modern UI/UX patterns.
- **Custom Assets**: All food imagery is generated specifically for this project's aesthetic.

---

## 🏃 Getting Started

### Prerequisites
- The local Flutter SDK is located at `../flutter_sdk/bin/flutter.bat` (relative to the spice_and_stone folder).

### Run Locally
```powershell
cd spice_and_stone
& "..\..\flutter_sdk\bin\flutter.bat" run -d chrome
```

## 📄 Documentation
- [Implementation Plan](file:///C:/Users/chris/.gemini/antigravity/brain/8aa1c4bd-430f-4d88-83f6-c40b2f9af98f/implementation_plan.md)
- [Walkthrough](file:///C:/Users/chris/.gemini/antigravity/brain/8aa1c4bd-430f-4d88-83f6-c40b2f9af98f/walkthrough.md)
- [Design Spec](file:///d:/stitch%20test/stitch/DESIGN.md)
