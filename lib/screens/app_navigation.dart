import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/helpers/connectivity_helper.dart';
import 'package:wesall_app/helpers/get_context.dart';
import 'package:wesall_app/l10n/app_localizations.dart';
import 'package:wesall_app/middleware/app_check_middleware.dart';
import 'package:wesall_app/redux/libs/common/common_states_middleware.dart';
import 'package:wesall_app/redux/libs/drop_down/profile_dropdown_middleware.dart';
import 'package:wesall_app/screens/account/account.dart';
import 'package:wesall_app/screens/auth/signin/signin.dart';
import 'package:wesall_app/screens/chat/chat_list.dart';
import 'package:wesall_app/screens/core.dart';
import 'package:wesall_app/screens/home_pages/explore/explore.dart';
import 'package:wesall_app/screens/home_pages/home/home.dart';
import 'package:wesall_app/screens/home_pages/home_without_login.dart';

import '../helpers/push_notification_service.dart';
import '../helpers/shared_pref.dart';
import '../main.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    SystemHelper.context = context;
    _initializeApp();
    store.dispatch(appCheckMiddleware());
    Future.delayed(const Duration(milliseconds: 1), () async {
      await PushNotificationService().initNotifications();
    });
  }

  void _initializeApp() {
    ConnectivityHelper().abortIfNotConnected(context, _onConnectivityChange);
    final profileDropdownData =
        store.state.manageProfileCombineState?.profiledropdownResponseData;
    if (profileDropdownData?.result != true) {
      store.dispatch(profiledropdownMiddleware());
    }

    if (store.state.commonState?.countries?.isEmpty ?? true) {
      store.dispatch(commonStateCountryMiddleware());
    }
  }

  void _onConnectivityChange(value) {
    ConnectivityHelper().abortIfNotConnected(context, _onConnectivityChange);
  }

  void onTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _currentIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (_currentIndex != 0) {
          setState(() {
            _currentIndex = 0;
          });
        }
      },
      child: Scaffold(
        body: _buildBody(),
        bottomNavigationBar: SizedBox(
          // height: 75,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: _currentIndex,
            backgroundColor: MyTheme.zircon,
            selectedItemColor: MyTheme.app_accent_color,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
            unselectedItemColor: MyTheme.storm_grey,
            selectedFontSize: 12.0,
            unselectedFontSize: 12.0,
            onTap: onTapped,
            items: [
              _buildBottomNavigationBarItem(
                icon: 'assets/icon/icon_members.png',
                label: AppLocalizations.of(context)!.common_active_members,
              ),
              _buildBottomNavigationBarItem(
                icon: 'assets/icon/icon_explore.png',
                label: AppLocalizations.of(context)!.common_active_explore,
              ),
              _buildBottomNavigationBarItem(
                icon: 'assets/icon/icon_chat.png',
                label: AppLocalizations.of(context)!.common_active_chat,
              ),
              _buildBottomNavigationBarItem(
                icon: 'assets/icon/icon_account.png',
                label: AppLocalizations.of(context)!.common_active_account,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_currentIndex == 0) {
      return SharedPref().isLoggedIn ? Home() : const HomeWithoutLogin();
    } else if (_currentIndex == 1) {
      return Explore();
    } else if (_currentIndex == 2) {
      return SharedPref().isLoggedIn
          ? ChatList(backButtonAppearance: false)
          : Login();
    } else if (_currentIndex == 3) {
      return SharedPref().isLoggedIn ? const Account() : Login();
    }
    return const SizedBox.shrink();
  }

  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required String icon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ImageIcon(AssetImage(icon), size: 18.0),
      ),
      label: label,
    );
  }
}
