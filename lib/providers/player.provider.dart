import 'package:flutter/foundation.dart';
import 'package:quiz/core/constants/host.dart';
import 'package:quiz/core/services/api_service.dart';
import 'package:quiz/core/services/http_service.dart';
import 'package:quiz/core/services/storage_service.dart';
import 'package:quiz/models/player.model.dart';

class PlayerProvider extends ChangeNotifier {
  final HttpHandler _http = HttpHandler(baseUrl);
  final StorageHandler _storage = StorageHandler();
  Player? _player;
  bool _isAnonymous = true;

  Player? get player => _player;
  bool get isAnonymous => _isAnonymous;

  Future<void> createNewPlayer() async {
    final response = await _http.post(ApiService.createNewPlayer);

    _player = Player.fromJson(response);
    await _storage.setJson("player", _player!.toJson());
    notifyListeners();
  }

  Future<void> loadPlayerFromLocal() async {
    final data = await _storage.getJson("player");
    if (data != null) {
      _player = Player.fromJson(data);
      notifyListeners();
    }
  }

  Future<void> clearPlayer() async {
    await _storage.remove("player");
    _player = null;
    notifyListeners();
  }

  void incrementScore() {
    if (_player != null) {
      _player!.totalScore += 1;
      notifyListeners();
    }
  }

  void clearScore() {
    if (_player != null) {
      _player!.totalScore = 0;
      notifyListeners();
    }
  }

  void setPlayerType(bool isAnonymous) {
    _isAnonymous = isAnonymous;
    notifyListeners();
  }
}
