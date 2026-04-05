import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'app/theme/app_theme.dart';
import 'app/routes/app_routes.dart';
import 'app/routes/app_pages.dart';
import 'app/bindings/initial_binding.dart';
import 'core/constants/app_constants.dart';
import 'features/profile/controllers/profile_controller.dart';
import 'core/services/notification_service.dart';
import 'core/localization/app_translations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.init();

  final prefs = await SharedPreferences.getInstance();
  final hasOnboarded = prefs.getBool(AppConstants.keyOnboarded) ?? false;
  final isLoggedIn = prefs.getBool(AppConstants.keyLoggedIn) ?? false;

  String initialRoute = AppRoutes.onboarding;
  if (hasOnboarded) {
    initialRoute = isLoggedIn ? AppRoutes.main : AppRoutes.login;
  }

  runApp(
    DevicePreview(                    // ← WRAP HERE
      enabled: !kReleaseMode,
      builder: (context) => MyApp(initialRoute: initialRoute),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;

  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      init: ProfileController(),
      builder: (profileCtrl) {
        return GetMaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.light,
          initialBinding: InitialBinding(),
          initialRoute: initialRoute,
          getPages: AppPages.pages,
          defaultTransition: Transition.cupertino,
          
          // Localization
          translations: AppTranslations(),
          locale: profileCtrl.getLocale(),
          fallbackLocale: const Locale('en', 'US'),

          // Device Preview
          useInheritedMediaQuery: true,
          builder: DevicePreview.appBuilder,
        );
      },
    );
  }
}