import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class DiscussionScreen extends StatefulWidget {
  final List<Map<String, dynamic>> players;
  final int speakingTime; // in seconds

  const DiscussionScreen({
    super.key,
    this.players = const [
      {'name': 'Host', 'id': '1', 'isHost': true},
      {'name': 'Player 2', 'id': '2', 'isHost': false},
      {'name': 'Player 3', 'id': '3', 'isHost': false},
    ],
    this.speakingTime = 30,
  });

  @override
  State<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends State<DiscussionScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulsingController;
  late Timer _overallTimer;
  late Timer _playerTimer;
  
  int _currentPlayerIndex = 0;
  int _playerTimeRemaining = 0;
  int _totalTimeRemaining = 0;
  int _totalTimeLimit = 0;

  @override
  void initState() {
    super.initState();
    _playerTimeRemaining = widget.speakingTime;
    _totalTimeLimit = widget.players.length * widget.speakingTime;
    _totalTimeRemaining = _totalTimeLimit;

    _pulsingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _startTimers();
  }

  void _startTimers() {
    _overallTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_totalTimeRemaining > 0) {
            _totalTimeRemaining--;
          } else {
            _overallTimer.cancel();
            _playerTimer.cancel();
            _navigateToVoting();
          }
        });
      }
    });

    _startPlayerTimer();
  }

  void _startPlayerTimer() {
    _playerTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_playerTimeRemaining > 0) {
            _playerTimeRemaining--;
          } else {
            _nextPlayer();
          }
        });
      }
    });
  }

  void _nextPlayer() {
    _playerTimer.cancel();
    if (_currentPlayerIndex < widget.players.length - 1) {
      setState(() {
        _currentPlayerIndex++;
        _playerTimeRemaining = widget.speakingTime;
      });
      _startPlayerTimer();
    } else {
      _navigateToVoting();
    }
  }

  void _navigateToVoting() {
    if (mounted) {
      context.push('/game/voting');
    }
  }

  @override
  void dispose() {
    _pulsingController.dispose();
    _overallTimer.cancel();
    _playerTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('DISCUSSION'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Total Timer Progress
          LinearProgressIndicator(
            value: _totalTimeRemaining / _totalTimeLimit,
            backgroundColor: AppColors.card,
            color: AppColors.purple,
            minHeight: 8,
          ),
          
          const SizedBox(height: 32),
          
          // Current Speaker
          Center(
            child: Column(
              children: [
                const Text(
                  'CURRENTLY SPEAKING',
                  style: TextStyle(color: AppColors.textSecondary, letterSpacing: 2, fontSize: 12),
                ),
                const SizedBox(height: 16),
                AnimatedBuilder(
                  animation: _pulsingController,
                  builder: (context, child) {
                    return Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.purple.withValues(alpha: _pulsingController.value),
                          width: 4,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.purple,
                        child: Text(
                          widget.players[_currentPlayerIndex]['name'][0].toUpperCase(),
                          style: const TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  widget.players[_currentPlayerIndex]['name'],
                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_playerTimeRemaining}s',
                  style: const TextStyle(color: AppColors.purple, fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Player List
          Container(
            height: 120,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.players.length,
              itemBuilder: (context, index) {
                final isCurrent = index == _currentPlayerIndex;
                return Container(
                  width: 80,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: isCurrent ? AppColors.purple : AppColors.card,
                        child: Text(
                          widget.players[index]['name'][0].toUpperCase(),
                          style: TextStyle(color: isCurrent ? Colors.white : AppColors.textSecondary),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.players[index]['name'],
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isCurrent ? Colors.white : AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(32),
            child: ElevatedButton(
              onPressed: _nextPlayer,
              child: const Text('DONE SPEAKING'),
            ),
          ),
        ],
      ),
    );
  }
}
