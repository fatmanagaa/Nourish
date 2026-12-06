import 'package:nourish/core/data/repository/favourite_meal_repository.dart';
import 'package:nourish/features/add_meal/domain/entity/meal_entity.dart';

class GetFavouriteMealsUsecase {
  final FavouriteMealRepository _favouriteMealRepository;

  GetFavouriteMealsUsecase(this._favouriteMealRepository);

  Future<List<MealEntity>> getAllFavourites() async {
    return _favouriteMealRepository.getAllFavourites();
  }

  Future<bool> isFavourite(MealEntity meal) async {
    return _favouriteMealRepository.isFavourite(meal);
  }

  /// Fires whenever a favourite is added or removed, or a starred custom
  /// meal or recipe is edited.
  Stream<void> watchFavourites() => _favouriteMealRepository.watchFavourites();
}
