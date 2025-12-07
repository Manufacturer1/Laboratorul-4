import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipee_app/domain/usecases/get_recipe_details_usecase.dart';
import 'package:recipee_app/presentation/controllers/details_controller.dart';
import 'package:recipee_app/presentation/views/pages/home_page.dart';
import 'package:recipee_app/presentation/views/pages/recipe_details_page.dart';
import 'package:recipee_app/presentation/views/widget_tree.dart';
import '../../core/di/injection_container.dart';

void main() {
  // Initialize controller globally
  DependencyInjection.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/',
          page: () => const HomePage(),
        ),
        GetPage(name: '/recipe_details', page: () => RecipeDetailsPage(),
    binding: BindingsBuilder(() {
    Get.lazyPut<DetailsPageController>(
    () => DetailsPageController(Get.find<GetRecipeDetailsUseCase>()));
    })),
      ],
      theme: ThemeData(
        textTheme:
        GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.white,
          brightness: Brightness.light,
        ),
      ),
      home: const WidgetTree(),
    );
  }
}
