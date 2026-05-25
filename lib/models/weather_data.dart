class WeatherData {
  final String cityName;
  final double temperature;
  final int humidity;
  final String description;
  final String icon;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.humidity,
    required this.description,
    required this.icon,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      cityName: json['name'] ?? 'Cidade desconhecida',
      temperature: (json['main']['temp'] ?? 0).toDouble(),
      humidity: json['main']['humidity'] ?? 0,
      description: json['weather'][0]['description'] ?? 'Sem descrição',
      icon: json['weather'][0]['icon'] ?? '01d',
    );
  }
}
