import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/success_story.dart';

/// JSON mapping for `GET happy-stories`.
class SuccessStoryModel extends SuccessStory {
  const SuccessStoryModel({
    required super.id,
    super.userId,
    super.userFirstName,
    super.userLastName,
    super.partnerName,
    super.title,
    super.details,
    super.date,
    super.thumbImg,
    super.photos,
    super.videoProvider,
    super.videoLink,
  });

  factory SuccessStoryModel.fromJson(Map<String, dynamic> json) {
    final photos =
        json
            .getList(['photos'])
            .map((item) => item?.toString().trim() ?? '')
            .where((item) => item.isNotEmpty)
            .toList();

    return SuccessStoryModel(
      id: json.getInt(['id', 'story_id']),
      userId: json.getInt(['user_id', 'userId']),
      userFirstName: json.getString(['user_first_name', 'userFirstName']),
      userLastName: json.getString(['user_last_name', 'userLastName']),
      partnerName: json.getString(['partner_name', 'partnerName']),
      title: json.getString(['title']),
      details: json.getString(['details', 'description', 'body', 'content']),
      date: json.getString(['date', 'created_at', 'createdAt']),
      thumbImg: json.getString(['thumb_img', 'thumbImg', 'image', 'photo']),
      photos: photos,
      videoProvider: json.getString(['video_provider', 'videoProvider']),
      videoLink: json.getString(['video_link', 'videoLink']),
    );
  }

  SuccessStory toEntity() => SuccessStory(
    id: id,
    userId: userId,
    userFirstName: userFirstName,
    userLastName: userLastName,
    partnerName: partnerName,
    title: title,
    details: details,
    date: date,
    thumbImg: thumbImg,
    photos: photos,
    videoProvider: videoProvider,
    videoLink: videoLink,
  );

  factory SuccessStoryModel.demo({int index = 0}) {
    return SuccessStoryModel(
      id: 9000 + index,
      userId: 100 + index,
      userFirstName: 'Member',
      userLastName: '${index + 1}',
      partnerName: 'Partner ${index + 1}',
      title: 'Success story ${index + 1}',
      details:
          'A short preview of a member story while the list is loading from the server.',
      date: '2024-0${(index % 9) + 1}-12',
      thumbImg: 'https://i.pravatar.cc/400?img=${index + 1}',
    );
  }

  static List<SuccessStoryModel> demoList([int count = 4]) {
    return List.generate(
      count,
      (index) => SuccessStoryModel.demo(index: index),
    );
  }
}
