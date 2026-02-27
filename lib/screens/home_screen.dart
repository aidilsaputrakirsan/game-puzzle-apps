import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';
import '../utils/audio_manager.dart';
import '../widgets/animated_widgets.dart';
import 'level_select_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _fadeController;
  late Animation<double> _floatAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -10, end: 10).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _fadeController.forward();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _navigateToLevelSelect() {
    AudioManager.playTap();
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        reverseTransitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const LevelSelectScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
              ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Floating decorative elements
                _buildFloatingDecorations(),
                const Spacer(flex: 1),
                // Title
                _buildTitle(),
                const SizedBox(height: 12),
                _buildSubtitle(),
                const Spacer(flex: 1),
                // Cute character display
                _buildCharacterDisplay(),
                const Spacer(flex: 1),
                // Play button
                _buildPlayButton(),
                const SizedBox(height: 24),
                // Settings icon
                _buildSettingsButton(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingDecorations() {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Transform.translate(
              offset: Offset(0, _floatAnimation.value),
              child: const Text('⭐', style: TextStyle(fontSize: 36)),
            ),
            Transform.translate(
              offset: Offset(0, -_floatAnimation.value),
              child: const Text('🌈', style: TextStyle(fontSize: 36)),
            ),
            Transform.translate(
              offset: Offset(0, _floatAnimation.value * 0.7),
              child: const Text('🎨', style: TextStyle(fontSize: 36)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTitle() {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return const LinearGradient(
          colors: [AppColors.primary, AppColors.buttonPurple, AppColors.secondary],
        ).createShader(bounds);
      },
      child: Text(
        'PUZZLE KIDS',
        style: AppTheme.titleLarge.copyWith(
          color: Colors.white,
          fontSize: 52,
          letterSpacing: 3,
          shadows: [
            Shadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      '🧩 Yuk Bermain Puzzle! 🧩',
      style: AppTheme.bodyLarge.copyWith(
        color: AppColors.textDark.withValues(alpha: 0.7),
        fontSize: 22,
      ),
    );
  }

  Widget _buildCharacterDisplay() {
    return AnimatedBuilder(
      animation: _floatAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value * 0.5),
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFFE0B2), Color(0xFFFFCC80)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.4),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Center(
              child: Text(
                '🧩',
                style: TextStyle(fontSize: 100),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPlayButton() {
    return PulsingWidget(
      child: BouncingWidget(
        onTap: _navigateToLevelSelect,
        child: Container(
          width: 240,
          height: 80,
          decoration: BoxDecoration(
            gradient: AppColors.playButtonGradient,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
              const SizedBox(width: 8),
              Text('MAIN!', style: AppTheme.buttonText.copyWith(fontSize: 32)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsButton() {
    return GestureDetector(
      onLongPress: () {
        _showParentalGate();
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.5),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.settings_rounded,
          color: AppColors.textDark.withValues(alpha: 0.4),
          size: 28,
        ),
      ),
    );
  }

  void _showParentalGate() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('Pengaturan Orang Tua', style: AppTheme.titleSmall),
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: Text('🔊 Suara', style: AppTheme.bodyLarge),
                  value: AudioManager.soundEnabled,
                  onChanged: (val) {
                    setDialogState(() {
                      AudioManager.toggleSound();
                    });
                  },
                  thumbColor: WidgetStatePropertyAll(AppColors.success),
                ),
                SwitchListTile(
                  title: Text('🎵 Musik', style: AppTheme.bodyLarge),
                  value: AudioManager.musicEnabled,
                  onChanged: (val) {
                    setDialogState(() {
                      AudioManager.toggleMusic();
                    });
                  },
                  thumbColor: WidgetStatePropertyAll(AppColors.success),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup', style: AppTheme.bodyLarge.copyWith(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }
}
