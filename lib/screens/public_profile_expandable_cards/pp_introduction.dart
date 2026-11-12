import 'package:flutter/material.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

class PP_Information extends StatelessWidget {
  const PP_Information({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AppState>(
      converter: (store) => store.state,
      builder:
          (_, state) =>
              state.publicProfileState!.intro != null
                  ? Container(
                    child: Text(
                      '${state.publicProfileState!.intro.introduction ?? ''}',
                    ),
                  )
                  : Center(
                    child: Text(AppLocalizations.of(context)!.common_no_data),
                  ),
    );
  }
}
