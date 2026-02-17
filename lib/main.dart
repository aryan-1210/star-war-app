import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:star_wars_app/characters/binding/characters_binding.dart';
import 'package:star_wars_app/characters/view/characters_view.dart';
import 'package:star_wars_app/helper/colors.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StarWarsApp());
}

class StarWarsApp extends StatelessWidget {
  const StarWarsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Star Wars App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: AppColor.BLUE,
        scaffoldBackgroundColor: AppColor.BLACK,

        // Fixed: use CardThemeData (not CardTheme)
        cardTheme: CardThemeData(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          color: AppColor.LIGHT_BLACK,
          clipBehavior: Clip.antiAlias,
          surfaceTintColor: Colors.transparent,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: AppColor.BLACK,
          foregroundColor: AppColor.BLUE,
          elevation: 0,
          centerTitle: true,
        ),

        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
          bodyMedium: TextStyle(
            color: AppColor.WHITE,
          ),
        ),

        colorScheme: ColorScheme.fromSeed(
          seedColor:AppColor.BLUE,
          brightness: Brightness.dark,
          primary: AppColor.BLUE,
          surface: AppColor.LIGHT_BLACK,
        ),
      ),
      home: const CharacterView(),
      initialBinding: CharacterBinding(),
    );
  }
}