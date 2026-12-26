
# 🧪 Rick & Morty Flutter App (BLoC / Cubit)


<p align="center">
  <img src="assets/images/cover.png" width="800"/>
</p>



A complete Flutter learning project...

A complete **Flutter learning project** that demonstrates how to build a **scalable application** using **Cubit**, Clean Architecture, and a real API.

This project walks through the full journey of building a Flutter app — from state management basics to advanced UI and performance techniques — using the **Rick & Morty API**.
<p align="center">
  <img src="assets/images/rick&morty.jpeg" width="600"/>
</p>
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

* **BlocProvider** → Creates the Cubit and provides it to the screen
* **BlocBuilder** → Rebuilds the UI when the state changes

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

The **Repository** sits between the API service and the Cubit. A failed request
is not swallowed: the Cubit turns it into an error state with a **Retry** button.

States: Initial, Loading, Loaded, Error.

Characters load page by page as you scroll.

---

## 🔍 Search Feature

Search runs on the API (`?name=`), so it covers **all** characters and ignores
letter case. Typing is debounced to avoid a request per keystroke.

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

* Layered architecture and state-driven UI
* No direct API calls in the UI
* Unit and widget tests, run by GitHub Actions

---

## 🛠️ Technologies

* Flutter & Dart
* flutter_bloc
* Dio
* flutter_offline

---

## ▶️ Getting Started

```bash
git clone https://github.com/SamerZaina/rick_-_morty.git
cd rick_-_morty
flutter pub get
flutter run
flutter test
```

---

## 🎯 Final Takeaways

* Use **Cubit** for simplicity and speed
* Use **BLoC** for complex workflows
* Always separate **UI and logic**
* Keep data flow **predictable**
* Build apps with **scalability in mind**

---

## 📖 Full Course & Detailed Explanation

For a complete step-by-step explanation of this project (from basics to advanced concepts), check the full guide:

🔗 https://hackmd.io/@wpo3bmzzTHevehZ2sWivjw/categories/bloc-flutter?utm_source=overview&utm_medium=team-switcher

The series notes compare against the original code, available on the [`original-series-code`](https://github.com/SamerZaina/rick_-_morty/tree/original-series-code) branch.

---
## ✍️ Author

**Samer Alaa Abu Zaina** - 
Computer Engineer | Flutter Developer

---

## ⭐ Support

If you found this project helpful, consider giving it a ⭐ on GitHub! 
