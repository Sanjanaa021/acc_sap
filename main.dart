import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:texora360/noTransPage.dart';
import 'package:texora360/routes/routes.dart';
import 'package:provider/provider.dart';
import 'package:texora360/service/api_constants.dart';
import 'package:texora360/service/service_locator.dart';
import 'package:texora360/service/sync_helper.dart';
import 'package:texora360/service/sync_init.dart'; 
import 'package:texora360/theme/theme_provider.dart';
import 'package:firebase_core/firebase_core.dart';


final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase app
  await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyA1vQ3tyZ6OLKqmMuEoOT6CuK7_-RcpR_A",
        projectId: "greenscan-8250a",
        storageBucket: "greenscan-8250a.appspot.com",
        messagingSenderId: "629566762925",
        appId: "1:629566762925:web:b9eaa81512d3503872fb24",
      ),
  );
    await SyncHelper.oneTimeCacheClear();
  ServiceLocator.I.init(moduleId: MODULE_ID);

 runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => ConnectivityProvider()),
      ],
      child: const MyApp(),
    ),
  );
}


// ✅ FIXED ConnectivityProvider
class ConnectivityProvider extends ChangeNotifier {
  bool _isOnline = true;
  bool get isOnline => _isOnline;

  ConnectivityProvider() {
    // ✅ Correct way to listen (fixed the cast issue)
    Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> results) {
      _isOnline = results.isNotEmpty && !results.contains(ConnectivityResult.none);
      notifyListeners();
    });
    
    _checkConnectivity();
  }

  Future<void> _checkConnectivity() async {
    final results = await Connectivity().checkConnectivity();
    _isOnline = results.isNotEmpty && !results.contains(ConnectivityResult.none);
    notifyListeners();
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
    @override
  void initState() {
    super.initState();
    SyncModels.init();
    // _initializeSyncService();
    _initializeServices();
  }
    Future<void> _initializeServices() async {
    // Wait for auth to be ready
    await Future.delayed(const Duration(seconds: 1));

    try {
      // Initialize sync status service (for bulk updates)
      // final syncService = ServiceLocator.I.syncStatusService;
      // await syncService.fetchInitialStatus();
      // await syncService.startListening();
      // debugPrint('✅ Sync status service initialized');

      // Initialize update stream service (for granular updates)
      final updateService = ServiceLocator.I.getUpdateStream(MODULE_ID);
      debugPrint('✅ [$MODULE_ID] Update stream service initialized');
    } catch (e) {
      debugPrint('❌ Failed to initialize services: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final connectivityProvider = Provider.of<ConnectivityProvider>(context); 

     final noTransitionTheme = themeProvider.themeData.copyWith(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: NoTransitionsBuilder(),
          TargetPlatform.iOS: NoTransitionsBuilder(),
          TargetPlatform.macOS: NoTransitionsBuilder(),
          TargetPlatform.windows: NoTransitionsBuilder(),
          TargetPlatform.linux: NoTransitionsBuilder(),
        },
      ),
      textSelectionTheme: TextSelectionThemeData(
          selectionColor: Colors.blue[100], // 🔵 Highlight color
          cursorColor: Colors.blue[100], // 🔵 Caret color
          selectionHandleColor: Colors.blue[100] // 🔵 Handle color
          ),
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'texora360',
      theme: noTransitionTheme,
      routerConfig: router,
      builder: (context, child) {
        return Column(
          children: [
            // ✅ Offline Banner
            if (!connectivityProvider.isOnline)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                color: Colors.red,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.wifi_off, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text(
                      'You are offline - No Internet Connection',
                      style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            Expanded(child: child ?? const SizedBox()),
          ],
        );
      },
    );
  }
}
