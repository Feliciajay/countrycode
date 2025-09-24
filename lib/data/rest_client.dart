// import 'package:countries_todo_app/core/config/env/base_env.dart';
// import 'package:countries_todo_app/core/config/env/prod_env.dart';
// import 'package:countries_todo_app/core/interceptor/header_interceptor.dart';
// import 'package:countries_todo_app/data/local_data_storage.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:retrofit/retrofit.dart';
// import 'package:dio/dio.dart';
// import 'package:countries_todo_app/presentations/country_screen/presentation/model/covid_country_response.dart';
// import 'package:countries_todo_app/presentations/country_screen/presentation/model/covid_country_request.dart';

// part 'rest_client.g.dart';

// @RestApi()
// abstract class RestClient {
//   factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

//   // // Get COVID data by country name

//   @POST('https://covid-19-data.p.rapidapi.com/country/code?format=json&code=it')
//   @DioResponseType(ResponseType.json)
//   Future<CovidCountryResponse> covidCountryRequest(
//     @Body() CovidCountryRequest request,
//   );
// }

// ProviderFamily<Dio, BaseEnv> _dio = Provider.family<Dio, BaseEnv>((ref, env) {
//   final dio = Dio();
//   dio.options.baseUrl = env.baseUrl;
//   dio.options.headers = {'Content-Type': 'application/json'};

//   // Configure validateStatus to accept both success and 400 responses
//   dio.options.validateStatus = (status) {
//     return status != null && ((status >= 200 && status < 300) || status == 400);
//   };
//   dio.interceptors.add(
//     ApiHeaderInterceptor(
//       dio: dio,
//       secureStorage: ref.read(localStorageProvider),
//     ),
//   );

//   // Add logging interceptor for debugging
//   dio.interceptors.add(
//     LogInterceptor(
//       requestBody: true,
//       responseBody: true,
//       logPrint: (object) => print('🌐 API: $object'),
//     ),
//   );

//   return dio;
// });

// final restClientProvider = Provider((ref) {
//   final env = switch (F.appFlavor) {
//     Flavor.prod => ProdEnv(),
//     // Flavor.staging => StagingEnv(),
//     // Flavor.dev => DevEnv(),
//   };
//   return RestClient(ref.read(_dio.call(env)));
// });
