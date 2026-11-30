import '../../../../core/usecases/use_case.dart';
import '../../domain/entities/landing_slide.dart';
import '../../domain/repositories/landing_repository.dart';

class GetLandingSlidesUseCase implements NoParamsUseCase<List<LandingSlide>> {
  const GetLandingSlidesUseCase(this._repository);

  final LandingRepository _repository;

  @override
  Result<List<LandingSlide>> call() => _repository.fetchSlides();
}
