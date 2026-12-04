import 'package:nawiriapp/core/config/appconfig_provider.dart';
import 'package:nawiriapp/core/local_storage/secure_storage.dart';
import 'package:nawiriapp/core/network/api_client.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/core/utils/app_life_cycle_observer.dart';
import 'package:nawiriapp/features/auth/data/auth_repository.dart';
import 'package:nawiriapp/features/auth/data/auth_service.dart';
import 'package:nawiriapp/features/auth/presentation/change_password.dart';
import 'package:nawiriapp/features/auth/presentation/login.dart';
import 'package:nawiriapp/features/version/presentation/startup_screen.dart';
import 'package:nawiriapp/features/auth/providers/auth_provider.dart';
import 'package:nawiriapp/features/auth/providers/idle_provider.dart';
import 'package:nawiriapp/features/customer/data/customer_repository.dart';
import 'package:nawiriapp/features/customer/data/customer_service.dart';
import 'package:nawiriapp/features/customer/providers/CustomerProvider.dart';
import 'package:nawiriapp/features/documents/data/document_repository.dart';
import 'package:nawiriapp/features/documents/data/document_service.dart';
import 'package:nawiriapp/features/documents/provider/document_provider.dart';
import 'package:nawiriapp/features/loans/application/data/application_repository.dart';
import 'package:nawiriapp/features/loans/application/data/application_service.dart';
import 'package:nawiriapp/features/loans/application/provider/application_provider.dart';
import 'package:nawiriapp/features/loans/collateral/provider/collateral_provider.dart';
import 'package:nawiriapp/features/loans/collateral/data/collateral_repository.dart';
import 'package:nawiriapp/features/loans/collateral/data/collateral_service.dart';
import 'package:nawiriapp/features/loans/simulation/data/simulation_repository.dart';
import 'package:nawiriapp/features/loans/simulation/data/simulation_service.dart';
import 'package:nawiriapp/features/loans/simulation/provider/simulation_provider.dart';
import 'package:nawiriapp/features/loans/tracking/data/tracking_repository.dart';
import 'package:nawiriapp/features/loans/tracking/data/tracking_service.dart';
import 'package:nawiriapp/features/loans/tracking/provider/tracking_provider.dart';
import 'package:nawiriapp/features/products/data/product_repository.dart';
import 'package:nawiriapp/features/products/data/product_service.dart';
import 'package:nawiriapp/features/products/provider/product_provider.dart';
import 'package:nawiriapp/features/reports/data/report_repository.dart';
import 'package:nawiriapp/features/reports/data/report_service.dart';
import 'package:nawiriapp/features/reports/provider/report_provider.dart';
import 'package:nawiriapp/features/version/data/version_repository.dart';
import 'package:nawiriapp/features/version/data/version_service.dart';
import 'package:nawiriapp/features/version/models/version_check_result.dart';
import 'package:nawiriapp/features/version/presentation/update_version.dart';
import 'package:nawiriapp/features/version/provider/version_provider.dart';
import 'package:nawiriapp/features/workflow/detail/data/detail_repository.dart';
import 'package:nawiriapp/features/workflow/detail/data/detail_service.dart';
import 'package:nawiriapp/features/workflow/detail/provider/detail_provider.dart';
import 'package:nawiriapp/features/workflow/process/data/wf_repository.dart';
import 'package:nawiriapp/features/workflow/process/data/wf_service.dart';
import 'package:nawiriapp/features/workflow/process/provider/wf_provider.dart';
import 'package:nawiriapp/features/home_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:nawiriapp/screens/main/customer_control/customer_creation.dart';
import 'package:nawiriapp/screens/main/customer_control/customer_creation_ai.dart';
import 'package:provider/provider.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  final secureStorage = SecureStorage();

  /*GHOSTED final apiClient = ApiClient(
    baseUrl: 'https://90c7-197-248-86-106.ngrok-free.app/los/api/v1',
    client: http.Client(),
    secureStorage: secureStorage,
  );*/
  final apiClient = ApiClient(
    baseUrl: 'http://10.0.2.2:8080/los/api/v1',
    client: http.Client(),
    secureStorage: secureStorage,
  );
  final appConfig = AppConfigProvider(
      apiClient: apiClient
  );

  final authRepository = AuthRepository(service: AuthService(apiClient: apiClient), secureStorage: secureStorage,);
  final versionRepository = VersionRepository(versionService: VersionService(apiClient: apiClient));
  final productRepository = ProductRepository(productService: ProductService(apiClient: apiClient));
  final applicationRepository = ApplicationRepository(applicationService: ApplicationService(apiClient: apiClient));
  final customerRepository = CustomerRepository(customerService: CustomerService(apiClient: apiClient));
  final collateralRepository = CollateralRepository(collateralService: CollateralService(apiClient: apiClient));
  final simulationRepository = SimulationRepository(simulationService: SimulationService(apiClient: apiClient));
  final wfRepository = WfRepository(wfService: WfService(apiClient: apiClient));
  final detailRepository = DetailRepository(detailService: DetailService(apiClient: apiClient));
  final trackingRepository = TrackingRepository(trackingService: TrackingService(apiClient: apiClient));
  final reportRepository = ReportRepository(reportService: ReportService(apiClient: apiClient));
  final documentRepository = DocumentRepository(documentService: DocumentService(apiClient: apiClient));
  final idleService = IdleService();
  final versionProvider = VersionProvider(versionRepository: versionRepository);
  await versionProvider.checkVersion();

  //runApp(MyApp(navigatorKey: navigatorKey, idleService: idleService));
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appConfig),
        Provider<IdleService>.value(value: idleService,),
        ChangeNotifierProvider.value(value: versionProvider),
        ChangeNotifierProvider(create: (_) => SimulationProvider(simulationRepository: simulationRepository)),
        ChangeNotifierProvider(create: (_) => ProductProvider(productRepository: productRepository)),
        ChangeNotifierProvider(create: (_) => CustomerProvider(customerRepository: customerRepository)),
        ChangeNotifierProvider(create: (_) => ApplicationProvider(applicationRepository: applicationRepository)),
        ChangeNotifierProvider(create: (_) => AuthProvider(authRepository: authRepository, secureStorage: secureStorage)),
        ChangeNotifierProvider(create: (_) => CollateralProvider(collateralRepository: collateralRepository)),
        ChangeNotifierProvider(create: (_) => WfProvider(wfRepository: wfRepository)),
        ChangeNotifierProvider(create: (_) => DetailProvider(detailRepository: detailRepository)),
        ChangeNotifierProvider(create: (_)=> TrackingProvider(trackingRepository: trackingRepository)),
        ChangeNotifierProvider(create: (_) => ReportProvider(reportRepository: reportRepository)),
        ChangeNotifierProvider(create: (_) => DocumentProvider(documentRepository: documentRepository)),
      ],
      child: AppLifecycleObserver(
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (_) => idleService.reset(),
          onPointerMove: (_) => idleService.reset(),
          onPointerUp: (_) => idleService.reset(),
          child: MyApp(navigatorKey: navigatorKey, idleService: idleService),
        ),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  final IdleService idleService;

  const MyApp({super.key, required this.navigatorKey, required this.idleService});

  @override
  Widget build(BuildContext context) {
    print("[MAGIK_CHeck]CONTEXT TEST ${VersionProvider}");
    final provider = context.watch<VersionProvider>();
    if (provider.loading) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
    if (provider.error != null) {
      return MaterialApp(
        navigatorKey: navigatorKey,
        home: Scaffold(
          body: Center(
            child: Text(provider.error!),
          ),
        ),
      );
    }
    
    return MaterialApp(
        navigatorKey: navigatorKey,
          title: 'Orbit Lite',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.themeData(context),
          themeMode: ThemeMode.light,
         //GHOSTED initialRoute: '/startup',
         initialRoute: '/startup',
         //home: provider.version!.updateRequired ? UpdateVersion() : const LoginScreen(),
          routes: {
            '/startup': (_) => const StartupScreen(),
            '/home': (context) => const HomePage(),
            '/login': (context) => const LoginScreen(),
            '/change/password': (context) => const ChangePasswordScreen(),
            '/customer': (context) => const CustomerScreen(),
            '/customer_ai': (context) => const FortuneApp()
          });
  }
}
