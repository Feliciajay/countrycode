import 'package:countries_todo_app/core/config/env/base_env.dart';

class ProdEnv implements BaseEnv {
  @override
  String get baseUrl => 'https://covid-19-data.p.rapidapi.com';

  @override
  String get rapidApiKey => 'YOUR_RAPIDAPI_KEY_HERE';

  @override
  String get rapidApiHost => 'covid-19-data.p.rapidapi.com';

  @override
  bool get isDebug => false;
}
