# Aaradhana Client Mobile Application (Flutter)

A Flutter-based application for the **Aaradhana** platform, allowing devotees to book temple Abhishekams, manage devotee details, toggle flat-fee prasadam delivery, generate entry e-tickets, and track shipment status.

---

## 🚀 Completed Features

* **Booking Review & Checkout**: A premium visual checkout review screen that displays the booked ritual, collects devotee details (Name, Nakshatra, Gothram), computes platform fees/GST, and provides an inline address form that expands dynamically when Prasadam delivery is opted in.
* **Official E-Ticket**: Generates transaction records containing receipt details and a mock entrance QR code for rapid validation at the temple.
* **My Bookings Log**: A list layout of past bookings with colored status badges (Confirmed, Pending) and pull-to-refresh list sync.
* **Prasadam Tracking Timeline**: Connects to the Shiprocket mock aggregator to track orders (Pending -> Packed -> Dispatched -> Transit -> Delivered). Includes an interactive status simulator bar at the bottom allowing you to test state transitions live on the database.

---

## 🛠️ Setup & Running

1. **Get Dependencies**:
   ```bash
   flutter pub get
   ```
2. **Configuration**:
   The API base URL is declared in `lib/features/booking/services/booking_service.dart`. By default, it points to:
   * Local host: `http://localhost:8081/api`
   * Android Emulator: `http://10.0.2.2:8081/api`
   
   Ensure that your Go Fiber backend server is active and running on port `8081`.

3. **Run App**:
   ```bash
   flutter run
   ```

---

## 📁 Directory Structure

```text
client/lib/
├── features/
│   ├── booking/
│   │   ├── models/
│   │   │   └── booking_model.dart
│   │   ├── services/
│   │   │   └── booking_service.dart
│   │   └── presentation/
│   │       └── screens/
│   │           ├── booking_review_screen.dart
│   │           ├── booking_success_screen.dart
│   │           └── booking_history_screen.dart
│   └── prasadam/
│       ├── models/
│       │   └── prasadam_order_model.dart
│       ├── services/
│       │   └── prasadam_service.dart
│       └── presentation/
│           └── screens/
│               └── tracking_screen.dart
└── main.dart (App Routing & Visual Theme)
```
