import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar_manageprofile.dart';
import 'package:wesall_app/components/common_input.dart';
import 'package:wesall_app/components/common_widget.dart';
import 'package:wesall_app/components/group_item_with_child.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/helpers/device_info.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';

class FamilyInformation extends StatefulWidget {
  const FamilyInformation({super.key});

  @override
  State<FamilyInformation> createState() => _FamilyInformationState();
}

class _FamilyInformationState extends State<FamilyInformation> {
  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, AppState>(
      converter: (store) => store.state,
      builder:
          (_, state) => Scaffold(
            appBar: CommonAppBarManageProfile(
              text: AppLocalizations.of(context)!.manage_profile_family_info,
            ).build(context),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: Const.kPaddingHorizontal,
                    vertical: Const.kPaddingVertical,
                  ),
                  child: Form(
                    key: state.manageProfileCombineState!.familyState!.formKey,
                    child: buildBody(context, state),
                  ),
                ),
              ),
            ),
          ),
    );
  }

  Widget buildBody(BuildContext context, AppState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.manage_profile_your_family_info,
          style: Styles.bold_app_accent_14,
        ),
        const SizedBox(height: 15),
        GroupItemWithChild(
          title: AppLocalizations.of(context)!.manage_profile_father,
          child: TextFormField(
            controller:
                state.manageProfileCombineState!.familyState!.fatherController!,
            decoration: InputStyle.inputDecoration_text_field(hint: "Father"),
          ),
        ),
        Const.height10,
        GroupItemWithChild(
          title: "Father Occupation",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .fatherOccupationController!,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "Father Occupation",
            ),
          ),
        ),
        Const.height20,
        GroupItemWithChild(
          title: AppLocalizations.of(context)!.manage_profile_mother,
          child: TextFormField(
            controller:
                state.manageProfileCombineState!.familyState!.motherController!,
            decoration: InputStyle.inputDecoration_text_field(hint: "Mother"),
          ),
        ),
        Const.height10,
        GroupItemWithChild(
          title: "Mother Occupation",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .motherOccupationController!,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "Mother Occupation",
            ),
          ),
        ),
        Const.height20,
        GroupItemWithChild(
          title: "No. of Brothers",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .noOfBrothersController!,
            keyboardType: TextInputType.number,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "No. of Brothers",
            ),
          ),
        ),
        Const.height10,
        GroupItemWithChild(
          title: "No. of Sisters",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .noOfSistersController!,
            keyboardType: TextInputType.number,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "No. of Sisters",
            ),
          ),
        ),
        Const.height20,
        GroupItemWithChild(
          title: "About Parents",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .aboutParentsController!,
            maxLines: 3,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "About Parents",
            ),
          ),
        ),
        Const.height10,
        GroupItemWithChild(
          title: "About Siblings",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .aboutSiblingsController!,
            maxLines: 3,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "About Siblings",
            ),
          ),
        ),
        Const.height10,
        GroupItemWithChild(
          title: "About Relatives",
          child: TextFormField(
            controller:
                state
                    .manageProfileCombineState!
                    .familyState!
                    .aboutRelativesController!,
            maxLines: 3,
            decoration: InputStyle.inputDecoration_text_field(
              hint: "About Relatives",
            ),
          ),
        ),
        Const.height40,
        InkWell(
          onTap: () => store.dispatch(UpdateInfo.family),
          child: Container(
            height: 45,
            width: DeviceInfo(context).width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: const Alignment(0.8, 1),
                colors: [MyTheme.gradient_color_1, MyTheme.gradient_color_2],
              ),
              borderRadius: const BorderRadius.all(Radius.circular(6.0)),
            ),
            child: Center(
              child:
                  state.manageProfileCombineState!.familyState!.pageloader ==
                          false
                      ? Text(
                        AppLocalizations.of(context)!.save_change_btn_text,
                        style: Styles.bold_white_14,
                      )
                      : CommonWidget.circularIndicator,
            ),
          ),
        ),
      ],
    );
  }
}
