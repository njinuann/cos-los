import 'dart:async';

import 'package:nawiriapp/core/constants/Constants.dart';
import 'package:nawiriapp/core/encryption/encryption.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nawiriapp/core/local_storage/secure_storage.dart';
import 'package:nawiriapp/core/themes/responsive_config.dart';
import 'package:nawiriapp/features/auth/providers/idle_provider.dart';
import 'package:nawiriapp/features/customer/presentation/search_customer.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/reports/models/report_type.dart';
import 'package:nawiriapp/features/reports/presentation/loan_report_screen.dart';
import 'package:nawiriapp/features/stepper/loan_journey.dart';
import 'package:nawiriapp/features/workflow/process/models/applications_summary.dart';
import 'package:nawiriapp/features/workflow/process/presentation/applications_list_screen.dart';
import 'package:nawiriapp/features/workflow/process/provider/wf_provider.dart';
import 'package:provider/provider.dart';
import '../core/themes/app_theme.dart';
import '../core/utils/utils.dart';

class _ServiceItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ServiceItem(
      {required this.icon, required this.title, required this.onTap});
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userRole = "";
  String userName = "";
  bool _loadingUser = true;
  bool _initializing = true;

  final IdleService idleService = IdleService();
  final SecureStorage secureStorage = SecureStorage();

  List<ApplicationsSummary>? pendingApprovals;
  List<String> _permissions = [];

  DateTime? _lastBackPress;
  static const _doubleBackWindow = Duration(seconds: 2);

  Future<void> fetchUser() async {
    final userName = await secureStorage.getUserProfile();
    final roles = await secureStorage.getRoles();
    final permissions = await secureStorage.getPermissions();

    if (!mounted) return;

    setState(() {
      this.userName = userName ?? '';
      if (roles.isNotEmpty) {
        this.userRole = roles.first ?? '';
      }
      _loadingUser = false;
      _permissions = permissions;
    });
  }

  Future<void> initiateApp() async {
    try {
      await Future.wait([
        context.read<ProductProvider>().loadLoanProducts(),
        context.read<ApplicationProvider>().queryInitialData(),
        context.read<ApplicationProvider>().queryInitialData(),
      ]);
    }finally{
      if (mounted) {
        setState(() {
          _initializing = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUser();
    initiateApp();
  }

  String get _initials {
    if (userName.isEmpty) return "?";
    final parts = userName.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  bool hasPermission(String permission) {
    return _permissions.contains(permission);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 600;
    final isMediumScreen = screenWidth >= 600 && screenWidth < 1200;

    final horizontalPadding = isSmallScreen
        ? 20.0
        : isMediumScreen
            ? screenWidth * 0.1
            : screenWidth * 0.13;

    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();
        if (_lastBackPress != null &&
            now.difference(_lastBackPress!) < _doubleBackWindow) {
          SystemNavigator.pop();
          return false;
        }
        _lastBackPress = now;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Press back again to exit')),
        );
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              elevation: 0,
              backgroundColor: AppTheme.primaryColor,
              expandedHeight: isSmallScreen ? 96 : 110,
              automaticallyImplyLeading: false,
              systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.transparent,
                statusBarIconBrightness: Brightness.light,
              ),
              flexibleSpace: FlexibleSpaceBar(
                titlePadding: EdgeInsets.only(
                    left: horizontalPadding,
                    bottom: 16,
                    right: horizontalPadding),
                title: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Avatar(initials: _initials),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _loadingUser
                                ? "Welcome"
                                : (userName.isEmpty ? "Welcome" : userName),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          if (!_loadingUser && userRole.isNotEmpty)
                            Text(
                              userRole,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                background: Container(color: AppTheme.primaryColor),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: IconButton(
                    icon: const Icon(Icons.exit_to_app_outlined,
                        color: Colors.white),
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamedAndRemoveUntil("/login", (route) => false);
                    },
                  ),
                ),
              ],
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroCard(
                      onTap: () => SearchCustomerModal.show(
                          context, LoanJourney.application),
                    ),
                    const SizedBox(height: 32),
                    _Section(
                      title: "Customer Services",
                      accent: AppTheme.primaryColor,
                      items: [
                        if (hasPermission('CREATE_CUSTOMER'))
                          _ServiceItem(
                            icon: Icons.calculate_outlined,
                            title: "Create Customer",
                            onTap: () => Navigator.of(context)
                            .pushNamedAndRemoveUntil("/customer", (route) => false),
                          ),
                        if (hasPermission('VIEW_CUSTOMER'))
                          _ServiceItem(
                            icon: Icons.view_comfortable_outlined,
                            title: "View Customer",
                            onTap: () => Navigator.of(context)
                            .pushNamedAndRemoveUntil("/customer", (route) => false),
                          ),
                      ],
                    ),
              
                
                    _Section(
                      title: "Loan Services",
                      accent: AppTheme.primaryColor,
                      items: [
                        if (hasPermission('CREATE_LOAN'))
                        _ServiceItem(
                          icon: Icons.calculate_outlined,
                          title: "Loan Simulation",
                          onTap: () => SearchCustomerModal.show(
                              context, LoanJourney.simulation),
                        ),
                        if (hasPermission('VIEW_LOAN'))
                        _ServiceItem(
                          icon: Icons.search_outlined,
                          title: "Loan Enquiry",
                          onTap: () => SearchCustomerModal.show(
                              context, LoanJourney.enquiry),
                        ),
                        if (hasPermission('CREATE_LOAN'))
                        _ServiceItem(
                          icon: Icons.description_outlined,
                          title: "Loan Application",
                          onTap: () => SearchCustomerModal.show(
                              context, LoanJourney.application),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    _Section(
                      title: "Workflow",
                      accent: const Color(0xFF3C64EF),
                      items: [
                        if (hasPermission('APPROVE_LOAN'))
                        _ServiceItem(
                          icon: Icons.pending_actions_outlined,
                          title: "Pending Approvals",
                          onTap: () async {
                              final userId =(await secureStorage.getAuditLogId()).toString();
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (_, animation, __) =>
                                      ApplicationListScreen(
                                          title: 'Pending Approvals', userId: userId,),
                                  transitionsBuilder:
                                      (_, animation, __, child) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    );
                                  },
                                ),
                              );
                          },
                        ),
                        if (hasPermission('VIEW_CUSTOMER'))
                        _ServiceItem(
                          icon: Icons.folder_shared_outlined,
                          title: "My Applications",
                          onTap: () async {
                            final userId = (await secureStorage.getAuditLogId())
                                .toString();
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (_, animation, __) =>
                                    ApplicationListScreen(
                                      title: 'My Applications',
                                      userId: userId,),
                                transitionsBuilder:
                                    (_, animation, __, child) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: child,
                                  );
                                },
                              ),
                            );
                          }
                        ),
                        if (hasPermission('VIEW_LOAN'))
                        _ServiceItem(
                          icon: Icons.timeline_outlined,
                          title: "Application Tracking",
                          onTap: () => SearchCustomerModal.show(
                              context, LoanJourney.tracking),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    _Section(
                      title: "Operations",
                      accent: const Color(0xFF00A389),
                      items: [
                        if (hasPermission('CREATE_LOAN'))
                        _ServiceItem(
                          icon: Icons.article_outlined,
                          title: "Documents",
                          onTap: () => SearchCustomerModal.show(
                              context, LoanJourney.document),
                        ),
                        if (hasPermission('CREATE_LOAN'))
                        _ServiceItem(
                          icon: Icons.shield_outlined,
                          title: "Collateral",
                          onTap: () => SearchCustomerModal.show(
                              context, LoanJourney.collateral),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    _Section(
                      title: "Reports",
                      accent: const Color(0xFFE08A00),
                      items: [
                        _ServiceItem(
                          icon: Icons.pie_chart_outline,
                          title: "Pending Applications",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoanReportsScreen(
                                reportType: ReportType.pending,
                              ),
                            ),
                          ),
                        ),
                        _ServiceItem(
                          icon: Icons.insert_chart_outlined,
                          title: "Approved Applications",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoanReportsScreen(
                                reportType: ReportType.approved,
                              ),
                            ),
                          ),
                        ),
                        _ServiceItem(
                          icon: Icons.fact_check_outlined,
                          title: "Disbursed Loans",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoanReportsScreen(
                                reportType: ReportType.disbursed,
                              ),
                            ),
                          ),
                        ),
                        _ServiceItem(
                          icon: Icons.fact_check_outlined,
                          title: "Rejected Applications",
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoanReportsScreen(
                                reportType: ReportType.rejected,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    Center(
                      child: Opacity(
                        opacity: 0.6,
                        child: Image.asset(
                          "assets/icons/nw_logo.png",
                          height: 48,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small circular avatar with initials, used in the app bar.
class _Avatar extends StatelessWidget {
  final String initials;

  const _Avatar({required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.4), width: 1),
      ),
      child: Text(
        initials,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
      ),
    );
  }
}

/// The primary CTA card at the top of the home screen.
class _HeroCard extends StatelessWidget {
  final VoidCallback onTap;

  const _HeroCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.wvBlue, AppTheme.primaryColor, Color(0xFF0B1A3D)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.35),
            offset: const Offset(0, 10),
            blurRadius: 24,
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Subtle watermark icon instead of a competing background image
          Positioned(
            right: -10,
            top: -10,
            child: Icon(Icons.account_balance_outlined,
                size: 96, color: Colors.white.withOpacity(0.08)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Make a loan request",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "Easily collect KYC data and initiate loan requests on the go, streamlining the loan origination process.",
                style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                    height: 1.4),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_circle_outline,
                          size: 20, color: AppTheme.primaryColor),
                      const SizedBox(width: 8),
                      Text(
                        "Start credit application",
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A titled section with a horizontally-scrolling row of service tiles.
class _Section extends StatelessWidget {
  final String title;
  final Color accent;
  final List<_ServiceItem> items;

  const _Section(
      {required this.title, required this.accent, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF1A1A2E),
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 108,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) =>
                _ServiceTile(item: items[i], accent: accent),
          ),
        ),
      ],
    );
  }
}

/// A single service tile: colored icon badge + label, used inside a _Section.
class _ServiceTile extends StatelessWidget {
  final _ServiceItem item;
  final Color accent;

  const _ServiceTile({required this.item, required this.accent});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 92,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, color: accent, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              item.title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF3A3A4A)),
            ),
          ],
        ),
      ),
    );
  }
}
