import 'package:wesall_app/core/ui/flutter_material.dart';

class LangConfig {
  static const langList = ['ar', 'en'];
  List<Locale> localList = [];

  List<Locale> supportedLocales() {
    //   langList.forEach((lang) {
    //     var local = Locale(lang, '');
    //     localList.add(local);
    //   });

    for (var lang in langList) {
      var local = Locale(lang, '');
      localList.add(local);
    }
    return localList;
  }
}
