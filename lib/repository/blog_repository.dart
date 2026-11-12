import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/helpers/aiz_api_request.dart';

import '../models_response/blog_response.dart';

class BlogRepository {
  Future<BlogResponse> fetchBlog() async {
    var baseUrl = "${AppConfig.BASE_URL}/blogs";

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    );

    var data = blogResponseFromJson(response.body);
    return data;
  }
}
