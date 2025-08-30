# 🎯 Quiz Arena - Flutter App

A modern and interactive **Flutter-based quiz application** that allows users to **create quizzes, join with a room key, play in real-time, and view leaderboards**.  
This project is the **frontend** companion to the Quiz Backend, built with **Flutter + Provider (State Management)** and **Named Routes** for clean navigation.

---

## 📱 Screens

| Home | Create Quiz | Join Quiz |
|------|-------------|-----------|
| ![Home](assets/screens/home.jpg) | ![Create Quiz](assets/screens/create_quiz.jpg) | ![Join Quiz](assets/screens/join_quiz.jpg) |

| Lobby | Quiz | Leaderboard |
|-------|------|-------------|
| ![Lobby](assets/screens/lobby.jpg) | ![Quiz](assets/screens/quiz.jpg) | ![Leaderboard](assets/screens/leaderboard.jpg) |

---

## 🚀 Features

- 🏠 **Home Screen** – Entry point to create or join a quiz  
- ✨ **Quiz Creation** – Create a new quiz session with a unique room key  
- 🔑 **Join Quiz** – Enter room key to join existing quiz  
- 💬 **Lobby Screen** – Wait for players before starting  
- 📝 **Quiz Screen** – Real-time question answering  
- 🏆 **Leaderboard** – Track and display player scores  

---

## 🛠️ Tech Stack

- **Flutter** (3.x)  
- **Provider** – State Management  
- **Named Routes** – Navigation  
- **Dart** – Core language  

---

## 📂 Folder Structure

```
lib/
 ┣ core/
 ┃ ┣ constants/
 ┃ ┣ services/
 ┣ providers/
 ┣ screens/
 ┃ ┣ home/
 ┃ ┣ leaderboard/
 ┃ ┣ quiz/
 ┃ ┃  ┣ create/
 ┃ ┣  ┣ join/
 ┃ ┗ leaderboard/
 ┗ app.dart
 ┗ main.dart
```

---

## ⚡ Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>=3.0.0)  
- Dart >=2.17  
- A running [Quiz Backend](../backend/README.md)  

### Installation
```bash
# Clone the repository
git clone https://github.com/prasanth8961/quiz.git

# Navigate to project directory
cd quiz

# Get dependencies
flutter pub get

# Run the app
flutter run
```

---

---

## 🤝 Contributing

Contributions are welcome! Please fork the repo and submit a PR.  

---

## 📜 License

This project is licensed under the MIT License – see the [LICENSE](LICENSE) file for details.  

---

## 🔗 Quiz backend

- [Quiz Backend (NestJS + MySQL)](https://github.com/prasanth8961/quiz_backend.git)  

---
