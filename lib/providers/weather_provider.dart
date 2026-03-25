import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService();
});

final weatherProvider = FutureProvider.family<Weather, String>((ref, city) {
  final service = ref.read(weatherServiceProvider);
  return service.fetchWeather(city);
});
