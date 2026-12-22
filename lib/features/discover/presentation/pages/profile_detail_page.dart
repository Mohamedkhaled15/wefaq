import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/member_interaction.dart';
import '../controllers/profile_detail_cubit.dart';
import '../controllers/profile_detail_state.dart';
import '../widgets/profile_detail_body.dart';
import '../widgets/profile_detail_header.dart';

/// Full member profile loaded from `GET member/public-profile/{userId}` and
/// `GET member/member-info/{userId}`.
class ProfileDetailPage extends StatefulWidget {
  const ProfileDetailPage({super.key, required this.userId});

  final int userId;

  @override
  State<ProfileDetailPage> createState() => _ProfileDetailPageState();
}

class _ProfileDetailPageState extends State<ProfileDetailPage> {
  bool _photoRequested = false;
  bool _galleryRequested = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      safeArea: false,
      child: BlocBuilder<ProfileDetailCubit, ProfileDetailState>(
        builder: (context, state) {
          if (state is ProfileDetailInitialState ||
              state is ProfileDetailLoadingState) {
            return SafeArea(
              child: Column(
                children: [
                  WefaqSubHeader(title: l10n.wf_tab_profile),
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ],
              ),
            );
          }

          if (state is ProfileDetailErrorState) {
            return SafeArea(
              child: Column(
                children: [
                  WefaqSubHeader(title: l10n.wf_tab_profile),
                  Expanded(
                    child: FullScreenErrorWidget(
                      message: state.message,
                      onRetry:
                          () => context.read<ProfileDetailCubit>().load(
                            widget.userId,
                          ),
                    ),
                  ),
                ],
              ),
            );
          }

          final loaded = state as ProfileDetailLoadedState;
          final cubit = context.read<ProfileDetailCubit>();
          final detail = loaded.detail;
          final interaction = detail.interaction;

          return Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    final error = await cubit.refresh();
                    if (!context.mounted || error == null) return;
                    AppToast.showError(context, message: error);
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: 430,
                          child: ProfileDetailHeader(
                            profile: detail.profile,
                            interaction: interaction,
                            isActionRunning: loaded.isActionRunning,
                            onBack: () => Navigator.of(context).maybePop(),
                            onToggleShortlist: () => _toggleShortlist(context),
                            onMore: () => _showActions(context),
                          ),
                        ),
                        Column(
                          children: [
                            const SizedBox(height: 356),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: context.canvasColor,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(28),
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              padding: const EdgeInsets.fromLTRB(
                                WefaqStyle.pagePadding,
                                18,
                                WefaqStyle.pagePadding,
                                28,
                              ),
                              child: ProfileDetailBody(
                                detail: detail,
                                isActionRunning: loaded.isActionRunning,
                                photoRequested:
                                    _photoRequested ||
                                    interaction.profileViewRequestStatus,
                                galleryRequested:
                                    _galleryRequested ||
                                    interaction.galleryViewRequestStatus,
                                onRequestPhoto: () => _requestPhoto(context),
                                onViewContact: () => _viewContact(context),
                                onRequestGallery:
                                    () => _requestGallery(context),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _BottomBar(
                interaction: interaction,
                isActionRunning: loaded.isActionRunning,
                onExpressInterest: () => _expressInterest(context),
                onToggleShortlist: () => _toggleShortlist(context),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _expressInterest(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final error = await context.read<ProfileDetailCubit>().expressInterest();
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      AppToast.showSuccess(context, message: l10n.wf_interest_sent);
    }
  }

  Future<void> _toggleShortlist(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final state = context.read<ProfileDetailCubit>().state;
    final wasShortlisted =
        state is ProfileDetailLoadedState &&
        state.detail.interaction.isShortlisted;
    final error = await context.read<ProfileDetailCubit>().toggleShortlist();
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      AppToast.showSuccess(
        context,
        message: wasShortlisted ? l10n.wf_removed_from_saved : l10n.wf_saved,
      );
    }
  }

  Future<void> _requestPhoto(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final error = await context.read<ProfileDetailCubit>().requestPhoto();
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      setState(() => _photoRequested = true);
      AppToast.showSuccess(context, message: l10n.wf_photo_requested);
    }
  }

  Future<void> _requestGallery(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final error = await context.read<ProfileDetailCubit>().requestGallery();
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      setState(() => _galleryRequested = true);
      AppToast.showSuccess(context, message: l10n.wf_gallery_requested);
    }
  }

  Future<void> _viewContact(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final error = await context.read<ProfileDetailCubit>().viewContact();
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      AppToast.showSuccess(context, message: l10n.wf_contact_unlocked);
    }
  }

  void _showActions(BuildContext context) {
    final l10n = AppStrings.of(context);

    showModalBottomSheet<void>(
      context: context,
      builder:
          (sheetContext) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.flag_outlined,
                    color: AppColors.error,
                  ),
                  title: Text(l10n.wf_report),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _showReportDialog(context);
                  },
                ),
                ListTile(
                  leading: Icon(Icons.block_rounded, color: context.mutedColor),
                  title: Text(l10n.wf_block),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _confirmBlock(context);
                  },
                ),
              ],
            ),
          ),
    );
  }

  Future<void> _showReportDialog(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final controller = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(l10n.common_report_member),
            content: TextField(
              controller: controller,
              maxLines: 3,
              decoration: InputDecoration(labelText: l10n.common_report_reason),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(l10n.wf_cancel),
              ),
              ElevatedButton(
                onPressed: () {
                  final text = controller.text.trim();
                  if (text.isEmpty) return;
                  Navigator.of(dialogContext).pop(text);
                },
                child: Text(l10n.common_report),
              ),
            ],
          ),
    );
    controller.dispose();

    if (reason == null || reason.isEmpty || !context.mounted) return;
    final error = await context.read<ProfileDetailCubit>().report(reason);
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      AppToast.showSuccess(context, message: l10n.common_report);
    }
  }

  Future<void> _confirmBlock(BuildContext context) async {
    final l10n = AppStrings.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(l10n.wf_block),
            content: Text(l10n.wf_block_confirm),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.wf_cancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.common_confirm),
              ),
            ],
          ),
    );

    if (confirmed != true || !context.mounted) return;
    final error = await context.read<ProfileDetailCubit>().ignore();
    if (!context.mounted) return;
    if (error != null) {
      AppToast.showError(context, message: error);
    } else {
      AppToast.showSuccess(context, message: l10n.wf_blocked);
      Navigator.of(context).maybePop();
    }
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.interaction,
    required this.isActionRunning,
    required this.onExpressInterest,
    required this.onToggleShortlist,
  });

  final MemberInteraction interaction;
  final bool isActionRunning;
  final VoidCallback onExpressInterest;
  final VoidCallback onToggleShortlist;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final interestDisabled =
        isActionRunning ||
        interaction.interestSent ||
        interaction.interestReceived;

    return Container(
      decoration: BoxDecoration(
        color: context.canvasColor,
        border: Border(top: BorderSide(color: context.hairlineColor)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            10,
            WefaqStyle.pagePadding,
            10,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: interestDisabled ? null : onExpressInterest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: Icon(
                      interaction.interestSent
                          ? Icons.check_rounded
                          : Icons.auto_awesome,
                      size: 16,
                    ),
                    label: Text(
                      interaction.interestSent
                          ? l10n.wf_interest_sent
                          : interaction.interestReceived
                          ? l10n.wf_interested_in_you
                          : l10n.wf_express_interest,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed: isActionRunning ? null : onToggleShortlist,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: context.cardColor,
                      foregroundColor: AppColors.primary,
                      side: BorderSide(color: context.hairlineColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: Icon(
                      interaction.isShortlisted
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 16,
                    ),
                    label: Text(
                      interaction.isShortlisted
                          ? l10n.wf_saved
                          : l10n.wf_save,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
