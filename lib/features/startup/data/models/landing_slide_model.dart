import '../../../../core/utils/safe_json_ext.dart';
import '../../domain/entities/landing_slide.dart';

class LandingSlideModel extends LandingSlide {
  const LandingSlideModel({required super.image});

  factory LandingSlideModel.fromJson(Map<String, dynamic> json) {
    return LandingSlideModel(
      image: json.getString([
        'image',
        'photo',
        'image_url',
        'url',
        'slider_image',
      ]),
    );
  }

  LandingSlide toEntity() => LandingSlide(image: image);

  factory LandingSlideModel.demo() {
    return const LandingSlideModel(image: '');
  }

  static List<LandingSlideModel> demoList([int count = 3]) {
    return List.generate(count, (index) => LandingSlideModel.demo());
  }
}
