import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';
import '../models/weather_data.dart';

class WeatherService {
  static const String apiKey = 'da5a47b9ff347d3203584c74cbb311e3'; // Substitua pela chave fornecida
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<WeatherData> getWeatherByCityName(String cityName) async {
    try {
      final url = Uri.parse(
        '$baseUrl?q=$cityName&appid=$apiKey&units=metric&lang=pt_br',
      );

      final response = await http.get(url).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Tempo limite excedido'),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WeatherData.fromJson(json);
      } else if (response.statusCode == 404) {
        throw Exception('Cidade não encontrada');
      } else {
        throw Exception('Erro ao buscar dados: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('Sem conexão com a internet');
    } catch (e) {
      rethrow;
    }
  }
}
