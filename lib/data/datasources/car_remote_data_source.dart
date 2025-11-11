import 'package:rent_car/data/models/car.dart';

abstract class CarRemoteDataSource {
  Future<List<Car>> getCars();
}

Map<String, dynamic> _response = {
  "message": "success",
  "data": [
    {
      "model": "Toyota Avanza",
      "distance": 12500.5,
      "fuel_capacity": 45.0,
      "price_per_hour": 100000.0,
    },
    {
      "model": "Honda Civic",
      "distance": 32000.0,
      "fuel_capacity": 47.0,
      "price_per_hour": 150000.0,
    },
    {
      "model": "Suzuki Ertiga",
      "distance": 21000.0,
      "fuel_capacity": 42.0,
      "price_per_hour": 120000.0,
    },
    {
      "model": "Daihatsu Xenia",
      "distance": 18500.0,
      "fuel_capacity": 40.0,
      "price_per_hour": 110000.0,
    },
    {
      "model": "Mitsubishi Xpander",
      "distance": 25000.0,
      "fuel_capacity": 48.0,
      "price_per_hour": 140000.0,
    },
    {
      "model": "Nissan Livina",
      "distance": 27000.0,
      "fuel_capacity": 46.0,
      "price_per_hour": 135000.0,
    },
    {
      "model": "Toyota Innova",
      "distance": 30000.0,
      "fuel_capacity": 55.0,
      "price_per_hour": 160000.0,
    },
    {
      "model": "Honda BR-V",
      "distance": 22000.0,
      "fuel_capacity": 50.0,
      "price_per_hour": 130000.0,
    },
    {
      "model": "Wuling Confero",
      "distance": 15000.0,
      "fuel_capacity": 42.0,
      "price_per_hour": 90000.0,
    },
    {
      "model": "Hyundai Stargazer",
      "distance": 12000.0,
      "fuel_capacity": 48.0,
      "price_per_hour": 145000.0,
    },
  ],
};

class CarRemoteDataSourceImpl extends CarRemoteDataSource {
  CarRemoteDataSourceImpl();

  @override
  Future<List<Car>> getCars() async {
    Future.delayed(Duration(seconds: 2));

    List<Map<String, dynamic>> data = await _response['data'];

    List<Car> carList = data.map((e) => Car.fromMap(e)).toList();

    return carList;
  }
}
