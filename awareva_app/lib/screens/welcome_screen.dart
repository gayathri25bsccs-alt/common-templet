import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_button.dart';

/// First screen users see: brand, promise and a single call to action.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, this.onExplore});

  /// Called when the user taps "Explore Topics".
  final VoidCallback? onExplore;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.navy, AppColors.navyDeep],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 112,
                      height: 112,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.teal.withValues(alpha: 0.18),
                        border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.7),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.shield_outlined,
                        size: 60,
                        color: AppColors.tealBright,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Awareva',
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Know your rights. Learn Safety.',
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.goldSoft,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Simple, practical legal awareness for everyday life.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.75),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 40),
                    AppButton(
                      label: 'Explore Topics',
                      icon: Icons.menu_book_outlined,
                      expanded: true,
                      onPressed: onExplore ?? () {},
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Learn offline. Your progress stays on your device.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
