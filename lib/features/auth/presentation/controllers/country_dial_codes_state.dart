import 'package:equatable/equatable.dart';

import '../../domain/entities/country_dial_code.dart';

/// Distinct states for the sign-up country dial code picker.
sealed class CountryDialCodesState extends Equatable {
  const CountryDialCodesState();

  @override
  List<Object?> get props => [];
}

class CountryDialCodesInitialState extends CountryDialCodesState {
  const CountryDialCodesInitialState();
}

class CountryDialCodesLoadingState extends CountryDialCodesState {
  const CountryDialCodesLoadingState();
}

class CountryDialCodesLoadedState extends CountryDialCodesState {
  const CountryDialCodesLoadedState(this.items);

  final List<CountryDialCode> items;

  @override
  List<Object?> get props => [items];
}

class CountryDialCodesErrorState extends CountryDialCodesState {
  const CountryDialCodesErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
