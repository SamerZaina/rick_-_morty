

# 🧪 Rick & Morty Flutter App (BLoC / Cubit)

![Cover](assets/images/rick\&morty.jpeg)

A small learning project built with **Flutter** to demonstrate **state management using BLoC and Cubit**, integrated with the **Rick & Morty API**.

---

## 🚀 Overview

This project is designed to help you understand how to build **scalable and maintainable Flutter applications** using:

* 🧠 **BLoC (Business Logic Component)**
* ⚡ **Cubit (Simplified BLoC)**
* 🏗️ **Clean Architecture (Layered Structure)**
* 🌐 API integration using Rick & Morty API

---

## 🎯 Goals

* Separate **UI from business logic**
* Learn **state management best practices**
* Understand **data flow between layers**
* Apply **real-world architecture in Flutter**

---

## 📚 What You Will Learn

* What **BLoC** is and why it’s used
* Difference between **BLoC and Cubit**
* When to use each approach
* How to structure a Flutter project professionally
* How data flows from API → UI

---

## 🧠 BLoC vs Cubit

| Feature    | BLoC          | Cubit          |
| ---------- | ------------- | -------------- |
| Input      | Events        | Direct methods |
| Complexity | High          | Low            |
| Use Case   | Complex logic | Simple state   |
| Flow       | Event → State | Method → State |

### 🔄 Flow Comparison

**BLoC Flow**

```
User Action → Event → Bloc → State → UI
```

**Cubit Flow**

```
User Action → Method → Cubit → State → UI
```

---

## 🏗️ Project Structure

```
lib/
│
├── presentation/
│   ├── screens/
│   └── widgets/
│
├── business_logic/
│   ├── bloc/
│   └── cubit/
│
├── data/
│   ├── models/
│   ├── repository/
│   └── services/
```

---

## 🔍 Architecture Layers

### 🟦 Presentation Layer (UI)

* Screens & widgets
* Handles user interaction
* Listens to state changes

❌ No business logic
❌ No direct API calls

---

### 🟨 Business Logic Layer (Bloc / Cubit)

* Contains:

  * Bloc / Cubit classes
  * States
  * Events (for Bloc)

🎯 Responsibilities:

* Handle logic
* Manage state
* Communicate with repository

---

### 🟩 Data Layer

#### 📦 Models

* Convert JSON → Dart objects

#### 🔗 Repository

* Acts as middle layer
* Decides data source (API, cache, etc.)

#### 🌐 API Services

* Handles HTTP requests

---

## 🔄 Data Flow

```
UI → Event → Bloc → Repository → API  
API → Repository → Bloc → State → UI
```

### 📌 Step-by-Step

1. User interacts with UI
2. Event/Method sent to Bloc/Cubit
3. Bloc calls Repository
4. Repository fetches data from API
5. Data returns to Bloc
6. Bloc emits new State
7. UI rebuilds

---

## 🌐 API Used

* Rick & Morty API
* Provides character data, episodes, and more

---

## 🛠️ Technologies

* Flutter
* Dart
* flutter_bloc
* HTTP / Dio (depending on your implementation)

---

## ▶️ Getting Started

```bash
git clone https://github.com/SamerZaina/your-repo.git
cd your-repo
flutter pub get
flutter run
```

---

## 💡 Key Concepts

* **Separation of Concerns**
* **Predictable State Management**
* **Scalable Architecture**
* **Reusable Components**

---

## 🔥 Summary

* BLoC helps build **large, scalable apps**
* Cubit is perfect for **simple features**
* Clean Architecture ensures **organized code**
* Data flow is **structured and predictable**

---

## ✍️ Author

**Samer Alaa Abu Zaina**
Computer Engineering | Flutter Developer

🔗 GitHub:
[https://github.com/SamerZaina](https://github.com/SamerZaina)

