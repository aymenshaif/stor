import 'package:aymen/store/database/database_helper_merged.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'store/controllers/app_bindings.dart';
import 'store/screens/home_screen.dart';
import 'store/database/database_helper.dart';
import 'store/database/export_data.dart';
import 'store/localization/app_translations.dart';
import 'store/services/settings_service.dart';
import 'store/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  // Initialize SettingsService before runApp
  await Get.putAsync(() => SettingsService().init());

  final dbHelper = DatabaseHelper();
  await dbHelper.addSampleProducts();
  await dbHelper.addDefaultAdmin();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await DataExporter.exportAllDataToJson();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AppBindings(),
      title: "Store App",
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: SettingsService.to.themeMode,
      translations: AppTranslations(),
      localizationsDelegates: const [
        GlobalCupertinoLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      locale: SettingsService.to.locale,
      fallbackLocale: const Locale('ar'),
      home: HomeScreen(),
    );
  }
}
