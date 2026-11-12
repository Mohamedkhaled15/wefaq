import 'package:equatable/equatable.dart';

/// One hero image on the public landing page.
class LandingSlide extends Equatable {
  const LandingSlide({required this.image});

  final String image;

  bool get hasImage => image.trim().isNotEmpty;

  @override
  List<Object?> get props => [image];
}
