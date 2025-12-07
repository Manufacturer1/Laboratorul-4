import '../entities/recipe_details_entity.dart';
import '../repositories/recipe_repository.dart';

class GetRecipeDetailsUseCase {
  final RecipeRepository _repository;

  GetRecipeDetailsUseCase(this._repository);

  Future<RecipeDetailsEntity> call() async {
    return await _repository.getRecipeDetails();
  }
}