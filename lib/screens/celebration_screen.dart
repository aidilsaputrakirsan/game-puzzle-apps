import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import '../utils/audio_manager.dart';
import '../utils/puzzle_data.dart';
import '../widgets/animated_widgets.dart';

class CelebrationScreen extends StatefulWidget {
  final PuzzleItem puzzle;

  const CelebrationScreen({super.key, required this.puzzle});

  @override
  State<CelebrationScreen> createState() => _CelebrationScreenState();
}

class _CelebrationScreenState extends State<CelebrationScreen>
    with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late AnimationController _fadeController;
  late Animation<double> _bounceAnimation;
  late Animation<double> _fadeAnimation;
  late AnimationController _starController;

  @override
  void initState() {
    super.initState();

    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _bounceAnimation = Tween<double>(begin: -15, end: 15).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _starController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _fadeController.forward();
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _fadeController.dispose();
    _starController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  widget.puzzle.bgColor,
                  AppColors.accent.withValues(alpha: 0.3),
                  widget.puzzle.bgColor,
                ],
              ),
            ),
          ),
          // Confetti
          const Positioned.fill(
            child: ConfettiWidget(play: true),
          ),
          // Content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  const Spacer(flex: 1),
                  // Trophy / Star
                  _buildTrophy(),
                  const SizedBox(height: 24),
                  // Congratulations text
                  _buildCongratulations(),
                  const SizedBox(height: 16),
                  // Animal info
                  _buildAnimalInfo(),
                  const Spacer(flex: 1),
                  // Buttons
                  _buildButtons(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrophy() {
    return AnimatedBuilder(
      animation: _bounceAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _bounceAnimation.value),
          child: child,
        );
      },
      child: AnimatedBuilder(
        animation: _starController,
        builder: (context, child) {
          return Transform.rotate(
            angle: _starController.value * 0.1 - 0.05,
            child: child,
          );
        },
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFD700), Color(0xFFFF8C00)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFD700).withValues(alpha: 0.5),
                blurRadius: 30,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Center(
            child: Text('⭐', style: TextStyle(fontSize: 80)),
          ),
        ),
      ),
    );
  }

  Widget _buildCongratulations() {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53), Color(0xFFFFD93D)],
            ).createShader(bounds);
          },
          child: Text(
            'HEBAT! 🎉',
            style: AppTheme.titleLarge.copyWith(
              color: Colors.white,
              fontSize: 56,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Puzzle selesai!',
          style: AppTheme.titleMedium.copyWith(
            color: AppColors.textDark.withValues(alpha: 0.7),
            fontSize: 28,
          ),
        ),
      ],
    );
  }

  Widget _buildAnimalInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: widget.puzzle.color.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.puzzle.emoji, style: const TextStyle(fontSize: 48)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.puzzle.name,
                style: AppTheme.titleSmall.copyWith(fontSize: 28),
              ),
              Text(
                'Kamu pintar sekali! 👏',
                style: AppTheme.bodyMedium.copyWith(
                  color: AppColors.textDark.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          // Play again button
          BouncingWidget(
            onTap: () {
              AudioManager.playTap();
              Navigator.pop(context); // Go back to level select
            },
            child: Container(
              width: double.infinity,
              height: 64,
              decoration: BoxDecoration(
                gradient: AppColors.playButtonGradient,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.grid_view_rounded, color: Colors.white, size: 28),
                  const SizedBox(width: 12),
                  Text(
                    'Puzzle Lain',
                    style: AppTheme.buttonText.copyWith(fontSize: 24),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Home button
          BouncingWidget(
            onTap: () {
              AudioManager.playTap();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            child: Container(
              width: double.infinity,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.3), width: 2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home_rounded,
                      color: AppColors.primary.withValues(alpha: 0.8), size: 28),
                  const SizedBox(width: 12),
                  Text(
                    'Ke Beranda',
                    style: AppTheme.buttonText.copyWith(
                      color: AppColors.primary,
                      fontSize: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
