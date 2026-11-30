import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../localization/app_strings.dart';
import '../buttons/app_button.dart';

/// Full-screen error state for initial page loads and router errors.
class FullScreenErrorWidget extends StatelessWidget {
  const FullScreenErrorWidget({
    super.key,
    required this.message,
    required this.onRetry,
    this.buttonText,
    this.icon,
    this.title,
  });

  final String message;
  final VoidCallback onRetry;
  final String? buttonText;
  final IconData? icon;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon ?? Icons.error_outline_rounded,
                size: 72,
                color: theme.colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                title ?? AppStrings.errorTitle(context),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 24),
              AppButton(
                title: buttonText ?? AppStrings.retry(context),
                icon: Icons.refresh_rounded,
                onPressed: onRetry,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
