import '../entities/category_entity.dart';
import '../entities/new_recipe_entity.dart';
import '../entities/recipe_details_entity.dart';
import '../entities/recipe_entity.dart';
import '../entities/user_entity.dart';

abstract class RecipeRepository {
  Future<UserEntity> getUser();
  Future<List<CategoryEntity>> getCategories();
  Future<List<RecipeEntity>> getRecipes();
  Future<List<NewRecipeEntity>> getNewRecipes();
  Future<RecipeDetailsEntity> getRecipeDetails();
}