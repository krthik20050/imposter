import 'package:flutter/foundation.dart';

enum GameStatus { lobby, revealing, discussing, voting, results }

@immutable
class Player {
  final String id;
  final String name;
  final bool isHost;
  final bool isReady;
  final String role; // 'innocent' or 'imposter'

  const Player({
    required this.id,
    required this.name,
    this.isHost = false,
    this.isReady = false,
    this.role = 'innocent',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'isHost': isHost,
      'isReady': isReady,
      'role': role,
    };
  }

  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      isHost: map['isHost'] ?? false,
      isReady: map['isReady'] ?? false,
      role: map['role'] ?? 'innocent',
    );
  }

  Player copyWith({
    String? name,
    bool? isHost,
    bool? isReady,
    String? role,
  }) {
    return Player(
      id: id,
      name: name ?? this.name,
      isHost: isHost ?? this.isHost,
      isReady: isReady ?? this.isReady,
      role: role ?? this.role,
    );
  }
}

@immutable
class GameRoom {
  final String code;
  final String hostId;
  final List<Player> players;
  final GameStatus status;
  final String? secretWord;

  const GameRoom({
    required this.code,
    required this.hostId,
    required this.players,
    this.status = GameStatus.lobby,
    this.secretWord,
  });

  Map<String, dynamic> toMap() {
    return {
      'code': code,
      'hostId': hostId,
      'players': players.map((p) => p.toMap()).toList(),
      'status': status.name,
      'secretWord': secretWord,
    };
  }

  factory GameRoom.fromMap(Map<String, dynamic> map) {
    return GameRoom(
      code: map['code'] ?? '',
      hostId: map['hostId'] ?? '',
      players: (map['players'] as List? ?? [])
          .map((p) => Player.fromMap(Map<String, dynamic>.from(p)))
          .toList(),
      status: GameStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => GameStatus.lobby,
      ),
      secretWord: map['secretWord'],
    );
  }
}
