# 📊 Expense App

A clean and simple **Flutter Expense Tracker** that allows users to add, view, and delete their daily expenses with local storage and a weekly bar chart visualization.

---

## 📌 Project Overview
**Expense App** helps users track their spending in an intuitive and minimal interface.  
The app stores all data locally using **Hive**, manages app state with **Provider**, and visualizes weekly totals using **fl_chart**.

---

## 🛠️ Tech Stack
- 🟦 **Flutter / Dart**
- 🐝 **Hive** & **hive_flutter** — Offline, Local Storage
- 🔧 **Provider** — State Management
- 📊 **fl_chart** — Weekly Bar Charts
- 🧼 **flutter_slidable** — Swipe to Delete
- 🎨 **flutter_launcher_icons** — App Icon Generator

---

## 🏛️ Architecture
The project follows a simple, clean structure separating **UI**, **State**, **Storage**, and **Models**:

- **UI Screens**
  - `home_screen.dart` — Main screen (list + input dialog + chart)

- **State Management**
  - `expense_data.dart` — Add, delete, calculate totals, prepare weekly chart data

- **Local Database**
  - `hive_database.dart` — Saving & loading data from `expense_database`

- **Models**
  - `expense_item.dart` — Expense model
  - `bar_data.dart` & `individual_bar.dart` — Chart data structures

- **Widgets**
  - `expense_tile.dart` — Expense list item
  - `expense_summary.dart` — Weekly summary section
  - `my_bar_graph.dart` — Bar chart builder

---

## ✨ Features
- ➕ Add expenses with name & amount  
- 🗂️ Persistent local storage via Hive  
- 🧹 Swipe-to-delete using Slidable  
- 📅 Auto-calculated weekly spending  
- 📊 Beautiful bar chart visualization  
- ⚡ Fast, responsive, and lightweight  

---

## 🖼️ Screenshots

![app_view1](assets/view1.png)

![app_view2](assets/view2.png)

---

## 📦 Download APK  

You can download the latest version of the **Expense App** APK directly from Google Drive:  

👉 [**Download Expense App (APK)**](https://drive.google.com/file/d/1DkIdrW6frQ9ZmYST7HRTwreL_VCmC_e_/view?usp=sharing)  

---

## 🌐 Social Links

- 👨‍💻 Developer: [ِAhmed Meqdad]
- 📧 Email: [ahmd2002mqdad@gamil.com]
- 💼 LinkedIn: [linkedin.com/in/ahmed-meqdad](https://www.linkedin.com/in/ahmedmeqdad0)