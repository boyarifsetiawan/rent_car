import 'package:rent_car/data/datasources/car_remote_data_source.dart';
import 'package:rent_car/data/models/car.dart';
import 'package:rent_car/domain/repositories/car_repository.dart';

class CarRepositoryImpl extends CarRepository {
  final CarRemoteDataSource carRemoteDataSource;
  //datasource
  CarRepositoryImpl({required this.carRemoteDataSource});

  @override
  Future<List<Car>> fetchCar() {
    return carRemoteDataSource.getCars();
  }
}
