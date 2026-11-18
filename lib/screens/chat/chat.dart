import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/helpers/aiz_route.dart';
import 'package:wesall_app/middleware/profile_view_middleware.dart';
import 'package:wesall_app/screens/chat/chat_reply_middleware.dart';
import 'package:wesall_app/screens/core.dart';
import 'package:wesall_app/screens/user_pages/user_public_profile.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/images/app_image.dart';
import '../../core/widgets/wefaq/wefaq.dart';
import '../../models_response/chat/chat_details_response.dart';
import 'chat_details_middleware.dart';

/// One-to-one conversation, redesigned in the Wefaq language.
///
/// The messaging transport is unchanged: it still reads the Redux chat details
/// state, polls every five seconds and replies through [chatReplyMiddleware].
class Chat extends StatefulWidget {
  final int? chatId;
  final int userId;
  final dynamic name;
  final dynamic picture;

  const Chat({
    this.chatId,
    required this.userId,
    super.key,
    this.name,
    this.picture,
  });

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController _controller = TextEditingController();
  late final int _myId = store.state.authState?.userData?.id ?? 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    fetchAll();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      store.dispatch(chatDetailsMiddleware(chatId: widget.chatId));
    });
  }

  void fetchAll() {
    store.dispatch(Reset.chatDetailsList);
    store.dispatch(chatDetailsMiddleware(chatId: widget.chatId));
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer.cancel();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    store.dispatch(
      chatReplyMiddleware(id: widget.chatId, text: text, attachment: null),
    );
    _controller.clear();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void _openProfile() {
    AIZRoute.push(
      context,
      UserPublicProfile(userId: widget.userId),
      middleware: ProfileViewMiddleware(
        context: context,
        user: store.state.authState?.userData,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AppState>(
      converter: (store) => store.state,
      builder: (_, state) {
        final details = state.chatDetailsState?.chatDetailsList;
        final messages = details?.messages ?? const <Message>[];
        final isLoading = state.chatDetailsState?.isFetching ?? false;

        final receiverName =
            details?.receiverName?.trim().isNotEmpty == true
                ? details!.receiverName!
                : (widget.name?.toString() ?? '');
        final receiverPhoto =
            (widget.picture?.toString().isNotEmpty ?? false)
                ? widget.picture.toString()
                : (details?.receiverPhoto ?? '');

        return Scaffold(
          backgroundColor: AppColors.brandCream,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                _ThreadHeader(
                  name: receiverName,
                  photo: receiverPhoto,
                  onBack: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      Navigator.of(context).maybePop();
                    }
                  },
                  onOpenProfile: _openProfile,
                ),
                Expanded(
                  child:
                      isLoading && messages.isEmpty
                          ? const Center(
                            child: SizedBox(
                              width: 26,
                              height: 26,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.4,
                                color: AppColors.primary,
                              ),
                            ),
                          )
                          : messages.isEmpty
                          ? const _EmptyConversation()
                          : ListView.separated(
                            reverse: true,
                            padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                            itemCount: messages.length,
                            separatorBuilder:
                                (_, _) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final message = messages[index];
                              final isMine = message.senderUserId == _myId;
                              return _MessageBubble(
                                message: message,
                                isMine: isMine,
                                peerName: receiverName,
                                peerPhoto: receiverPhoto,
                                myPhoto: details?.authUserPhoto ?? '',
                              );
                            },
                          ),
                ),
                _Composer(controller: _controller, onSend: _send),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThreadHeader extends StatelessWidget {
  const _ThreadHeader({
    required this.name,
    required this.photo,
    required this.onBack,
    required this.onOpenProfile,
  });

  final String name;
  final String photo;
  final VoidCallback onBack;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 10),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: IconButton(
              onPressed: onBack,
              padding: EdgeInsets.zero,
              icon: Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.arrow_forward_rounded
                    : Icons.arrow_back_rounded,
                size: 21,
                color: AppColors.brandInk,
              ),
            ),
          ),
          const SizedBox(width: 4),
          WefaqAvatar(imageUrl: photo, name: name, size: 42),
          const SizedBox(width: 10),
          Expanded(
            child: InkWell(
              onTap: onOpenProfile,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 14,
                        height: 1.4,
                        fontWeight: FontWeight.w700,
                        color: AppColors.brandInk,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.wf_chat_view_profile,
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                            color: AppColors.accent,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Icon(
                          Directionality.of(context) == TextDirection.rtl
                              ? Icons.chevron_left_rounded
                              : Icons.chevron_right_rounded,
                          size: 13,
                          color: AppColors.accent,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.isMine,
    required this.peerName,
    required this.peerPhoto,
    required this.myPhoto,
  });

  final Message message;
  final bool isMine;
  final String peerName;
  final String peerPhoto;
  final String myPhoto;

  @override
  Widget build(BuildContext context) {
    final attachments = message.attachment ?? const <Attachment>[];
    final text = message.message?.trim() ?? '';
    final photo = isMine ? myPhoto : peerPhoto;

    final bubble = Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.74,
      ),
      padding: EdgeInsets.all(attachments.isEmpty ? 12 : 8),
      decoration: BoxDecoration(
        color: isMine ? AppColors.primary : AppColors.white,
        borderRadius: BorderRadiusDirectional.only(
          topStart: const Radius.circular(16),
          topEnd: const Radius.circular(16),
          bottomStart: Radius.circular(isMine ? 16 : 5),
          bottomEnd: Radius.circular(isMine ? 5 : 16),
        ),
        border: isMine ? null : Border.all(color: AppColors.hairline),
        boxShadow: isMine ? null : WefaqStyle.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (attachments.isNotEmpty)
            _Attachments(attachments: attachments, isMine: isMine),
          if (attachments.isNotEmpty && text.isNotEmpty)
            const SizedBox(height: 7),
          if (text.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: attachments.isEmpty ? 0 : 4,
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 11,
                  height: 1.75,
                  fontWeight: FontWeight.w500,
                  color: isMine ? AppColors.white : AppColors.brandInk,
                ),
              ),
            ),
        ],
      ),
    );

    final avatar = WefaqAvatar(
      imageUrl: photo,
      name: isMine ? null : peerName,
      size: 28,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment:
          isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isMine) ...[avatar, const SizedBox(width: 6)],
        Flexible(child: bubble),
        if (isMine) ...[const SizedBox(width: 6), avatar],
      ],
    );
  }
}

class _Attachments extends StatelessWidget {
  const _Attachments({required this.attachments, required this.isMine});

  final List<Attachment> attachments;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < attachments.length; i++)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 6),
            child:
                attachments[i].attachmentType == 'image'
                    ? AppImage(
                      path: attachments[i].attachment ?? '',
                      width: 180,
                      height: 140,
                      borderRadius: 10,
                      fit: BoxFit.cover,
                    )
                    : _FileAttachment(
                      attachment: attachments[i],
                      isMine: isMine,
                    ),
          ),
      ],
    );
  }
}

class _FileAttachment extends StatelessWidget {
  const _FileAttachment({required this.attachment, required this.isMine});

  final Attachment attachment;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final name =
        attachment.fileName?.trim().isNotEmpty == true
            ? attachment.fileName!
            : (attachment.attachment ?? '');
    final extension = attachment.extension ?? '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
      decoration: BoxDecoration(
        color:
            isMine
                ? AppColors.white.withValues(alpha: 0.14)
                : AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.description_outlined,
            size: 20,
            color: isMine ? AppColors.white : AppColors.primary,
          ),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              extension.isEmpty ? name : '$name.$extension',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10,
                height: 1.5,
                fontWeight: FontWeight.w500,
                color: isMine ? AppColors.white : AppColors.brandInk,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyConversation extends StatelessWidget {
  const _EmptyConversation();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 58,
              height: 58,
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
              l10n.wf_chat_no_messages,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.brandInk,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              l10n.wf_chat_no_messages_desc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10,
                height: 1.8,
                color: AppColors.stormGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({required this.controller, required this.onSend});

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.brandCream,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      padding: const EdgeInsets.fromLTRB(14, 9, 14, 10),
      child: SafeArea(
        top: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                constraints: const BoxConstraints(minHeight: 46),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.hairline),
                ),
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.multiline,
                  maxLines: 5,
                  minLines: 1,
                  textInputAction: TextInputAction.newline,
                  cursorColor: AppColors.primary,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    height: 1.6,
                    color: AppColors.brandInk,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: l10n.wf_chat_message_hint,
                    hintStyle: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      color: AppColors.gullGrey,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Semantics(
              button: true,
              label: l10n.wf_chat_send,
              child: GestureDetector(
                onTap: onSend,
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Transform.flip(
                    flipX: Directionality.of(context) == TextDirection.rtl,
                    child: const Icon(
                      Icons.send_rounded,
                      size: 19,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
