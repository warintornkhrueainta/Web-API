import 'package:flutter/foundation.dart';
import '../data/kr_cities.dart';
import '../models/weather_models.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final _service = WeatherService();

KRCity _selected = krCities.first;
KRCity get selected => _selected;


  WeatherBundle? _bundle;
  WeatherBundle? get bundle => _bundle;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  Future<void> load() async {
    if (_loading) return;

    _error = null;
    _loading = true;
    notifyListeners();

    try {
      _bundle = await _service.fetchAll(
        lat: _selected.lat,
        lon: _selected.lon,
      );
    } catch (e) {
      _error = "Failed to load weather data";
      debugPrint(e.toString());
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void selectCity(KRCity city) {
    if (_selected == city) return;
    _selected = city;
    load();
  }

  Future<void> refresh() => load();
}
