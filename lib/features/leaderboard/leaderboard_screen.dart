import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class LeaderboardScreen extends StatelessWidget {
  final List<Map<String, dynamic>> players;

  const LeaderboardScreen({
    super.key,
    this.players = const [
      {'name': 'Host', 'score': 15.0, 'badge': 'Most Accurate'},
      {'name': 'DragonSlayer', 'score': 12.5, 'badge': 'Sneakiest'},
      {'name': 'Ninja', 'score': 10.0, 'badge': 'Fast Talker'},
      {'name': 'Ghostface', 'score': 8.0, 'badge': 'Sus...'},
    ],
  });

  @override
  Widget build(BuildContext context) {
    // Sort players by score descending
    final sortedPlayers = List<Map<String, dynamic>>.from(players)
      ..sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'LEADERBOARD',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 4),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: sortedPlayers.length,
                itemBuilder: (context, index) {
                  final player = sortedPlayers[index];
                  final isWinner = index == 0;
                  
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isWinner ? Colors.amber : AppColors.border,
                        width: isWinner ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Rank
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isWinner ? Colors.amber : AppColors.background,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: isWinner ? Colors.black : Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        
                        // Name and Badge
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                player['name'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (player['badge'] != null)
                                Text(
                                  player['badge'],
                                  style: const TextStyle(
                                    color: AppColors.purple,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        
                        // Score
                        Text(
                          '${player['score']} pts',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Actions
            Padding(
              padding: const EdgeInsets.only(bottom: 32, top: 16),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () => context.push('/lobby?isHost=true'),
                    child: const Text('PLAY AGAIN'),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () => context.push('/'),
                    child: const Text('END GAME'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
