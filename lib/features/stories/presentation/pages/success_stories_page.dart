import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/images/app_image.dart';
import '../../../../core/widgets/states/empty_state_widget.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/success_story.dart';
import '../controllers/stories_cubit.dart';
import '../controllers/stories_state.dart';
import '../widgets/story_card.dart';

/// Success stories tab, rebuilt from the Figma "MainApp 78:21641" frame.
///
/// Lists the published stories from `GET happy-stories` with pull-to-refresh
/// and pagination.
class SuccessStoriesPage extends StatefulWidget {
  const SuccessStoriesPage({super.key});

  @override
  State<SuccessStoriesPage> createState() => _SuccessStoriesPageState();
}

class _SuccessStoriesPageState extends State<SuccessStoriesPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    context.read<StoriesCubit>().loadFirstPage();
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<StoriesCubit>().loadNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqScaffold(
      child: Column(
        children: [
          WefaqPageHeader(
            title: l10n.wf_stories_title,
            subtitle: l10n.wf_stories_subtitle,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              2,
              WefaqStyle.pagePadding,
              8,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: context.tileColor,
                borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.shield_outlined,
                    size: 14,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      l10n.wf_stories_disclaimer,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        height: 1.6,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: BlocBuilder<StoriesCubit, StoriesState>(
              builder: (context, state) {
                if (state is StoriesInitialState) {
                  return const SizedBox.shrink();
                }

                if (state is StoriesLoadingState) {
                  return _buildSkeleton(state.demoItems);
                }

                if (state is StoriesErrorState) {
                  return FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<StoriesCubit>().loadFirstPage(),
                  );
                }

                if (state is StoriesLoadedState) {
                  return _buildList(state);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton(List<SuccessStory> demoItems) {
    return Skeletonizer(
      enabled: true,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          4,
          WefaqStyle.pagePadding,
          24,
        ),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (var i = 0; i < demoItems.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: StoryCard(
                story: demoItems[i],
                number: _storyNumber(i),
                onRead: () {},
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildList(StoriesLoadedState state) {
    final l10n = AppStrings.of(context);
    final cubit = context.read<StoriesCubit>();

    return RefreshIndicator(
      onRefresh: cubit.refresh,
      child: ListView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          WefaqStyle.pagePadding,
          4,
          WefaqStyle.pagePadding,
          28,
        ),
        children: [
          if (state.items.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: EmptyStateWidget(
                title: l10n.wf_stories_empty_title,
                message: l10n.wf_stories_empty_message,
                icon: Icons.auto_stories_outlined,
              ),
            )
          else
            for (var i = 0; i < state.items.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: StoryCard(
                  story: state.items[i],
                  number: _storyNumber(i),
                  onRead: () => _showStory(state.items[i]),
                ),
              ),
          if (state.isLoadingMore)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 18),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.4),
                ),
              ),
            )
          else if (state.paginationErrorMessage != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      state.paginationErrorMessage!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        color: AppColors.error,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: cubit.loadNextPage,
                    child: Text(l10n.core_retry),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _storyNumber(int index) => (index + 1).toString().padLeft(2, '0');

  void _showStory(SuccessStory story) {
    final l10n = AppStrings.of(context);
    final imageUrl = story.imageUrl;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.canvasColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (sheetContext) => SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: context.hairlineColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (imageUrl.isNotEmpty) ...[
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: AppImage(
                        path: imageUrl,
                        borderRadius: WefaqStyle.tileRadius,
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  Text(
                    story.title,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: context.inkColor,
                    ),
                  ),
                  if (story.date.trim().isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.wf_stories_posted_on(story.date),
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10,
                        color: context.mutedColor,
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Text(
                    story.details,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      height: 1.9,
                      color: context.mutedColor,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l10n.wf_stories_disclaimer,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 9,
                      height: 1.6,
                      color: context.mutedColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    title: l10n.wf_close,
                    type: AppButtonType.outlined,
                    backgroundColor: context.cardColor,
                    borderColor: context.hairlineColor,
                    onPressed: () => Navigator.of(sheetContext).pop(),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
