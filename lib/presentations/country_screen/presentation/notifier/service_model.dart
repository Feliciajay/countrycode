// File: lib/core/services/dummy_countries_service.dart (CORRECTED)
import 'dart:convert';
import 'package:countries_todo_app/core/network_utils/async_response.dart';
import 'package:countries_todo_app/presentations/country_screen/presentation/model/covid_country_request.dart';
import 'package:countries_todo_app/presentations/country_screen/presentation/model/covid_country_response.dart';
import 'package:flutter/services.dart';

/// Dummy service to simulate API calls using local JSON data
class DummyCountriesService {
  static CountriesResponse? _cachedData;
  static const String _jsonPath = 'assets/json/countries_data.json';

  /// Load countries data from JSON file
  Future<AsyncResponse<CountriesResponse>> _loadCountriesData() async {
    try {
      print('🔍 Starting to load countries data...');

      // Simulate network delay
      await Future.delayed(const Duration(milliseconds: 800));

      // Return cached data if available
      if (_cachedData != null) {
        print(
          '✅ Using cached data with ${_cachedData!.countries.length} countries',
        );
        return AsyncResponse.success(_cachedData!);
      }

      print('🔍 Attempting to load: $_jsonPath');

      // Load from JSON file
      final String response = await rootBundle.loadString(_jsonPath);
      print('✅ JSON loaded successfully, length: ${response.length}');

      final Map<String, dynamic> data = json.decode(response);
      print('✅ JSON parsed successfully, keys: ${data.keys}');

      final countriesResponse = CountriesResponse.fromJson(data);
      print(
        '✅ CountriesResponse created with ${countriesResponse.countries.length} countries',
      );

      // Cache the data
      _cachedData = countriesResponse;

      return AsyncResponse.success(countriesResponse);
    } catch (e, stackTrace) {
      print('❌ Error loading countries data: $e');
      print('❌ StackTrace: $stackTrace');

      return AsyncResponse.error(
        'Failed to load countries data: ${e.toString()}',
        stackTrace: stackTrace,
      );
    }
  }

  /// Get all countries
  Future<AsyncResponse<CountriesResponse>> getAllCountries() async {
    return await _loadCountriesData();
  }

  /// Get countries sorted by name
  Future<AsyncResponse<List<Country>>> getCountriesByName() async {
    try {
      final result = await _loadCountriesData();
      if (result.isSuccess) {
        final sortedCountries = result.requireValue.sortedByName;
        return AsyncResponse.success(sortedCountries);
      } else {
        return AsyncResponse.error(
          result.e ?? 'Unknown error occurred',
          stackTrace: result.stackTrace ?? StackTrace.current,
        );
      }
    } catch (e, stackTrace) {
      return AsyncResponse.error(
        'Failed to get countries by name: ${e.toString()}',
        stackTrace: stackTrace,
      );
    }
  }

  /// Get countries sorted by code
  Future<AsyncResponse<List<Country>>> getCountriesByCode() async {
    try {
      final result = await _loadCountriesData();
      if (result.isSuccess) {
        final sortedCountries = result.requireValue.sortedByCode;
        return AsyncResponse.success(sortedCountries);
      } else {
        return AsyncResponse.error(
          result.e ?? 'Unknown error occurred',
          stackTrace: result.stackTrace ?? StackTrace.current,
        );
      }
    } catch (e, stackTrace) {
      return AsyncResponse.error(
        'Failed to get countries by code: ${e.toString()}',
        stackTrace: stackTrace,
      );
    }
  }

  /// Search countries by name
  Future<AsyncResponse<List<Country>>> searchCountriesByName(
    String query,
  ) async {
    try {
      final result = await _loadCountriesData();
      if (result.isSuccess) {
        final allCountries = result.requireValue.countries;
        final filteredCountries =
            allCountries
                .where(
                  (country) =>
                      country.name.toLowerCase().contains(query.toLowerCase()),
                )
                .toList()
              ..sort((a, b) => a.name.compareTo(b.name));

        return AsyncResponse.success(filteredCountries);
      } else {
        return AsyncResponse.error(
          result.e ?? 'Unknown error occurred',
          stackTrace: result.stackTrace ?? StackTrace.current,
        );
      }
    } catch (e, stackTrace) {
      return AsyncResponse.error(
        'Failed to search countries: ${e.toString()}',
        stackTrace: stackTrace,
      );
    }
  }

  /// Search countries by code
  Future<AsyncResponse<List<Country>>> searchCountriesByCode(
    String query,
  ) async {
    try {
      final result = await _loadCountriesData();
      if (result.isSuccess) {
        final allCountries = result.requireValue.countries;
        final filteredCountries =
            allCountries
                .where(
                  (country) =>
                      country.code.toLowerCase().contains(
                        query.toLowerCase(),
                      ) ||
                      country.dialCode.contains(query),
                )
                .toList()
              ..sort((a, b) => a.code.compareTo(b.code));

        return AsyncResponse.success(filteredCountries);
      } else {
        return AsyncResponse.error(
          result.e ?? 'Unknown error occurred',
          stackTrace: result.stackTrace ?? StackTrace.current,
        );
      }
    } catch (e, stackTrace) {
      return AsyncResponse.error(
        'Failed to search countries by code: ${e.toString()}',
        stackTrace: stackTrace,
      );
    }
  }

  /// Get country by specific code
  Future<AsyncResponse<Country?>> getCountryByCode(String code) async {
    try {
      final result = await _loadCountriesData();
      if (result.isSuccess) {
        final country = result.requireValue.countries
            .where((c) => c.code.toLowerCase() == code.toLowerCase())
            .firstOrNull;

        return AsyncResponse.success(country);
      } else {
        return AsyncResponse.error(
          result.e ?? 'Unknown error occurred',
          stackTrace: result.stackTrace ?? StackTrace.current,
        );
      }
    } catch (e, stackTrace) {
      return AsyncResponse.error(
        'Failed to get country by code: ${e.toString()}',
        stackTrace: stackTrace,
      );
    }
  }

  /// Clear cache (useful for testing)
  void clearCache() {
    _cachedData = null;
  }
}
