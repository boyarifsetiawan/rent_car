import 'package:rent_car/data/models/car.dart';
import 'package:rent_car/domain/repositories/car_repository.dart';

class GetCars {
  final CarRepository carRepository;

  GetCars(this.carRepository);

  Future<List<Car>> call() async {
    return await carRepository.fetchCar();
  }
}
