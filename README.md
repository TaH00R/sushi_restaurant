# Sushi Man – Sushi Restaurant App

A clean, cute, and beginner‑friendly **Flutter sushi restaurant app** built to practice **state management using Provider**. The app simulates a simple food ordering flow: browse menu items, view details, add items to cart, and manage your order.

This project focuses on **UI + Provider fundamentals**, not backend or authentication.

---

##  Features

*  **Startup / Onboarding Screen**
*  **Home Page with Food Menu & Promotions**
*  **Search Bar for Menu Items**
*  **Product Details Page** (ratings, description, price)
*  **Cart Management** (add & remove items)
*  **Ratings Display**
*  Clean, minimal UI with cute food illustrations
*  State handled using **Provider**

---

## App Screens

<div align="center">
<table>
  <tr>
    <td align="center">
      <img src="demos/Homepage.png" width="200px" /><br>
      Homepage
    </td>
    <td align="center">
      <img src="demos/Startup.png" width="200px" /><br>
      Startup
    </td>
    <td align="center">
      <img src="demos/Product_details.png" width="200px" /><br>
      Product Details
    </td>
    <td align="center">
      <img src="demos/Cart.png" width="200px" /><br>
      Cart
    </td>
  </tr>
</table>
</div>


---

## Tech Stack

* **Flutter**
* **Dart**
* **Provider** (State Management)
* **Google Fonts**

---

## Project Structure (Simplified)

```
lib/
 ├── models/        # Food & cart models
 ├── providers/     # Cart / menu state
 ├── pages/         # Screens (home, details, cart)
 ├── widgets/       # Reusable UI components
 └── main.dart
```

---

##  Getting Started

1. Clone the repo

   ```bash
   git clone https://github.com/your-username/sushi-man-app.git
   ```

2. Install dependencies

   ```bash
   flutter pub get
   ```

3. Run the app

   ```bash
   flutter run
   ```

---

##  Notes

* This app does **not** use Firebase or any backend
* Data is stored locally using Dart models
* Designed mainly for **learning Provider**, not production

---

## Future Improvements

* Quantity increment/decrement in cart
* Total price calculation
* Favorites feature
* Animations (Hero / Lottie)
* Backend integration (Firebase / Node.js)
* Payment flow (mocked)

---

## Credits

* UI inspired by modern food delivery apps
* Illustrations used for educational/demo purposes

---

##  Author

Built by **TaHooR**

---

### ⭐ If this helped you learn Provider, drop a star!
