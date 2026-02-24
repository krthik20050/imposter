import 'package:cloud_firestore/cloud_firestore.dart';
import '../../shared/models/room_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<GameRoom?> streamRoom(String code) {
    return _firestore
        .collection('rooms')
        .doc(code)
        .snapshots()
        .map((doc) => doc.exists ? GameRoom.fromMap(doc.data()!) : null);
  }

  Future<void> createRoom(GameRoom room) async {
    await _firestore.collection('rooms').doc(room.code).set(room.toMap());
  }

  Future<void> updateRoom(GameRoom room) async {
    await _firestore.collection('rooms').doc(room.code).update(room.toMap());
  }

  Future<void> joinRoom(String code, Player player) async {
    final doc = await _firestore.collection('rooms').doc(code).get();
    if (doc.exists) {
      final room = GameRoom.fromMap(doc.data()!);
      final updatedPlayers = List<Player>.from(room.players)..add(player);
      await _firestore.collection('rooms').doc(code).update({
        'players': updatedPlayers.map((p) => p.toMap()).toList(),
      });
    }
  }
}
