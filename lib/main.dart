import 'package:easacc_task/screens/loginScreen.dart';
import 'package:easacc_task/screens/settingsScreen.dart';
import 'package:easacc_task/screens/webViewScreen.dart';
import 'package:easacc_task/services/auth-service.dart';
import 'package:easacc_task/services/device_service.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => DeviceService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Easacc',
        theme: ThemeData(
          primaryColor: Color(0xFF0B74FF),
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: true,
          fontFamily: 'Inter', // Replace with your Arabic font if needed
        ),
        initialRoute: '/',
        routes: {
          "/" : (context) => LoginScreen(),
          '/settings': (context) => SettingsScreen(),
          '/webview': (context) => WebViewScreen(),
        },
      ),
    );
  }
}
