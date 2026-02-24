import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class ResultScreen extends StatelessWidget {
  final bool isHost;
  final String imposterName;
  final bool wasImposterCaught;
  final List<Map<String, dynamic>> playerScores; // [{name, score, delta}]

  const ResultScreen({
    super.key,
    this.isHost = true,
    this.imposterName = "Ghostface",
    this.wasImposterCaught = true,
    this.playerScores = const [
      {'name': 'Host', 'score': 10, 'delta': 1.0},
      {'name': 'DragonSlayer', 'score': 8, 'delta': 1.0},
      {'name': 'Ghostface', 'score': 5, 'delta': -0.5},
      {'name': 'Ninja', 'score': 7, 'delta': 1.0},
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 48),
              
              // Imposter Reveal
              const Text(
                'THE IMPOSTER WAS',
                style: TextStyle(color: AppColors.textSecondary, letterSpacing: 4, fontSize: 14),
              ).animate().fadeIn(),
              const SizedBox(height: 16),
              Text(
                imposterName.toUpperCase(),
                style: const TextStyle(color: AppColors.red, fontSize: 42, fontWeight: FontWeight.bold, letterSpacing: 8),
              ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
              const SizedBox(height: 16),
              Text(
                wasImposterCaught ? 'THEY WERE CAUGHT!' : 'THEY ESCAPED!',
                style: TextStyle(
                  color: wasImposterCaught ? AppColors.green : AppColors.red,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 500.ms).shimmer(),

              const SizedBox(height: 48),
              
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'SCORE UPDATES',
                  style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold, letterSpacing: 2),
                ),
              ),
              const SizedBox(height: 16),

              // Player Score Deltas
              Expanded(
                child: ListView.builder(
                  itemCount: playerScores.length,
                  itemBuilder: (context, index) {
                    final player = playerScores[index];
                    final delta = player['delta'] as double;
                    final color = delta > 0 
                        ? (delta >= 2.0 ? AppColors.purple : AppColors.green) 
                        : AppColors.red;
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            player['name'],
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Row(
                            children: [
                              Text(
                                '${player['score']} pts',
                                style: const TextStyle(color: AppColors.textSecondary),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '${delta > 0 ? '+' : ''}$delta',
                                style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 20),
                              ).animate().slideX(begin: 1.0, end: 0).fadeIn(),
                            ],
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: (700 + index * 100).ms).slideX(begin: -0.1, end: 0);
                  },
                ),
              ),

              // Actions
              Padding(
                padding: const EdgeInsets.only(bottom: 32, top: 16),
                child: isHost
                    ? Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => context.push('/leaderboard'),
                              child: const Text('LEADERBOARD'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => context.push('/lobby?isHost=true'),
                              child: const Text('NEXT ROUND'),
                            ),
                          ),
                        ],
                      )
                    : const Center(
                        child: Text(
                          'Waiting for host to continue...',
                          style: TextStyle(color: AppColors.textSecondary, fontStyle: FontStyle.italic),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
