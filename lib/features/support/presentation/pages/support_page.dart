import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../../l10n/app_localizations.dart';

/// Support conversation, rebuilt from the Figma "MainApp 78:25132" frame.
///
/// The conversation is demo-only, which the design states explicitly under the
/// composer; wiring it to the support endpoint only replaces [_messages].
class SupportPage extends StatefulWidget {
  const SupportPage({super.key});

  @override
  State<SupportPage> createState() => _SupportPageState();
}

class _SupportPageState extends State<SupportPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late final List<_SupportMessage> _messages = [
    _SupportMessage(text: '', time: '10:00', fromUser: false, isWelcome: true),
    _SupportMessage(
      text: '',
      time: '10:02',
      fromUser: true,
      isDemoQuestion: true,
    ),
    _SupportMessage(
      text: '',
      time: '10:03',
      fromUser: false,
      isDemoReply: true,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String get _timeNow {
    final locale = Localizations.localeOf(context).toLanguageTag();
    try {
      return DateFormat.jm(locale).format(DateTime.now());
    } on Object {
      return DateFormat.jm().format(DateTime.now());
    }
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        _SupportMessage(text: text, time: _timeNow, fromUser: true),
      );
      _controller.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: Column(
        children: [
          WefaqSubHeader(title: l10n.wf_support_title),
          const Divider(height: 1, color: AppColors.hairline),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              14,
              WefaqStyle.pagePadding,
              10,
            ),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.lightSurfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.support_agent_rounded,
                    size: 16,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.wf_support_agent,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brandInk,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(
                WefaqStyle.pagePadding,
                0,
                WefaqStyle.pagePadding,
                12,
              ),
              children: [
                for (final message in _messages)
                  _MessageBubble(message: message, l10n: l10n),
                const SizedBox(height: 4),
                Text(
                  l10n.wf_support_demo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 7,
                    height: 1.6,
                    color: AppColors.gullGrey,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              6,
              WefaqStyle.pagePadding,
              10,
            ),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      cursorColor: AppColors.primary,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 11,
                        height: 1.5,
                        color: AppColors.brandInk,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.white,
                        isDense: true,
                        hintText: l10n.wf_message_hint,
                        hintStyle: const TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 11,
                          color: AppColors.gullGrey,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppColors.hairline,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppColors.hairline,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: AppColors.primary,
                            width: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _send,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Transform.flip(
                      flipX: Directionality.of(context) == TextDirection.rtl,
                      child: const Icon(
                        Icons.send_rounded,
                        size: 18,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SupportMessage {
  const _SupportMessage({
    required this.text,
    required this.time,
    required this.fromUser,
    this.isWelcome = false,
    this.isDemoQuestion = false,
    this.isDemoReply = false,
  });

  final String text;
  final String time;
  final bool fromUser;
  final bool isWelcome;
  final bool isDemoQuestion;
  final bool isDemoReply;

  String resolve(AppLocalizations l10n) {
    if (isWelcome) return l10n.wf_support_welcome;
    if (isDemoQuestion) return l10n.wf_support_message_1;
    if (isDemoReply) return l10n.wf_support_message_2;
    return text;
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message, required this.l10n});

  final _SupportMessage message;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final fromUser = message.fromUser;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment:
            fromUser
                ? AlignmentDirectional.centerEnd
                : AlignmentDirectional.centerStart,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.82,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 7),
            decoration: BoxDecoration(
              color: fromUser ? AppColors.primary : AppColors.white,
              borderRadius: BorderRadiusDirectional.only(
                topStart: const Radius.circular(14),
                topEnd: const Radius.circular(14),
                bottomStart: Radius.circular(fromUser ? 14 : 4),
                bottomEnd: Radius.circular(fromUser ? 4 : 14),
              ),
              border: fromUser ? null : Border.all(color: AppColors.hairline),
              boxShadow: fromUser ? null : WefaqStyle.cardShadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  message.resolve(l10n),
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 10,
                    height: 1.8,
                    fontWeight: FontWeight.w500,
                    color: fromUser ? AppColors.white : AppColors.brandInk,
                  ),
                ),
                const SizedBox(height: 3),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    message.time,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 7,
                      color:
                          fromUser
                              ? AppColors.white.withValues(alpha: 0.7)
                              : AppColors.gullGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
