import 'package:wesall_app/core/ui/flutter_material.dart';

enum ToastType { success, error, warning, info }

/// Floating, context-optional toast engine.
///
/// Uses the app-level [scaffoldMessengerKey] when no context is available
/// (e.g. from a repository callback or a background listener).
abstract final class AppToast {
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static void showSuccess(
    BuildContext? context, {
    required String message,
    String? title,
  }) {
    _show(context, message: message, title: title, type: ToastType.success);
  }

  static void showError(
    BuildContext? context, {
    required String message,
    String? title,
  }) {
    _show(context, message: message, title: title, type: ToastType.error);
  }

  static void showWarning(
    BuildContext? context, {
    required String message,
    String? title,
  }) {
    _show(context, message: message, title: title, type: ToastType.warning);
  }

  static void showInfo(
    BuildContext? context, {
    required String message,
    String? title,
  }) {
    _show(context, message: message, title: title, type: ToastType.info);
  }

  static void _show(
    BuildContext? context, {
    required String message,
    required ToastType type,
    String? title,
  }) {
    final messenger =
        context != null
            ? ScaffoldMessenger.maybeOf(context)
            : scaffoldMessengerKey.currentState;

    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          padding: EdgeInsets.zero,
          duration: Duration(seconds: type == ToastType.error ? 5 : 3),
          content: ToastCard(message: message, title: title, type: type),
        ),
      );
  }
}

class ToastCard extends StatelessWidget {
  const ToastCard({
    super.key,
    required this.message,
    required this.type,
    this.title,
  });

  final String? title;
  final String message;
  final ToastType type;

  @override
  Widget build(BuildContext context) {
    final colors = _ToastPalette.of(type);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(colors.icon, color: colors.iconColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: colors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  message,
                  style: TextStyle(fontSize: 13, color: colors.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ToastPalette {
  const _ToastPalette({
    required this.background,
    required this.border,
    required this.iconColor,
    required this.text,
    required this.icon,
  });

  final Color background;
  final Color border;
  final Color iconColor;
  final Color text;
  final IconData icon;

  static _ToastPalette of(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const _ToastPalette(
          background: Color(0xFFE8F5E9),
          border: Color(0xFF81C784),
          iconColor: Color(0xFF2E7D32),
          text: Color(0xFF1B5E20),
          icon: Icons.check_circle_outline,
        );
      case ToastType.error:
        return const _ToastPalette(
          background: Color(0xFFFFEBEE),
          border: Color(0xFFE57373),
          iconColor: Color(0xFFC62828),
          text: Color(0xFFB71C1C),
          icon: Icons.error_outline,
        );
      case ToastType.warning:
        return const _ToastPalette(
          background: Color(0xFFFFF8E1),
          border: Color(0xFFFFD54F),
          iconColor: Color(0xFFF57F17),
          text: Color(0xFFE65100),
          icon: Icons.warning_amber_rounded,
        );
      case ToastType.info:
        return const _ToastPalette(
          background: Color(0xFFE3F2FD),
          border: Color(0xFF64B5F6),
          iconColor: Color(0xFF1565C0),
          text: Color(0xFF0D47A1),
          icon: Icons.info_outline,
        );
    }
  }
}
