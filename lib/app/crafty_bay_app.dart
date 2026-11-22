import 'package:ecom_craftybey/app/app_theme.dart';
import 'package:ecom_craftybey/app/providers/local_provider.dart';
import 'package:ecom_craftybey/app/providers/theme_mode_provider.dart';
import 'package:ecom_craftybey/app/routers.dart';
import 'package:ecom_craftybey/features/shared/providers/main_nav_holder_provider.dart';
import 'package:ecom_craftybey/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import '../features/auth/presentation/screens/splash_screen.dart';


class CraftyBayApp extends StatefulWidget {
  const CraftyBayApp({super.key});

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  State<CraftyBayApp> createState() => _CraftyBayAppState();
}

class _CraftyBayAppState extends State<CraftyBayApp> {
  final ThemeModeProvider _themeModeProvider = ThemeModeProvider();
  final LocalProvider _localProvider=LocalProvider();
  
  @override
  void initState() {
    _themeModeProvider.setDefaultThemeMode();
    _localProvider.setDefaultLocal();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
       ChangeNotifierProvider.value(value: _themeModeProvider),
        ChangeNotifierProvider.value(value: _localProvider),
        ChangeNotifierProvider(create: (_) => MainNavHolderProvider())
      ],
      child: Consumer<LocalProvider>(
        builder: (context,localProvider,_) {
          return Consumer<ThemeModeProvider>(
            builder: (context, themeProvider,_){
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                navigatorKey:CraftyBayApp.navigatorKey,
              title:"Crafty Bay",
              initialRoute: SplashScreen.name,
              onGenerateRoute:AppRoutes.onGenerateRoute,
              theme: AppTheme.lightThem,
              darkTheme: AppTheme.darkTheme,
              themeMode:themeProvider.themeMode,
                localizationsDelegates: [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales:localProvider.supportedLocal,
                locale:localProvider.currentLocal,
            );
            },
          );
        }
      ),
    );
  }
}
