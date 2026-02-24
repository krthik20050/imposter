import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../shared/models/game_model.dart';
import '../../shared/models/player_model.dart';

// Current Game ID State
final gameIdProvider = StateProvider<String?>((ref) => null);

// Game Stream
final gameStreamProvider = StreamProvider.autoDispose.family<GameModel?, String>((ref, gameId) {
  return FirebaseFirestore.instance
      .collection('games')
      .doc(gameId)
      .snapshots()
      .map((doc) => doc.exists ? GameModel.fromFirestore(doc) : null);
});

// Players Stream
final playersStreamProvider = StreamProvider.autoDispose.family<List<PlayerModel>, String>((ref, gameId) {
  return FirebaseFirestore.instance
      .collection('games')
      .doc(gameId)
      .collection('players')
      .snapshots()
      .map((snapshot) => snapshot.docs.map((doc) => PlayerModel.fromFirestore(doc)).toList());
});

// Lobby Controller
class LobbyController extends StateNotifier<AsyncValue<void>> {
  LobbyController() : super(const AsyncValue.data(null));

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> createGame(String hostId, String hostName) async {
    state = const AsyncValue.loading();
    try {
      final gameId = _generateGameId();
      final game = GameModel(
        gameId: gameId,
        hostId: hostId,
        status: 'lobby',
        currentRound: 1,
        settings: {
          'playerCount': 8,
          'imposterCount': 1,
          'roundCount': 5,
          'speakingTime': 30,
          'votingTime': 5,
          'mysteryMode': false,
          'knockoutMode': false,
        },
        createdAt: DateTime.now(),
      );

      await _firestore.collection('games').doc(gameId).set(game.toMap());
      
      final player = PlayerModel(
        playerId: hostId,
        name: hostName,
        score: 0.0,
        isEliminated: false,
        isHost: true,
      );
      
      await _firestore.collection('games').doc(gameId).collection('players').doc(hostId).set(player.toMap());
      
      state = const AsyncValue.data(null);
      return gameId;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> joinGame(String gameId, String playerId, String playerName) async {
    state = const AsyncValue.loading();
    try {
      final doc = await _firestore.collection('games').doc(gameId).get();
      if (!doc.exists) throw Exception('Game not found');

      final player = PlayerModel(
        playerId: playerId,
        name: playerName,
        score: 0.0,
        isEliminated: false,
        isHost: false,
      );

      await _firestore.collection('games').doc(gameId).collection('players').doc(playerId).set(player.toMap());
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> updateSettings(String gameId, Map<String, dynamic> settings) async {
    try {
      await _firestore.collection('games').doc(gameId).update({'settings': settings});
    } catch (e) {
      rethrow;
    }
  }

  String _generateGameId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    return List.generate(6, (index) => chars[DateTime.now().microsecondsSinceEpoch % chars.length]).join();
  }
}

final lobbyControllerProvider = StateNotifierProvider<LobbyController, AsyncValue<void>>((ref) {
  return LobbyController();
});
