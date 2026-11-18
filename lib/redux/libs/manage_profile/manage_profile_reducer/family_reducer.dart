import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/models_response/manage_profile/get_manage_profile/family_get_response.dart';
import 'package:wesall_app/redux/libs/manage_profile/manage_profiles_state/family_state.dart';

import '../../../../enums/enums.dart';
import '../../../../main.dart';
import '../manage_profile_middleware/manage_profile_update_middlewares.dart';

class Loader {}

FamilyState? family_reducer(FamilyState? state, dynamic action) {
  if (action is Loader) {
    state!.isloading = !state.isloading!;
    return state;
  }
  if (action == SaveChanges.familyInfo) {
    state!.pageloader = !state.pageloader!;
    return state;
  }

  if (action is FamilyStoreAction) {
    state!.familyData = action.payload!.data;
    setFamily(state);
    return state;
  }

  if (action == UpdateInfo.family) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (state!.formKey.currentState!.validate()) {
      store.dispatch(
        familyUpdateMiddleware(
          father: state.fatherController!.text,
          fatherOccupation: state.fatherOccupationController!.text,
          mother: state.motherController!.text,
          motherOccupation: state.motherOccupationController!.text,
          sibling: state.siblingController!.text,
          noOfBrothers: state.noOfBrothersController!.text,
          noOfSisters: state.noOfSistersController!.text,
          aboutParents: state.aboutParentsController!.text,
          aboutSiblings: state.aboutSiblingsController!.text,
          aboutRelatives: state.aboutRelativesController!.text,
        ),
      );
    }
  }

  return state;
}

void setFamily(FamilyState? state) {
  state!.fatherController!.text = state.familyData!.father ?? '';
  state.fatherOccupationController!.text =
      state.familyData!.fatherOccupation ?? '';
  state.motherController!.text = state.familyData!.mother ?? '';
  state.motherOccupationController!.text =
      state.familyData!.motherOccupation ?? '';
  state.siblingController!.text = state.familyData!.sibling ?? '';
  state.noOfBrothersController!.text = state.familyData!.noOfBrothers ?? '';
  state.noOfSistersController!.text = state.familyData!.noOfSisters ?? '';
  state.aboutParentsController!.text = state.familyData!.aboutParents ?? '';
  state.aboutSiblingsController!.text = state.familyData!.aboutSiblings ?? '';
  state.aboutRelativesController!.text = state.familyData!.aboutRelatives ?? '';
}

// actions
class FamilyStoreAction {
  FamilyGetResponse? payload;

  FamilyStoreAction({this.payload});

  @override
  String toString() {
    return 'FamilyStoreAction{payload: $payload}';
  }
}
