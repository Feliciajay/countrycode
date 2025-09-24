/// Country data model
class Country {
  final String name;
  final String code;
  final String dialCode;
  final String flag;
  final String continent;
  final String capital;
  final int population;

  const Country({
    required this.name,
    required this.code,
    required this.dialCode,
    required this.flag,
    required this.continent,
    required this.capital,
    required this.population,
  });

  Country copyWith({
    String? name,
    String? code,
    String? dialCode,
    String? flag,
    String? continent,
    String? capital,
    int? population,
  }) => Country(
    name: name ?? this.name,
    code: code ?? this.code,
    dialCode: dialCode ?? this.dialCode,
    flag: flag ?? this.flag,
    continent: continent ?? this.continent,
    capital: capital ?? this.capital,
    population: population ?? this.population,
  );

  factory Country.fromJson(Map<String, dynamic> json) => Country(
    name: json["name"] ?? "",
    code: json["code"] ?? "",
    dialCode: json["dialCode"] ?? "",
    flag: json["flag"] ?? "",
    continent: json["continent"] ?? "",
    capital: json["capital"] ?? "",
    population: json["population"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "code": code,
    "dialCode": dialCode,
    "flag": flag,
    "continent": continent,
    "capital": capital,
    "population": population,
  };

  /// Helper getters
  String get populationFormatted => _formatNumber(population);
  String get displayName => "$flag $name";
  String get fullDialCode => "$flag $dialCode";

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return "${(number / 1000000).toStringAsFixed(1)}M";
    } else if (number >= 1000) {
      return "${(number / 1000).toStringAsFixed(0)}K";
    }
    return number.toString();
  }
}
