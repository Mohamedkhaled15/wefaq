import 'package:wesall_app/core/ui/flutter_material.dart';
import 'package:wesall_app/components/common_app_bar.dart';
import 'package:wesall_app/components/common_widget.dart';
import 'package:wesall_app/components/my_images.dart';
import 'package:wesall_app/const/my_theme.dart';
import 'package:wesall_app/const/style.dart';
import 'package:wesall_app/helpers/aiz_route.dart';
import 'package:wesall_app/screens/core.dart';

import 'guardian_add_screen.dart';
import 'guardian_middleware.dart';
import 'guardian_state.dart';

class GuardianScreen extends StatefulWidget {
  const GuardianScreen({super.key});

  @override
  State<GuardianScreen> createState() => _GuardianScreenState();
}

class _GuardianScreenState extends State<GuardianScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, GuardianState>(
      converter: (store) => store.state.guardianState!,
      onInit: (store) {
        store.dispatch(getMyGuardianMiddleware());
        store.dispatch(getRequestsMiddleware());
        store.dispatch(getMyRequestsMiddleware());
      },
      builder: (_, state) {
        return Scaffold(
          key: _scaffoldKey,
          appBar: CommonAppBar(text: 'ولي الأمر').build(context),
          body: Column(
            children: [
              Container(
                color: Colors.white,
                child: TabBar(
                  controller: _tabController,
                  labelColor: MyTheme.app_accent_color,
                  unselectedLabelColor: MyTheme.gull_grey,
                  indicatorColor: MyTheme.app_accent_color,
                  labelStyle: Styles.bold_arsenic_14,
                  unselectedLabelStyle: Styles.regular_gull_grey_12,
                  tabs: const [
                    Tab(text: 'ولي الأمر'),
                    Tab(text: 'الطلبات الواردة'),
                    Tab(text: 'طلباتي'),
                  ],
                ),
              ),
              Expanded(
                child:
                    state.isFetching == true
                        ? CommonWidget.circularIndicator
                        : TabBarView(
                          controller: _tabController,
                          children: [
                            _buildMyGuardianTab(state),
                            _buildIncomingRequestsTab(state),
                            _buildMyRequestsTab(state),
                          ],
                        ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMyGuardianTab(GuardianState state) {
    final guardian = state.myGuardian;

    if (guardian == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shield_outlined, size: 64, color: MyTheme.gull_grey),
            const SizedBox(height: 16),
            Text('ليس لديك ولي أمر حالياً', style: Styles.regular_gull_grey_12),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                AIZRoute.push(context, const GuardianAddScreen());
              },
              icon: const Icon(Icons.add, size: 18),
              label: const Text('إضافة ولي أمر'),
              style: ElevatedButton.styleFrom(
                backgroundColor: MyTheme.app_accent_color,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: SizedBox(
                      width: 80,
                      height: 80,
                      child: MyImages.normalImage(guardian.photo ?? ''),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${guardian.firstName ?? ''} ${guardian.lastName ?? ''}',
                    style: Styles.bold_arsenic_14,
                  ),
                  if (guardian.email != null) ...[
                    const SizedBox(height: 4),
                    Text(guardian.email!, style: Styles.regular_gull_grey_12),
                  ],
                  if (guardian.phone != null) ...[
                    const SizedBox(height: 4),
                    Text(guardian.phone!, style: Styles.regular_gull_grey_12),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                _showRemoveGuardianDialog(context);
              },
              icon: const Icon(Icons.remove_circle_outline, size: 18),
              label: const Text('إزالة الوصي'),
              style: ElevatedButton.styleFrom(
                backgroundColor: MyTheme.failure,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomingRequestsTab(GuardianState state) {
    final requests = state.requests ?? [];

    if (requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: MyTheme.gull_grey),
            const SizedBox(height: 16),
            Text('لا توجد طلبات واردة', style: Styles.regular_gull_grey_12),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) => _buildIncomingRequestCard(requests[i]),
    );
  }

  Widget _buildIncomingRequestCard(dynamic request) {
    final user = request.requester ?? request;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: MyImages.normalImage(user.photo ?? ''),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${user.firstName ?? ''} ${user.lastName ?? ''}',
                        style: Styles.bold_arsenic_14,
                      ),
                      if (request.relation != null)
                        Text(
                          request.relation!,
                          style: Styles.regular_gull_grey_12,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      store.dispatch(
                        respondToRequestMiddleware(
                          requestId: request.id!,
                          status: 'approved',
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MyTheme.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('قبول'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      store.dispatch(
                        respondToRequestMiddleware(
                          requestId: request.id!,
                          status: 'rejected',
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MyTheme.failure,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text('رفض'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyRequestsTab(GuardianState state) {
    final myRequests = state.myRequests ?? [];

    if (myRequests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.send_outlined, size: 64, color: MyTheme.gull_grey),
            const SizedBox(height: 16),
            Text('لم ترسل أي طلبات بعد', style: Styles.regular_gull_grey_12),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: myRequests.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) => _buildMyRequestCard(myRequests[i]),
    );
  }

  Widget _buildMyRequestCard(dynamic request) {
    final user = request.guardian ?? request;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: MyImages.normalImage(user.photo ?? ''),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${user.firstName ?? ''} ${user.lastName ?? ''}',
                        style: Styles.bold_arsenic_14,
                      ),
                      if (request.relation != null)
                        Text(
                          request.relation!,
                          style: Styles.regular_gull_grey_12,
                        ),
                    ],
                  ),
                ),
                _buildStatusChip(request.status),
              ],
            ),
            if (request.status == 'pending') ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    _showCancelRequestDialog(context, request.id!);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: MyTheme.failure,
                    side: BorderSide(color: MyTheme.failure),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('إلغاء الطلب'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String? status) {
    Color chipColor;
    String chipText;

    switch (status) {
      case 'approved':
        chipColor = MyTheme.green;
        chipText = 'مقبول';
        break;
      case 'rejected':
        chipColor = MyTheme.failure;
        chipText = 'مرفوض';
        break;
      default:
        chipColor = MyTheme.app_accent_color;
        chipText = 'قيد الانتظار';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: chipColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: chipColor),
      ),
      child: Text(
        chipText,
        style: TextStyle(
          color: chipColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showRemoveGuardianDialog(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('إزالة الوصي'),
            content: const Text('هل أنت متأكد من إزالة الوصي؟'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  store.dispatch(removeGuardianMiddleware());
                },
                child: Text('إزالة', style: TextStyle(color: MyTheme.failure)),
              ),
            ],
          ),
    );
  }

  void _showCancelRequestDialog(BuildContext context, int requestId) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('إلغاء الطلب'),
            content: const Text('هل أنت متأكد من إلغاء هذا الطلب؟'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('لا'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  store.dispatch(cancelRequestMiddleware(requestId));
                },
                child: Text('نعم', style: TextStyle(color: MyTheme.failure)),
              ),
            ],
          ),
    );
  }
}
