import 'package:rent_car/data/models/car.dart';

abstract class CarRepository {
  Future<List<Car>> fetchCar();
}
