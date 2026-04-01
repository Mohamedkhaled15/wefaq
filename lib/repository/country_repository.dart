import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';
import 'package:wesall_app/helpers/main_helpers.dart';
import 'package:wesall_app/models_response/others/country_response.dart';

class CountryRepository {
  Future<CountryResponse> getCountry() async {
    String url = "${AppConfig.BASE_URL}/countries";
    Map<String, String> header = commonHeader;
    var response = await AizApi.get(Uri.parse(url), headers: header);
    return countryResponseFromJson(response.body);
  }
}
