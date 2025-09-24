import 'package:cometchat_chat_uikit/cometchat_chat_uikit.dart';
import 'package:e_commerce_app/feature/login/otp_screen/otp_provider/otp_provider.dart';
import 'package:e_commerce_app/shared/localization/App_localization.dart';
import 'package:e_commerce_app/shared/localization/localprovider.dart';
import 'package:e_commerce_app/shared/notifications/notifications_Page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:e_commerce_app/shared/search_app/search.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'feature/home_screen/methods/cart_providers.dart';
import 'feature/home_screen/methods/functions.dart';
import 'feature/settings/dark_mode.dart';
import 'feature/splash/splash.dart';

// 🌙 Theme Provider
// class ThemeProvider extends ChangeNotifier {
//   bool _isDark = false;
//
//   bool get isDark => _isDark;
//
//   ThemeData get themeData => _isDark ? _darkTheme : _lightTheme;
//
//   void toggleTheme() {
//     _isDark = !_isDark;
//     notifyListeners();
//   }
//
//   // 🎨 Light Theme
//   final ThemeData _lightTheme = ThemeData(
//     brightness: Brightness.light,
//     primarySwatch: Colors.deepPurple,
//     appBarTheme: AppBarTheme(
//       backgroundColor: Colors.deepPurple,
//       foregroundColor: Colors.white,
//     ),
//     cardColor: Colors.white,
//     scaffoldBackgroundColor: Colors.grey[100],
//   );
//
//   // 🌙 Dark Theme
//   final ThemeData _darkTheme = ThemeData(
//     brightness: Brightness.dark,
//     primarySwatch: Colors.deepPurple,
//     appBarTheme: AppBarTheme(
//       backgroundColor: Colors.black,
//       foregroundColor: Colors.white,
//     ),
//     cardColor: Colors.grey[900],
//     scaffoldBackgroundColor: Colors.black,
//   );
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  final cartProvider = CartProvider();
  await cartProvider.loadCartFromPrefs();
  UIKitSettings uiKitSettings = (UIKitSettingsBuilder()
    ..appId = "1669241f31dd7f2aa"
    ..region = "us"
    ..authKey = "532168f113f420aa7c1c999bab75762a8453bd92"
  ).build();

  await CometChatUIKit.init(uiKitSettings: uiKitSettings);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => cartProvider),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final provider = Provider.of<LocaleProvider>(context);
    // return Consumer<ThemeProvider>(
    //   builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          themeMode: themeProvider.themeMode,
          theme: ThemeData.light().copyWith(
            appBarTheme:  AppBarTheme(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: Colors.deepOrange,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              unselectedIconTheme: IconThemeData(
                color: Colors.blueGrey
              )
            )
          ),
          darkTheme: ThemeData.dark().copyWith(
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
            ),
              bottomNavigationBarTheme:  BottomNavigationBarThemeData(
                  unselectedIconTheme: IconThemeData(
                      color: Colors.teal[100],
                  )
              ),
            cardTheme: CardTheme(
              color: Colors.grey[900],
              shadowColor: Colors.black54,
              shape: BeveledRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              )
            ),
          ),
          locale: provider.locale,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          home: SplashScreen(),
        );
      }

  }


