import 'package:aymen/store/database/database_helper_merged.dart';

import 'store/constanes/constans.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'store/controllers/app_bindings.dart';
import 'store/screens/home_screen.dart';
import 'store/screens/home_screen_store.dart';
import 'store/database/database_helper.dart';
import 'store/database/export_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Disable runtime font fetching to avoid network failures on startup
  GoogleFonts.config.allowRuntimeFetching = false;
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  final dbHelper = DatabaseHelper();
  await dbHelper.addSampleProducts();
  await dbHelper.addDefaultAdmin();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
                  );
  // Export data to JSON for migration to Firebase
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
      theme: ThemeData(
        textTheme: GoogleFonts.almaraiTextTheme(Theme.of(context).textTheme),
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
        primaryColor: kPrimaryColor,
      ),
      localizationsDelegates: [
        GlobalCupertinoLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      locale: const Locale('ar'),
      home: HomeScreen(),
    );
  }
}
