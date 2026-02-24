import 'package:cloud_firestore/cloud_firestore.dart';

class PlayerModel {
  final String playerId;
  final String name;
  final double score;
  final bool isEliminated;
  final bool isHost;

  PlayerModel({
    required this.playerId,
    required this.name,
    required this.score,
    required this.isEliminated,
    required this.isHost,
  });

  factory PlayerModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return PlayerModel(
      playerId: doc.id,
      name: data['name'] ?? '',
      score: (data['score'] ?? 0.0).toDouble(),
      isEliminated: data['isEliminated'] ?? false,
      isHost: data['isHost'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'score': score,
      'isEliminated': isEliminated,
      'isHost': isHost,
    };
  }

  PlayerModel copyWith({
    String? playerId,
    String? name,
    double? score,
    bool? isEliminated,
    bool? isHost,
  }) {
    return PlayerModel(
      playerId: playerId ?? this.playerId,
      name: name ?? this.name,
      score: score ?? this.score,
      isEliminated: isEliminated ?? this.isEliminated,
      isHost: isHost ?? this.isHost,
    );
  }
}
