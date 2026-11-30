import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/models_response/manage_profile/get_manage_profile/introduction_get_response.dart';

class IntroductionState {
  bool? isLoading;
  final formKey = GlobalKey<FormState>();
  IntroData? introData;
  TextEditingController? textController = TextEditingController();

  IntroductionState({this.isLoading, this.introData, this.textController});

  IntroductionState.initialState()
    : introData = null,
      textController = TextEditingController(text: ''),
      isLoading = false;
}
