import 'dart:convert';

import 'package:wesall_app/app_config.dart';
import 'package:wesall_app/models_response/chat/chat_details_response.dart';

import 'package:wesall_app/models_response/chat/chat_response.dart';

import 'package:wesall_app/models_response/others/common_response.dart';

import 'package:wesall_app/helpers/aiz_api_request.dart';


import '../helpers/shared_pref.dart';

class ChatRepository {
  Future<ChatResponse> fetchChatList() async {
    var baseUrl = "${AppConfig.BASE_URL}/member/chat-list";
    var accessToken = SharedPref().accessToken;

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );

    var data = chatResponseFromJson(response.body);

    return data;
  }

  Future<ChatDetailsResponse> fetchChatDetails({chatId}) async {
    // print(userId);
    var baseUrl = "${AppConfig.BASE_URL}/member/chat-view/$chatId";
    var accessToken = SharedPref().accessToken;

    var response = await AizApi.get(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
    );
    var data = chatDetailsResponseFromJson(response.body);
    return data;
  }

  Future<CommonResponse> postChatReply({
    int? id,
    String? text,
    dynamic attachment,
  }) async {
    var baseUrl = "${AppConfig.BASE_URL}/member/chat-reply";
    var accessToken = SharedPref().accessToken;
    var postBody = jsonEncode({
      "chat_thread_id": id,
      "message": text,
      "attachment": attachment,
    });

    var response = await AizApi.post(
      Uri.parse(baseUrl),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
        "Authorization": "Bearer $accessToken",
      },
      body: postBody,
    );

    var data = commonResponseFromJson(response.body);

    return data;
  }
}
