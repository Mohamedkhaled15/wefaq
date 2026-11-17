import 'package:wesall_app/core/ui/flutter_cupertino.dart';
import 'package:wesall_app/l10n/app_localizations.dart';

class LangText {
  BuildContext context;
  late AppLocalizations local;

  LangText(this.context) {
    local = AppLocalizations.of(context)!;
  }
}
