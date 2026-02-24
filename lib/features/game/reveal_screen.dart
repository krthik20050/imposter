import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class RevealScreen extends StatefulWidget {
  final bool isImposter;
  final String word;
  final String firstSpeaker;

  const RevealScreen({
    super.key,
    this.isImposter = false,
    this.word = "PIZZA",
    this.firstSpeaker = "Guest123",
  });

  @override
  State<RevealScreen> createState() => _RevealScreenState();
}

class _RevealScreenState extends State<RevealScreen> {
  int _countdown = 3;
  bool _showWord = false;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (_countdown > 1) {
            _countdown--;
            _startCountdown();
          } else {
            _showWord = true;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!_showWord)
                Text(
                  '$_countdown',
                  style: const TextStyle(
                    fontSize: 120,
                    fontWeight: FontWeight.bold,
                    color: AppColors.purple,
                  ),
                ).animate().scale(duration: 500.ms).fadeOut(delay: 500.ms)
              else ...[
                Text(
                  widget.isImposter ? 'IMPOSTER' : widget.word,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: widget.isImposter ? AppColors.red : Colors.white,
                  ),
                ).animate().fadeIn(duration: 800.ms).scale(),
                const SizedBox(height: 16),
                Text(
                  widget.isImposter
                      ? 'Find out the word from discussion'
                      : "Remember this word. Don't reveal it.",
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 18),
                ).animate().fadeIn(delay: 500.ms),
                const SizedBox(height: 64),
                
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.purple.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('🎤 ', style: TextStyle(fontSize: 24)),
                      Text(
                        '${widget.firstSpeaker} speaks first!',
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ).animate().slideY(begin: 1.0, end: 0, delay: 1000.ms).fadeIn(),
                
                const SizedBox(height: 64),
                ElevatedButton(
                  onPressed: () => context.push('/game/discussion'),
                  child: const Text('CONTINUE'),
                ).animate().fadeIn(delay: 1500.ms),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
