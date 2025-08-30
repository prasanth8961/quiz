import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketProvider extends ChangeNotifier {
  late IO.Socket socket;

  String? currentQuizId;
  List<Map<String, dynamic>> players = [];
  List<Map<String, dynamic>> leaderboard = [];

  bool isConnected = false;

  void connect(String baseUrl) {
    socket = IO.io(
      baseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .build(),
    );

    socket.connect();

    socket.onConnect((_) {
      isConnected = true;
      print('Socket connected: ${socket.id}');
      notifyListeners();
    });

    socket.onDisconnect((_) {
      isConnected = false;
      print('Socket disconnected');
      notifyListeners();
    });

    // Listen to updates from backend
    socket.on('playersUpdated', (data) {
      players = List<Map<String, dynamic>>.from(data);
      notifyListeners();
    });

    socket.on('leaderboardUpdated', (data) {
      leaderboard = List<Map<String, dynamic>>.from(data);
      notifyListeners();
    });
  }

  // --------------------------
  // JOIN ROOM
  // --------------------------
  void joinRoom(String playerId, String quizId) {
    currentQuizId = quizId;
    socket.emit('joinRoom', {'playerId': playerId, 'quizId': quizId});
    getLeaderboard(quizId);
  }

  // --------------------------
  // GET PLAYERS EXPLICITLY
  // --------------------------
  void getPlayers(String quizId) {
    socket.emit('getPlayers', quizId);
  }

  // --------------------------
  // GET LEADERBOARD
  // --------------------------
  void getLeaderboard(String quizId) {
    socket.emit('getLeaderboard', quizId);
  }

  // --------------------------
  // UPDATE PLAYER SCORE
  // --------------------------
  void updateScore(String quizId, String playerId, int points) {
    socket.emit('updateScore', {
      'quizId': quizId,
      'playerId': playerId,
      'points': points,
    });
  }

  // --------------------------
  // LEAVE ROOM
  // --------------------------
  void leaveRoom(String playerId, String quizId) {
    socket.emit('leaveRoom', {'playerId': playerId, 'quizId': quizId});
    currentQuizId = null;
    players = [];
    leaderboard = [];
    notifyListeners();
  }

  void incrementScore(String playerId, int points) {
    final playerIndex = leaderboard.indexWhere(
      (p) => p['playerId'] == playerId,
    );

    if (playerIndex != -1) {
      leaderboard[playerIndex]['score'] += points;
    } else {
      leaderboard.add({'playerId': playerId, 'score': points});
    }

    leaderboard.sort(
      (a, b) => (b['score'] as int).compareTo(a['score'] as int),
    );

    notifyListeners();
  }

  void disconnect() {
    socket.disconnect();
  }
}
