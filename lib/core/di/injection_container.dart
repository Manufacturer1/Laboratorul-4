import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:http/http.dart' as http;

import '../../data/datasources/remote/recipe_api_service.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/repositories/recipe_repository_impl.dart';
import '../../domain/usecases/get_feed_data_usecase.dart';
import '../../domain/usecases/get_recipe_details_usecase.dart';
import '../../presentation/controllers/details_controller.dart';
import '../../presentation/controllers/home_controller.dart';

class DependencyInjection {
  static void init() {
    // External dependencies
    Get.lazyPut<http.Client>(() => http.Client());

    // Data sources
    Get.lazyPut<RecipeApiService>(
          () => RecipeApiService(client: Get.find<http.Client>()),
    );

    // Repositories
    Get.lazyPut<RecipeRepository>(
          () => RecipeRepositoryImpl(Get.find<RecipeApiService>()),
    );

    // Use cases
    Get.lazyPut<GetFeedDataUseCase>(
          () => GetFeedDataUseCase(Get.find<RecipeRepository>()),
    );
    Get.lazyPut<GetRecipeDetailsUseCase>(
          () => GetRecipeDetailsUseCase(Get.find<RecipeRepository>()),
        fenix: true
    );

    // Controllers
    Get.lazyPut<HomeController>(
          () => HomeController(Get.find<GetFeedDataUseCase>()),
    );
    Get.lazyPut<DetailsPageController>(
          () => DetailsPageController(Get.find<GetRecipeDetailsUseCase>()),
      fenix: true,
    );
  }
}