import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

class PpFamilyInfo extends StatelessWidget {
  const PpFamilyInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AppState>(
      converter: (store) => store.state,
      builder:
          (_, state) =>
              state.publicProfileState!.families != null
                  ? Column(
                    children: [
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(context)!.manage_profile_father,
                        data: state.publicProfileState!.families.father ?? '',
                      ),
                      if ((state
                                  .publicProfileState!
                                  .families
                                  .fatherOccupation ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "Father Occupation",
                          data:
                              state
                                  .publicProfileState!
                                  .families
                                  .fatherOccupation ??
                              '',
                        ),
                      ],
                      const SizedBox(height: 10),
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(context)!.manage_profile_mother,
                        data: state.publicProfileState!.families.mother ?? '',
                      ),
                      if ((state
                                  .publicProfileState!
                                  .families
                                  .motherOccupation ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "Mother Occupation",
                          data:
                              state
                                  .publicProfileState!
                                  .families
                                  .motherOccupation ??
                              '',
                        ),
                      ],
                      const SizedBox(height: 10),
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.manage_profile_sibling,
                        data: state.publicProfileState!.families.sibling ?? '',
                      ),
                      if ((state.publicProfileState!.families.noOfBrothers ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "Brothers",
                          data:
                              state.publicProfileState!.families.noOfBrothers ??
                              '',
                        ),
                      ],
                      if ((state.publicProfileState!.families.noOfSisters ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "Sisters",
                          data:
                              state.publicProfileState!.families.noOfSisters ??
                              '',
                        ),
                      ],
                      if ((state.publicProfileState!.families.aboutParents ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "About Parents",
                          data:
                              state.publicProfileState!.families.aboutParents ??
                              '',
                        ),
                      ],
                      if ((state.publicProfileState!.families.aboutSiblings ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "About Siblings",
                          data:
                              state
                                  .publicProfileState!
                                  .families
                                  .aboutSiblings ??
                              '',
                        ),
                      ],
                      if ((state.publicProfileState!.families.aboutRelatives ??
                              '') !=
                          '') ...[
                        const SizedBox(height: 10),
                        buildRow(
                          context: context,
                          localization_text: "About Relatives",
                          data:
                              state
                                  .publicProfileState!
                                  .families
                                  .aboutRelatives ??
                              '',
                        ),
                      ],
                    ],
                  )
                  : Center(
                    child: Text(AppLocalizations.of(context)!.common_no_data),
                  ),
    );
  }

  Row buildRow({
    BuildContext? context,
    required localization_text,
    required data,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(localization_text, style: Styles.regular_gull_grey_12),
        ),
        Expanded(child: Text(data)),
      ],
    );
  }
}
