import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

class PpResidencyInfo extends StatelessWidget {
  const PpResidencyInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AppState>(
      converter: (store) => store.state,
      builder:
          (_, state) =>
              state.publicProfileState!.resi != null
                  ? Column(
                    children: [
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.public_profile_birth_country,
                        data: state.publicProfileState!.resi.birthCountry ?? '',
                      ),
                      SizedBox(height: 10),
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.public_profile_growup_country,
                        data:
                            "${state.publicProfileState!.resi.growupCountry ?? ''}",
                      ),
                      SizedBox(height: 10),
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.public_profile_residency_country,
                        data:
                            "${state.publicProfileState!.resi.recidencyCountry ?? ''}",
                      ),
                      SizedBox(height: 10),
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.public_profile_immigration_status,
                        data:
                            "${state.publicProfileState!.resi.immigrationStatus ?? ''}",
                      ),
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
