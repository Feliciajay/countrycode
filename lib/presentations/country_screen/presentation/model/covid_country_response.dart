import 'package:countries_todo_app/presentations/country_screen/presentation/model/covid_country_request.dart';

/// Countries response model
class CountriesResponse {
  final List<Country> countries;

  const CountriesResponse({required this.countries});

  CountriesResponse copyWith({List<Country>? countries}) =>
      CountriesResponse(countries: countries ?? this.countries);

  factory CountriesResponse.fromJson(Map<String, dynamic> json) =>
      CountriesResponse(
        countries: json["countries"] != null
            ? List<Country>.from(
                json["countries"].map((x) => Country.fromJson(x)),
              )
            : [],
      );

  Map<String, dynamic> toJson() => {
    "countries": countries.map((x) => x.toJson()).toList(),
  };

  /// Helper getters
  int get totalCountries => countries.length;
  bool get hasCountries => countries.isNotEmpty;

  /// Get countries sorted by name
  List<Country> get sortedByName =>
      [...countries]..sort((a, b) => a.name.compareTo(b.name));

  /// Get countries sorted by code
  List<Country> get sortedByCode =>
      [...countries]..sort((a, b) => a.code.compareTo(b.code));

  /// Get countries sorted by dial code
  List<Country> get sortedByDialCode =>
      [...countries]..sort((a, b) => a.dialCode.compareTo(b.dialCode));
}
