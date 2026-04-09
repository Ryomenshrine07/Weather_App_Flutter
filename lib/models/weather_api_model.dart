class Coord {
  final double lon;
  final double lat;

  Coord({required this.lon, required this.lat});

  factory Coord.fromJson(Map<String, dynamic> json) {
    double _toDouble(dynamic v) =>
        v == null ? 0.0 : (v is int ? v.toDouble() : v as double);
    return Coord(lon: _toDouble(json['lon']), lat: _toDouble(json['lat']));
  }

  Map<String, dynamic> toJson() => {'lon': lon, 'lat': lat};
}

class WeatherItem {
  final int id;
  final String main;
  final String description;
  final String icon;

  WeatherItem(
      {required this.id,
      required this.main,
      required this.description,
      required this.icon});

  factory WeatherItem.fromJson(Map<String, dynamic> json) => WeatherItem(
        id: json['id'] as int,
        main: json['main'] as String,
        description: json['description'] as String,
        icon: json['icon'] as String,
      );

  Map<String, dynamic> toJson() =>
      {'id': id, 'main': main, 'description': description, 'icon': icon};
}

class MainInfo {
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int humidity;
  final int? seaLevel;
  final int? grndLevel;

  MainInfo({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
    this.seaLevel,
    this.grndLevel,
  });

  factory MainInfo.fromJson(Map<String, dynamic> json) {
    double _toDouble(dynamic v) =>
        v == null ? 0.0 : (v is int ? v.toDouble() : v as double);
    return MainInfo(
      temp: _toDouble(json['temp']),
      feelsLike: _toDouble(json['feels_like']),
      tempMin: _toDouble(json['temp_min']),
      tempMax: _toDouble(json['temp_max']),
      pressure: (json['pressure'] as num).toInt(),
      humidity: (json['humidity'] as num).toInt(),
      seaLevel:
          json['sea_level'] == null ? null : (json['sea_level'] as num).toInt(),
      grndLevel: json['grnd_level'] == null
          ? null
          : (json['grnd_level'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
        'temp': temp,
        'feels_like': feelsLike,
        'temp_min': tempMin,
        'temp_max': tempMax,
        'pressure': pressure,
        'humidity': humidity,
        'sea_level': seaLevel,
        'grnd_level': grndLevel,
      };
}

class Wind {
  final double speed;
  final int? deg;
  final double? gust;

  Wind({required this.speed, this.deg, this.gust});

  factory Wind.fromJson(Map<String, dynamic> json) {
    double? _toDoubleNullable(dynamic v) =>
        v == null ? null : (v is int ? v.toDouble() : v as double);
    return Wind(
      speed: (json['speed'] is num) ? (json['speed'] as num).toDouble() : 0.0,
      deg: json['deg'] == null ? null : (json['deg'] as num).toInt(),
      gust: _toDoubleNullable(json['gust']),
    );
  }

  Map<String, dynamic> toJson() => {'speed': speed, 'deg': deg, 'gust': gust};
}

class Clouds {
  final int all;

  Clouds({required this.all});

  factory Clouds.fromJson(Map<String, dynamic> json) =>
      Clouds(all: (json['all'] as num).toInt());

  Map<String, dynamic> toJson() => {'all': all};
}

class Sys {
  final String? country;
  final int? sunrise;
  final int? sunset;

  Sys({this.country, this.sunrise, this.sunset});

  factory Sys.fromJson(Map<String, dynamic> json) => Sys(
        country: json['country'] as String?,
        sunrise:
            json['sunrise'] == null ? null : (json['sunrise'] as num).toInt(),
        sunset: json['sunset'] == null ? null : (json['sunset'] as num).toInt(),
      );

  Map<String, dynamic> toJson() =>
      {'country': country, 'sunrise': sunrise, 'sunset': sunset};
}

class WeatherApiResponse {
  final Coord? coord;
  final List<WeatherItem> weather;
  final String? base;
  final MainInfo? main;
  final int? visibility;
  final Wind? wind;
  final Clouds? clouds;
  final int? dt;
  final Sys? sys;
  final int? timezone;
  final int? id;
  final String? name;
  final int? cod;

  WeatherApiResponse({
    this.coord,
    required this.weather,
    this.base,
    this.main,
    this.visibility,
    this.wind,
    this.clouds,
    this.dt,
    this.sys,
    this.timezone,
    this.id,
    this.name,
    this.cod,
  });

  factory WeatherApiResponse.fromJson(Map<String, dynamic> json) =>
      WeatherApiResponse(
        coord: json['coord'] == null
            ? null
            : Coord.fromJson(Map<String, dynamic>.from(json['coord'] as Map)),
        weather: (json['weather'] as List<dynamic>?)
                ?.map((e) =>
                    WeatherItem.fromJson(Map<String, dynamic>.from(e as Map)))
                .toList() ??
            [],
        base: json['base'] as String?,
        main: json['main'] == null
            ? null
            : MainInfo.fromJson(Map<String, dynamic>.from(json['main'] as Map)),
        visibility: json['visibility'] == null
            ? null
            : (json['visibility'] as num).toInt(),
        wind: json['wind'] == null
            ? null
            : Wind.fromJson(Map<String, dynamic>.from(json['wind'] as Map)),
        clouds: json['clouds'] == null
            ? null
            : Clouds.fromJson(Map<String, dynamic>.from(json['clouds'] as Map)),
        dt: json['dt'] == null ? null : (json['dt'] as num).toInt(),
        sys: json['sys'] == null
            ? null
            : Sys.fromJson(Map<String, dynamic>.from(json['sys'] as Map)),
        timezone:
            json['timezone'] == null ? null : (json['timezone'] as num).toInt(),
        id: json['id'] == null ? null : (json['id'] as num).toInt(),
        name: json['name'] as String?,
        cod: json['cod'] == null ? null : (json['cod'] as num).toInt(),
      );

  Map<String, dynamic> toJson() => {
        'coord': coord?.toJson(),
        'weather': weather.map((w) => w.toJson()).toList(),
        'base': base,
        'main': main?.toJson(),
        'visibility': visibility,
        'wind': wind?.toJson(),
        'clouds': clouds?.toJson(),
        'dt': dt,
        'sys': sys?.toJson(),
        'timezone': timezone,
        'id': id,
        'name': name,
        'cod': cod,
      };
}
