import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_country_dial_codes_usecase.dart';
import 'country_dial_codes_state.dart';

class CountryDialCodesCubit extends Cubit<CountryDialCodesState> {
  CountryDialCodesCubit({
    required GetCountryDialCodesUseCase getCountryDialCodes,
  }) : _getCountryDialCodes = getCountryDialCodes,
       super(const CountryDialCodesInitialState());

  final GetCountryDialCodesUseCase _getCountryDialCodes;

  int _requestId = 0;

  Future<void> load() async {
    if (isClosed) return;
    final requestId = ++_requestId;
    emit(const CountryDialCodesLoadingState());

    final result = await _getCountryDialCodes();
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(CountryDialCodesErrorState(failure.message)),
      (items) => emit(CountryDialCodesLoadedState(items)),
    );
  }
}
