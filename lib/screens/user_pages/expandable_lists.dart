import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/public_profile_list.dart';
import 'package:wesall_app/helpers/main_helpers.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/screens/core.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_astronomic_Info.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_basic_information.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_career_info.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_education_info.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_family_info.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_hobbies_n_interest.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_introduction.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_language.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_life_style.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_permanent_address.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_personal_n_attitude.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_physical_attri.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_present_address.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_residency_info.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_spiritual_n_social.dart';
import 'package:wesall_app/screens/public_profile_expandable_cards/pp_usercontact_details.dart';

class ExpandableLists extends StatelessWidget {
  final int userId;

  const ExpandableLists({super.key, required this.userId});

  Widget _section(BuildContext context, MyProfileListData data, {int? index}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child:
          index != null
              ? data.getExpandableWidget(context, index: index)
              : data.getExpandableWidget(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final onBehalfName =
        store.state.publicProfileState!.basic?.onbehalf?.name ?? '';

    return ListView(
      padding: EdgeInsets.only(
        right: Const.kPaddingHorizontal,
        left: Const.kPaddingHorizontal,
        top: 10,
        bottom: 10,
      ),
      children: [
        _section(
          context,
          MyProfileListData(
            title2: loc.pp_about,
            subtitle2: loc.pp_on_behalf(onBehalfName),
            icon2: 'assets/icon/icon_left_qoute.png',
            pp2: const PpInformation(),
          ),
          index: 0,
        ),
        _section(
          context,
          MyProfileListData(
            title2: loc.pp_basic_information,
            icon2: 'assets/icon/icon_basicInfo.png',
            pp2: const PpBasicInformation(),
          ),
        ),
        _section(
          context,
          MyProfileListData(
            title2: loc.pp_contact_details,
            icon2: 'assets/icon/icon_contactDetails.png',
            pp2: PpUserContactDetails(userid: userId),
          ),
        ),
        if (settingIsActive("member_present_address_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_present_address,
              icon2: 'assets/icon/icon_presentAddress.png',
              pp2: const PpPresentAddress(),
            ),
          ),
        if (settingIsActive("member_education_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_education_details,
              icon2: 'assets/icon/icon_educationCareer.png',
              pp2: const PpEducationInfo(),
            ),
          ),
        if (settingIsActive("member_career_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_career_details,
              icon2: 'assets/icon/icon_educationCareer.png',
              pp2: const PpCareerInfo(),
            ),
          ),
        if (settingIsActive("member_physical_attributes_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_physical_attributes,
              icon2: 'assets/icon/icon_physicalAttri.png',
              pp2: const PpPhysicalAttributes(),
            ),
          ),
        if (settingIsActive("member_language_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_language,
              icon2: 'assets/icon/icon_language.png',
              pp2: const PpLanguage(),
            ),
          ),
        if (settingIsActive("member_hobbies_and_interests_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_hobbies_interest,
              icon2: 'assets/icon/icon_hobbiesInterest.png',
              pp2: const PpHobbiesInterest(),
            ),
          ),
        if (settingIsActive(
          "member_personal_attitude_and_behavior_section",
          "on",
        ))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_personal_attitude,
              icon2: 'assets/icon/icon_personalAttitude.png',
              pp2: const PpPersonalAttitude(),
            ),
          ),
        if (settingIsActive("member_residency_information_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_residency_information,
              icon2: 'assets/icon/icon_residency.png',
              pp2: const PpResidencyInfo(),
            ),
          ),
        if (settingIsActive(
          "member_spiritual_and_social_background_section",
          "on",
        ))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_spiritual_social,
              icon2: 'assets/icon/icon_spiritualSocial.png',
              pp2: const PpSpiritualSocial(),
            ),
          ),
        if (settingIsActive("member_life_style_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_life_style,
              icon2: 'assets/icon/icon_lifeStyle.png',
              pp2: const PpLifeStyle(),
            ),
          ),
        if (settingIsActive("member_astronomic_information_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_astronomic_information,
              icon2: 'assets/icon/icon_astronomy.png',
              pp2: const PpAstronomicInfo(),
            ),
          ),
        if (settingIsActive("member_permanent_address_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_permanent_address,
              icon2: 'assets/icon/icon_permanentAddress.png',
              pp2: const PpPermanentAddress(),
            ),
          ),
        if (settingIsActive("member_family_information_section", "on"))
          _section(
            context,
            MyProfileListData(
              title2: loc.pp_family_information,
              icon2: 'assets/icon/icon_family.png',
              pp2: const PpFamilyInfo(),
            ),
          ),
      ],
    );
  }
}
