import 'package:equatable/equatable.dart';

/// Pure domain representation of a published success story.
class SuccessStory extends Equatable {
  const SuccessStory({
    required this.id,
    this.userId = 0,
    this.userFirstName = '',
    this.userLastName = '',
    this.partnerName = '',
    this.title = '',
    this.details = '',
    this.date = '',
    this.thumbImg = '',
    this.photos = const [],
    this.videoProvider = '',
    this.videoLink = '',
  });

  final int id;
  final int userId;
  final String userFirstName;
  final String userLastName;
  final String partnerName;
  final String title;
  final String details;

  /// Human-readable publication date supplied by the backend.
  final String date;

  final String thumbImg;
  final List<String> photos;
  final String videoProvider;
  final String videoLink;

  /// Best available cover image: thumbnail first, then the first photo.
  String get imageUrl {
    final thumb = thumbImg.trim();
    if (thumb.isNotEmpty) return thumb;
    if (photos.isNotEmpty) return photos.first.trim();
    return '';
  }

  bool get hasVideo => videoLink.trim().isNotEmpty;

  @override
  List<Object?> get props => [
    id,
    userId,
    userFirstName,
    userLastName,
    partnerName,
    title,
    details,
    date,
    thumbImg,
    photos,
    videoProvider,
    videoLink,
  ];
}
