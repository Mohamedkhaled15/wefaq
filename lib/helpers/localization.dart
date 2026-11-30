import 'package:wesall_app/core/ui/flutter_cupertino.dart';
import 'package:wesall_app/l10n/app_localizations.dart';

class LangText {
  BuildContext? context;

  LangText({this.context});

  AppLocalizations getLocal() {
    return AppLocalizations.of(context!)!;
  }
}
