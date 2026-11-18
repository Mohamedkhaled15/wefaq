import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

class PpLanguage extends StatelessWidget {
  const PpLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AppState>(
      converter: (store) => store.state,
      builder:
          (_, state) =>
              state.publicProfileState!.language != null
                  ? Column(
                    children: [
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.public_profile_mother_tounge,
                        data:
                            "${state.publicProfileState!.mothertongue.name ?? ''}",
                      ),
                      SizedBox(height: 10),
                      buildRow(
                        context: context,
                        localization_text:
                            AppLocalizations.of(
                              context,
                            )!.public_profile_known_language,
                        data:
                            "${state.publicProfileState!.language.map((e) => e.name ?? ''.toString())}",
                      ),
                      SizedBox(height: 10),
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
