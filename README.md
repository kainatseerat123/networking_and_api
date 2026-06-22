# Flutter Internship Task: REST API & Networking 🚀

A clean, scalable Flutter application demonstrating asynchronous REST API fetching, JSON parsing, robust state management, and modern UI design.

Developed as part of the **Flutter Developers Internship - Cycle 2 (Weeks 4 to 6)**.

---

## 📸 App Screenshots

| Home Screen (Users List) | User Profile Screen | Offline / Error Handling |
| :---: | :---: | :---: |
| <img src="screenshots/home.png" width="220"/> | <img src="screenshots/profile.png" width="220"/> | <img src="screenshots/error.png" width="220"/> |

*(Note: Evaluator can click on the images to view them in full resolution)*

---

## ✨ Key Features Implemented

1. **REST API Integration:** Fetches live user data from `JSONPlaceholder` via HTTP GET requests.
2. **Dynamic Avatars (Bonus UX):** Integrated the *RoboHash API* to dynamically generate unique, high-res robot avatars based on user IDs.
3. **Pull-to-Refresh:** Wrapped the user list in a `RefreshIndicator`, allowing users to manually re-fetch data anytime.
4. **Optimized Network Calls:** Safely cached the `Future` inside `initState()` to prevent redundant API triggers on UI rebuilds/scrolling.
5. **Robust Error Handling:** Implemented explicit UI states for:
    * **Active Fetching** (`CircularProgressIndicator`)
    * **Network Disconnection / Wi-Fi Off** (Custom prompt + 'Try Again' CTA)
    * **Server-side 404/500 errors**
6. **Clean Architecture:** Strict adherence to **Separation of Concerns** (Models, Services, and Views).

---

## 📂 Folder Structure

```text
lib/
│
├── models/
│   └── user_model.dart        # JSON Serialization & OOP Getters
├── services/
│   └── api_service.dart       # HTTP GET logic & Exception throwing
├── views/
│   ├── home_screen.dart       # FutureBuilder, ListView & Refresh logic
│   └── profile_screen.dart    # Detailed view with custom info cards
│
└── main.dart                  # App entry point & Theme configuration


🛠️ Tech Stack & Packages Used
Framework: Flutter

Language: Dart

Networking: http: ^1.2.0

External APIs: JSONPlaceholder & RoboHash

🚀 How to Run Locally
Clone the repository:

Bash
git clone [https://github.com/kainatseerat123/networking_and_api.git](https://github.com/kainatseerat123/networking_and_api.git)
Navigate to the project directory:

Bash
cd your-repo-name
Fetch dependencies:

Bash
flutter pub get
Run the app on your connected device or emulator:

Bash
flutter run
Task completed & submitted by [Your Name Here].