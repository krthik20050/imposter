import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class VotingScreen extends StatefulWidget {
  final List<Map<String, dynamic>> players;
  final int votingTime; // in seconds

  const VotingScreen({
    super.key,
    this.players = const [
      {'name': 'Host', 'id': '1', 'isHost': true},
      {'name': 'Player 2', 'id': '2', 'isHost': false},
      {'name': 'Player 3', 'id': '3', 'isHost': false},
      {'name': 'Player 4', 'id': '4', 'isHost': false},
    ],
    this.votingTime = 10,
  });

  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> with SingleTickerProviderStateMixin {
  String? _selectedPlayerId;
  late AnimationController _timerController;
  late Timer _countdownTimer;
  int _secondsRemaining = 0;
  bool _hasVoted = false;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.votingTime;
    _timerController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.votingTime),
    )..reverse(from: 1.0);

    _startTimer();
  }

  void _startTimer() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
          } else {
            _countdownTimer.cancel();
            if (!_hasVoted) _submitVote();
          }
        });
      }
    });
  }

  void _submitVote() {
    setState(() => _hasVoted = true);
    // Logic to write to Firestore: games/{gameId}/rounds/{roundId}/votes/{currentUserId}
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) context.push('/game/result');
    });
  }

  @override
  void dispose() {
    _timerController.dispose();
    _countdownTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('VOTE THE IMPOSTER', style: TextStyle(color: AppColors.red, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: _timerController.value,
                  color: AppColors.red,
                  strokeWidth: 4,
                ),
                Text(
                  '$_secondsRemaining',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              'Select who you think is the imposter',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: widget.players.length,
                itemBuilder: (context, index) {
                  final player = widget.players[index];
                  final isSelected = _selectedPlayerId == player['id'];
                  
                  return GestureDetector(
                    onTap: _hasVoted ? null : () => setState(() => _selectedPlayerId = player['id']),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppColors.purple : AppColors.border,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: isSelected ? AppColors.purple : AppColors.background,
                            child: Text(
                              player['name'][0].toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            player['name'],
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: (_selectedPlayerId != null && !_hasVoted) ? _submitVote : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _hasVoted ? AppColors.textSecondary : AppColors.purple,
              ),
              child: Text(_hasVoted ? 'VOTE SUBMITTED' : 'SUBMIT VOTE'),
            ),
          ],
        ),
      ),
    );
  }
}
