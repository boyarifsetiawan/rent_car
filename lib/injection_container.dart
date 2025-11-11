import 'package:get_it/get_it.dart';
import 'package:rent_car/data/datasources/car_remote_data_source.dart';
import 'package:rent_car/data/repositories/car_repository_impl.dart';
import 'package:rent_car/domain/repositories/car_repository.dart';
import 'package:rent_car/domain/usecases/get_cars.dart';
import 'package:rent_car/presentation/bloc/car_bloc.dart';

GetIt getIt = GetIt.instance;

void initInjection() {
  try {
    getIt.registerLazySingleton<CarRemoteDataSource>(
      () => CarRemoteDataSourceImpl(),
    );
    getIt.registerLazySingleton<CarRepository>(
      () =>
          CarRepositoryImpl(carRemoteDataSource: getIt<CarRemoteDataSource>()),
    );
    getIt.registerLazySingleton<GetCars>(() => GetCars(getIt<CarRepository>()));
    getIt.registerFactory(() => CarBloc(getCars: getIt<GetCars>()));
  } catch (e) {
    throw e;
  }
}
