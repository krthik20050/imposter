import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Logo
              const Text(
                'IMPOSTRA',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: AppColors.purple,
                  letterSpacing: 8,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Who is the imposter?',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  letterSpacing: 2,
                ),
              ),

              const Spacer(flex: 2),

              // HOST GAME button
              ElevatedButton(
                onPressed: () {
                  context.push('/lobby?isHost=true');
                },
                child: const Text('HOST GAME'),
              ),

              const SizedBox(height: 16),

              // JOIN GAME button
              OutlinedButton(
                onPressed: () {
                  context.push('/lobby?isHost=false');
                },
                child: const Text('JOIN GAME'),
              ),

              const Spacer(flex: 1),

              // Version tag
              const Text(
                'v1.0.0 beta',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
