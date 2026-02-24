import 'package:cloud_firestore/cloud_firestore.dart';

class RoundModel {
  final String roundId;
  final String word;
  final List<String> imposters;
  final bool isMysteryRound;
  final String firstSpeaker;
  final String status;
  final Map<String, String> votes;

  RoundModel({
    required this.roundId,
    required this.word,
    required this.imposters,
    required this.isMysteryRound,
    required this.firstSpeaker,
    required this.status,
    required this.votes,
  });

  factory RoundModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return RoundModel(
      roundId: doc.id,
      word: data['word'] ?? '',
      imposters: List<String>.from(data['imposters'] ?? []),
      isMysteryRound: data['isMysteryRound'] ?? false,
      firstSpeaker: data['firstSpeaker'] ?? '',
      status: data['status'] ?? 'reveal',
      votes: Map<String, String>.from(data['votes'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'word': word,
      'imposters': imposters,
      'isMysteryRound': isMysteryRound,
      'firstSpeaker': firstSpeaker,
      'status': status,
      'votes': votes,
    };
  }

  RoundModel copyWith({
    String? roundId,
    String? word,
    List<String>? imposters,
    bool? isMysteryRound,
    String? firstSpeaker,
    String? status,
    Map<String, String>? votes,
  }) {
    return RoundModel(
      roundId: roundId ?? this.roundId,
      word: word ?? this.word,
      imposters: imposters ?? this.imposters,
      isMysteryRound: isMysteryRound ?? this.isMysteryRound,
      firstSpeaker: firstSpeaker ?? this.firstSpeaker,
      status: status ?? this.status,
      votes: votes ?? this.votes,
    );
  }
}
