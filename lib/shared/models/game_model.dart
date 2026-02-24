import 'package:cloud_firestore/cloud_firestore.dart';

class GameModel {
  final String gameId;
  final String hostId;
  final String status;
  final int currentRound;
  final Map<String, dynamic> settings;
  final DateTime createdAt;

  GameModel({
    required this.gameId,
    required this.hostId,
    required this.status,
    required this.currentRound,
    required this.settings,
    required this.createdAt,
  });

  factory GameModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return GameModel(
      gameId: doc.id,
      hostId: data['hostId'] ?? '',
      status: data['status'] ?? 'lobby',
      currentRound: data['currentRound'] ?? 1,
      settings: Map<String, dynamic>.from(data['settings'] ?? {}),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'hostId': hostId,
      'status': status,
      'currentRound': currentRound,
      'settings': settings,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  GameModel copyWith({
    String? gameId,
    String? hostId,
    String? status,
    int? currentRound,
    Map<String, dynamic>? settings,
    DateTime? createdAt,
  }) {
    return GameModel(
      gameId: gameId ?? this.gameId,
      hostId: hostId ?? this.hostId,
      status: status ?? this.status,
      currentRound: currentRound ?? this.currentRound,
      settings: settings ?? this.settings,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
