import 'package:nourish/core/data/repository/recipe_repository.dart';
import 'package:nourish/core/domain/entity/recipe_entity.dart';

class GetAllRecipesUseCase {
  final RecipeRepository _repository;

  GetAllRecipesUseCase(this._repository);

  List<RecipeEntity> getAll() => _repository.getAllRecipes();
}
