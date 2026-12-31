import 'package:nourish/features/home/domain/repository/water_intake_repository.dart';
import 'package:nourish/features/home/domain/entity/water_intake_entity.dart';

class AddWaterIntakeUsecase {
  final WaterIntakeRepository _waterIntakeRepository;

  AddWaterIntakeUsecase(this._waterIntakeRepository);

  Future<void> addEntry(WaterIntakeEntity entry) async {
    await _waterIntakeRepository.addEntry(entry);
  }
}
