import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/models_response/common_models/ddown.dart';
import 'package:wesall_app/models_response/drop_down/caste.dart';
import 'package:wesall_app/models_response/drop_down/subcaste.dart';
import 'package:wesall_app/models_response/manage_profile/get_manage_profile/spiritual_social_get_response.dart';

class SpiritualSocialState {
  bool? isloading;
  bool? spSaveChanges;
  final SpiritualSocialGetResponse? spiritualSocialGetResponse;
  final CasteResponse? casteResponse;
  final SubcasteResponse? subcasteResponse;
  TextEditingController ethnicityController = TextEditingController(text: "");
  TextEditingController personalController = TextEditingController(text: '');

  TextEditingController communityController = TextEditingController(text: '');

  DDown? religion_val;
  DDown? caste_val;
  DDown? sub_caste_val;
  DDown? family_val;
  String? religiousLevel;
  List<String> religiousLevelItems = [
    'Practicing',
    'Not Practicing',
    'Moderate',
    'Very Religious',
    'Just Starting',
  ];

  void set_sloader() {
    isloading = !isloading!;
  }

  void set_sp_save_change() {
    spSaveChanges = !spSaveChanges!;
  }

  SpiritualSocialState({
    this.spiritualSocialGetResponse,
    this.isloading,
    this.spSaveChanges,
    this.casteResponse,
    this.subcasteResponse,
  });
  SpiritualSocialState.initialState()
    : isloading = false,
      spSaveChanges = false,
      spiritualSocialGetResponse = SpiritualSocialGetResponse.initialState(),
      casteResponse = CasteResponse.initialState(),
      subcasteResponse = SubcasteResponse.initialState();
}
