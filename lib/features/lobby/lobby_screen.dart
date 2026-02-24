import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/models/game_model.dart';
import '../../shared/widgets/player_card.dart';
import 'lobby_provider.dart';
import 'settings_sheet.dart';

class LobbyScreen extends ConsumerStatefulWidget {
  final bool isHost;
  final String? gameId;

  const LobbyScreen({
    super.key,
    required this.isHost,
    this.gameId,
  });

  @override
  ConsumerState<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends ConsumerState<LobbyScreen> {
  final TextEditingController _codeController = TextEditingController();
  final String _userId = DateTime.now().millisecondsSinceEpoch.toString(); // Mock UID
  final String _userName = "Player";

  @override
  void initState() {
    super.initState();
    if (widget.isHost && widget.gameId == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _createGame();
      });
    }
  }

  Future<void> _createGame() async {
    final gameId = await ref.read(lobbyControllerProvider.notifier).createGame(_userId, _userName);
    ref.read(gameIdProvider.notifier).state = gameId;
  }

  @override
  Widget build(BuildContext context) {
    final gameId = ref.watch(gameIdProvider) ?? widget.gameId;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Game Lobby'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          if (widget.isHost && gameId != null)
            IconButton(
              icon: const Icon(Icons.settings),
              onPressed: () => _showSettings(gameId),
            ),
        ],
      ),
      body: gameId == null && widget.isHost
          ? const Center(child: CircularProgressIndicator(color: AppColors.purple))
          : gameId == null && !widget.isHost
              ? _buildJoinView()
              : _buildLobbyView(gameId!),
    );
  }

  Widget _buildJoinView() {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: _codeController,
            maxLength: 6,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 32, letterSpacing: 8),
            decoration: const InputDecoration(
              hintText: 'CODE',
              hintStyle: TextStyle(color: AppColors.textSecondary),
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.border)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.purple)),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () async {
              if (_codeController.text.length == 6) {
                await ref.read(lobbyControllerProvider.notifier).joinGame(
                  _codeController.text.toUpperCase(),
                  _userId,
                  _userName,
                );
                ref.read(gameIdProvider.notifier).state = _codeController.text.toUpperCase();
              }
            },
            child: const Text('JOIN'),
          ),
        ],
      ),
    );
  }

  Widget _buildLobbyView(String gameId) {
    final playersAsync = ref.watch(playersStreamProvider(gameId));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          if (widget.isHost) ...[
            Center(
              child: QrImageView(
                data: gameId,
                version: QrVersions.auto,
                size: 150.0,
                eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Colors.white),
                dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Share code:', style: TextStyle(color: AppColors.textSecondary)),
            Text(gameId, style: const TextStyle(color: AppColors.purple, fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 4)),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () {
                Share.share('Join my Impostra game! Code: $gameId');
              },
              icon: const Icon(Icons.share, color: AppColors.purple),
              label: const Text('SHARE', style: TextStyle(color: AppColors.purple)),
            ),
          ] else ...[
            const SizedBox(height: 32),
            const Center(
              child: Text(
                'Waiting for host...',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 18),
              ),
            ),
            const SizedBox(height: 32),
          ],
          
          const SizedBox(height: 16),
          Expanded(
            child: playersAsync.when(
              data: (players) => ListView.builder(
                itemCount: players.length,
                itemBuilder: (context, index) {
                  final player = players[index];
                  return PlayerCard(
                    name: player.name,
                    score: player.score,
                    isHost: player.isHost,
                    isEliminated: player.isEliminated,
                    isMe: player.playerId == _userId,
                    onRename: (newName) {
                      // Update Firestore name logic here
                    },
                  );
                },
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, st) => Center(child: Text('Error: $err')),
            ),
          ),

          if (widget.isHost)
            Padding(
              padding: const EdgeInsets.only(bottom: 32, top: 16),
              child: playersAsync.maybeWhen(
                data: (players) => ElevatedButton(
                  onPressed: players.length >= 3 ? () => _startGame() : null,
                  child: const Text('START GAME'),
                ),
                orElse: () => const SizedBox(),
              ),
            ),
        ],
      ),
    );
  }

  void _showSettings(String gameId) {
    final gameAsync = ref.read(gameStreamProvider(gameId));
    gameAsync.whenData((GameModel? game) {
      if (game != null) {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => SettingsSheet(
            initialSettings: game.settings,
            onSettingsChanged: (newSettings) {
              ref.read(lobbyControllerProvider.notifier).updateSettings(gameId, newSettings);
            },
          ),
        );
      }
    });
  }

  void _startGame() {
    context.push('/game/reveal');
  }
}
