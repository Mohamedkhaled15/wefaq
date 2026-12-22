import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/public_profile.dart';

/// Group heading used by the profile detail sections.
class ProfileSectionHeading extends StatelessWidget {
  const ProfileSectionHeading({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: AppTypography.fontFamily,
        fontSize: 14,
        height: 1.4,
        fontWeight: FontWeight.w700,
        color: context.inkColor,
      ),
    );
  }
}

/// One label/value pair in a profile section.
class ProfileInfoRowData {
  const ProfileInfoRowData(this.label, this.value);

  final String label;
  final String value;
}

/// Card listing the non-empty label/value rows of one profile section.
class ProfileInfoSection extends StatelessWidget {
  const ProfileInfoSection({
    super.key,
    required this.title,
    required this.rows,
  });

  final String title;
  final List<ProfileInfoRowData> rows;

  @override
  Widget build(BuildContext context) {
    final visible = rows.where((row) => row.value.trim().isNotEmpty).toList();
    if (visible.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionHeading(title: title),
          const SizedBox(height: 8),
          WefaqCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                for (var i = 0; i < visible.length; i++) ...[
                  if (i > 0)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Divider(height: 1, color: context.hairlineColor),
                    ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          visible[i].label,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11,
                            height: 1.5,
                            color: context.mutedColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          visible[i].value,
                          textAlign: TextAlign.end,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 12,
                            height: 1.5,
                            fontWeight: FontWeight.w600,
                            color: context.inkColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Card list for education / career timelines.
class ProfileTimelineSection extends StatelessWidget {
  const ProfileTimelineSection({
    super.key,
    required this.title,
    required this.entries,
  });

  final String title;
  final List<ProfileTimelineEntry> entries;

  @override
  Widget build(BuildContext context) {
    final visible = entries.where((entry) => !entry.isEmpty).toList();
    if (visible.isEmpty) return const SizedBox.shrink();

    final l10n = AppStrings.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionHeading(title: title),
          const SizedBox(height: 8),
          for (var i = 0; i < visible.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i == visible.length - 1 ? 0 : 10,
              ),
              child: WefaqCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (visible[i].title.trim().isNotEmpty)
                      Text(
                        visible[i].title.trim(),
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          height: 1.4,
                          fontWeight: FontWeight.w700,
                          color: context.inkColor,
                        ),
                      ),
                    if (visible[i].subtitle.trim().isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        visible[i].subtitle.trim(),
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 11,
                          height: 1.5,
                          color: context.mutedColor,
                        ),
                      ),
                    ],
                    if (_periodText(visible[i], l10n.wf_present).isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        _periodText(visible[i], l10n.wf_present),
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 10,
                          height: 1.5,
                          color: context.mutedColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _periodText(ProfileTimelineEntry entry, String presentLabel) {
    return [
      if (entry.period.trim().isNotEmpty) entry.period.trim(),
      if (entry.isPresent) presentLabel,
    ].join(' · ');
  }
}
