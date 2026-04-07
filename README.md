
# 🧪 Rick & Morty Flutter App (BLoC / Cubit)


<p align="center">
  <img src="assets/images/cover.png" width="800"/>
</p>

<p align="center">
  <img src="assets/images/rick&morty.jpeg" width="600"/>
</p>

A complete Flutter learning project...

A complete **Flutter learning project** that demonstrates how to build a **scalable and production-ready application** using **BLoC/Cubit**, Clean Architecture, and a real API.

This project walks through the full journey of building a Flutter app — from state management basics to advanced UI and performance techniques — using the **Rick & Morty API**.

---

## 🚀 Overview

The goal of this project is to clearly show how to:

* Separate **UI from business logic**
* Manage state using **Cubit and BLoC**
* Build a **clean architecture structure**
* Handle API data efficiently
* Create **responsive and dynamic UI**
* Implement **real-time search**
* Build **advanced UI screens using Slivers**

---

## 🧠 Core Idea

> UI should never contain business logic.
> It only reacts to **state changes**.

All logic is handled inside **Cubit**, while UI listens and rebuilds accordingly.

---

## 🔁 Application Flow

```
UI → Cubit → Repository → API
API → Repository → Cubit → State → UI
```

The flow is **predictable, clean, and maintainable**, which is the main advantage of using BLoC/Cubit.

---

## 🏗️ Architecture

The project follows a **layered (Clean Architecture) structure**:

```
lib/
│
├── business_logic/
├── data/
├── presentation/
├── constant/
├── app_router.dart
└── main.dart
```

* **Presentation Layer** → UI (Screens & Widgets)
* **Business Logic Layer** → Cubit / States
* **Data Layer** → API, Models, Repository

Each layer has a **single responsibility**, making the project scalable and easy to maintain.

---

## ⚙️ State Management

This project uses **Cubit (from flutter_bloc)**.

Cubit is a simplified version of BLoC:

* No events
* Direct method calls
* Less boilerplate
* Faster development

Example flow:

```
User Action → Cubit Method → Emit State → UI Rebuild
```

---

## 🧩 Key Components Used

* **BlocProvider** → Provides Cubit to widget tree
* **BlocBuilder** → Rebuilds UI when state changes
* **BlocListener** → Handles side effects (navigation, dialogs)
* **BlocConsumer** → Combines builder + listener

Important concept:

If you navigate to another screen and need the same Cubit instance, use:

```dart
BlocProvider.value(
  value: context.read<CharactersCubit>(),
  child: NewScreen(),
)
```

This ensures:

* ✅ State is preserved
* ❌ No new instance is created

---

## 🌐 API Integration

The app uses the **Rick & Morty API**, which provides:

* Characters
* Images
* Status (Alive/Dead)
* Species
* Locations

Why this API?

* Free and public
* Real-world structure
* Perfect for practicing API + state management

---

## 🔄 Data Handling

The **Repository** acts as a bridge between API and Cubit:

* Fetches data from API
* Converts it into models
* Returns clean data

Cubit then:

* Processes the data
* Handles errors
* Emits states

States used:

* Initial
* Loaded (success)
* Error

---

## 🎨 UI Behavior

The UI is fully **state-driven**:

* Shows loading indicator while fetching data
* Displays characters when loaded
* Shows error message when something fails

UI never fetches data directly — it only listens to Cubit.

---

## 🔍 Search Feature

The search feature is implemented **inside the UI layer**.

Why?

* Data is already loaded
* No need for extra API calls
* Faster performance

Behavior:

* Real-time filtering while typing
* Case-insensitive search
* Dynamic UI updates

Example logic:

```dart
character.name!
  .toLowerCase()
  .contains(searchText.toLowerCase())
```

---

## 🧩 Advanced UI (Details Screen)

The details screen is built using **modern Flutter UI techniques**:

* `CustomScrollView`
* `SliverAppBar`
* `SliverList`
* `Hero Animation`

This provides:

* Smooth scrolling
* Flexible layouts
* Professional animations

Navigation is done using **Named Routes**, and data is passed directly between screens (no extra API calls).

---

## 🔥 Best Practices Applied

* Clean Architecture separation
* State-driven UI
* Reusable widgets
* Proper BlocProvider placement
* Efficient UI rebuilds
* Error handling in Cubit
* No direct API calls in UI

---

## 🛠️ Technologies

* Flutter
* Dart
* flutter_bloc
* Dio
* Equatable

---

## ▶️ Getting Started

```bash
git clone https://github.com/SamerZaina/your-repo.git
cd your-repo
flutter pub get
flutter run
```

---

## 🎯 Final Takeaways

* Use **Cubit** for simplicity and speed
* Use **BLoC** for complex workflows
* Always separate **UI and logic**
* Keep data flow **predictable**
* Build apps with **scalability in mind**

---

## ✍️ Author

**Samer Alaa Abu Zaina**
Computer Engineer | Flutter Developer

🔗 GitHub:
[https://github.com/SamerZaina](https://github.com/SamerZaina)

---

## 📖 Full Course & Detailed Explanation

For a complete step-by-step explanation of this project (from basics to advanced concepts), check the full guide:

🔗 https://hackmd.io/@wpo3bmzzTHevehZ2sWivjw/categories/bloc-flutter?utm_source=overview&utm_medium=team-switcher

---

## ⭐ Support

If you found this project helpful, consider giving it a ⭐ on GitHub! 
