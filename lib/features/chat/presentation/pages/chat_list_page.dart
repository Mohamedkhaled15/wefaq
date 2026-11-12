import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../../auth/presentation/controllers/auth_cubit.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../domain/entities/chat_thread.dart';
import '../controllers/chat_list_cubit.dart';
import '../controllers/chat_list_state.dart';
import '../widgets/chat_thread_tile.dart';

/// Member inbox, rebuilt from the Figma "MainApp 78:20565" frame.
class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  /// Mirrors the legacy inbox behaviour: keep the list fresh while visible.
  static const Duration _pollInterval = Duration(seconds: 20);

  final TextEditingController _searchController = TextEditingController();

  Timer? _pollTimer;
  bool _requiresVerification = false;
  bool _isDeactivated = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  void _bootstrap() {
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthAuthenticatedState) {
      _requiresVerification = !authState.user.approved;
      _isDeactivated = authState.user.deactivated;
    }

    if (_requiresVerification || _isDeactivated) {
      if (_requiresVerification) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          AppToast.showError(
            context,
            message: AppStrings.of(context).chat_list_verify_required,
          );
        });
      }
      return;
    }

    context.read<ChatListCubit>().load();
    _pollTimer = Timer.periodic(_pollInterval, (_) {
      if (!mounted) return;
      context.read<ChatListCubit>().poll();
    });
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final error = await context.read<ChatListCubit>().refresh();
    if (!mounted || error == null) return;
    AppToast.showError(context, message: error);
  }

  void _openThread(ChatThread thread) {
    context.push(AppRoutes.chatDetailsPath(thread.id), extra: thread);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: Column(
        children: [
          WefaqPageHeader(
            title: l10n.wf_chats_title,
            subtitle: l10n.wf_chats_subtitle,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              0,
              WefaqStyle.pagePadding,
              12,
            ),
            child: _SearchField(
              controller: _searchController,
              hint: l10n.wf_search_chats,
              onChanged: (value) => setState(() => _query = value.trim()),
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    final l10n = AppStrings.of(context);

    if (_isDeactivated) {
      return EmptyStateWidget(
        title: l10n.deactivated_account_message,
        icon: Icons.lock_outline_rounded,
      );
    }

    if (_requiresVerification) {
      return EmptyStateWidget(
        title: l10n.chat_list_verify_required,
        icon: Icons.verified_user_outlined,
      );
    }

    return BlocBuilder<ChatListCubit, ChatListState>(
      builder: (context, state) {
        if (state is ChatListInitialState) {
          return const SizedBox.shrink();
        }

        if (state is ChatListLoadingState) {
          return _buildSkeleton(state.demoItems);
        }

        if (state is ChatListErrorState) {
          return FullScreenErrorWidget(
            message: state.message,
            onRetry: () => context.read<ChatListCubit>().load(),
          );
        }

        if (state is ChatListLoadedState) {
          return _buildList(state);
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildSkeleton(List<ChatThread> demoItems) {
    return Skeletonizer(
      enabled: true,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          0,
          WefaqStyle.pagePadding,
          24,
        ),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          WefaqCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (var i = 0; i < demoItems.length; i++)
                  ChatThreadTile(thread: demoItems[i], showDivider: i > 0),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(ChatListLoadedState state) {
    final l10n = AppStrings.of(context);
    final threads =
        _query.isEmpty
            ? state.items
            : state.items
                .where(
                  (thread) =>
                      thread.memberName.toLowerCase().contains(
                        _query.toLowerCase(),
                      ) ||
                      thread.lastMessage.toLowerCase().contains(
                        _query.toLowerCase(),
                      ),
                )
                .toList();

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          0,
          WefaqStyle.pagePadding,
          24,
        ),
        children: [
          if (threads.isEmpty) ...[
            _EmptyInbox(
              title: l10n.chat_list_empty_title,
              message: l10n.chat_list_empty_message,
            ),
          ] else
            WefaqCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < threads.length; i++)
                    ChatThreadTile(
                      thread: threads[i],
                      showDivider: i > 0,
                      onTap: () => _openThread(threads[i]),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 22),
          const _ConversationHint(),
        ],
      ),
    );
  }
}

/// Rounded search box from the design; filters the loaded conversations.
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.hint,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        cursorColor: AppColors.primary,
        style: const TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 12,
          height: 1.5,
          fontWeight: FontWeight.w500,
          color: AppColors.brandInk,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.white,
          isDense: true,
          hintText: hint,
          hintStyle: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.gullGrey,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            size: 19,
            color: AppColors.gullGrey,
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 44),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            borderSide: const BorderSide(color: AppColors.hairline),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            borderSide: const BorderSide(color: AppColors.hairline),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.2),
          ),
        ),
      ),
    );
  }
}

class _EmptyInbox extends StatelessWidget {
  const _EmptyInbox({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return WefaqCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.lightSurfaceVariant,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.chat_bubble_outline_rounded,
              size: 26,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.brandInk,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              height: 1.7,
              color: AppColors.stormGrey,
            ),
          ),
        ],
      ),
    );
  }
}

/// Closing hint from the design: conversations unlock after mutual interest.
class _ConversationHint extends StatelessWidget {
  const _ConversationHint();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Column(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: AppColors.lightSurfaceVariant,
            borderRadius: BorderRadius.circular(17),
          ),
          child: const Icon(
            Icons.forum_outlined,
            size: 25,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          l10n.wf_start_conversation,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.brandInk,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.wf_chats_locked,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 10,
            height: 1.7,
            color: AppColors.stormGrey,
          ),
        ),
      ],
    );
  }
}
