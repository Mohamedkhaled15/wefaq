import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/discover_action_usecase.dart';
import '../../domain/usecases/get_profile_detail_usecase.dart';
import 'profile_detail_state.dart';

class ProfileDetailCubit extends Cubit<ProfileDetailState> {
  ProfileDetailCubit({
    required GetProfileDetailUseCase getProfileDetailUseCase,
    required DiscoverActionUseCase discoverActionUseCase,
  }) : _getProfileDetail = getProfileDetailUseCase,
       _discoverAction = discoverActionUseCase,
       super(const ProfileDetailInitialState());

  final GetProfileDetailUseCase _getProfileDetail;
  final DiscoverActionUseCase _discoverAction;

  int _userId = 0;

  /// Invalidates detail responses that arrive after a newer request.
  int _requestId = 0;

  /// Loads the profile and the current member's interaction flags.
  Future<void> load(int userId) async {
    if (isClosed) return;

    _userId = userId;
    final requestId = ++_requestId;
    emit(const ProfileDetailLoadingState());

    final result = await _getProfileDetail(
      ProfileDetailParams(userId: userId),
    );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (failure) => emit(ProfileDetailErrorState(failure.message)),
      (detail) => emit(ProfileDetailLoadedState(detail: detail)),
    );
  }

  /// Pull-to-refresh; returns the failure message or `null` on success.
  Future<String?> refresh() async {
    if (isClosed) return null;

    final current = state;
    if (current is! ProfileDetailLoadedState) {
      await load(_userId);
      final latest = state;
      return latest is ProfileDetailErrorState ? latest.message : null;
    }

    final requestId = ++_requestId;
    final result = await _getProfileDetail(
      ProfileDetailParams(userId: _userId),
    );
    if (isClosed || requestId != _requestId) return null;

    return result.fold(
      (failure) => failure.message,
      (detail) {
        emit(ProfileDetailLoadedState(detail: detail));
        return null;
      },
    );
  }

  Future<String?> expressInterest() => _run(DiscoverAction.expressInterest);

  Future<String?> toggleShortlist() {
    final current = state;
    if (current is! ProfileDetailLoadedState) return Future.value(null);
    final action =
        current.detail.interaction.isShortlisted
            ? DiscoverAction.removeShortlist
            : DiscoverAction.addShortlist;
    return _run(action);
  }

  Future<String?> ignore() => _run(DiscoverAction.addToIgnore);

  Future<String?> report(String reason) {
    return _run(DiscoverAction.report, reason: reason);
  }

  Future<String?> requestPhoto() => _run(DiscoverAction.requestPhoto);

  Future<String?> requestGallery() => _run(DiscoverAction.requestGallery);

  Future<String?> viewContact() => _run(DiscoverAction.viewContact);

  /// Runs a write action and reloads the detail so the interaction flags
  /// reflect the server state. Returns the failure message or `null`.
  Future<String?> _run(DiscoverAction action, {String reason = ''}) async {
    if (isClosed) return null;

    final current = state;
    if (current is! ProfileDetailLoadedState || current.isActionRunning) {
      return null;
    }

    emit(current.copyWith(isActionRunning: true));

    final result = await _discoverAction(
      DiscoverActionParams(
        action: action,
        userId: _userId,
        reason: reason,
      ),
    );
    if (isClosed) return null;

    final failure = result.fold((failure) => failure.message, (_) => null);
    if (failure != null) {
      final latest = state;
      if (latest is ProfileDetailLoadedState) {
        emit(latest.copyWith(isActionRunning: false));
      }
      return failure;
    }

    await _reloadAfterAction();
    return null;
  }

  Future<void> _reloadAfterAction() async {
    final requestId = ++_requestId;
    final result = await _getProfileDetail(
      ProfileDetailParams(userId: _userId),
    );
    if (isClosed || requestId != _requestId) return;

    final latest = state;
    result.fold(
      (_) {
        // Keep the loaded profile when the refresh fails; the action itself
        // succeeded.
        if (latest is ProfileDetailLoadedState) {
          emit(latest.copyWith(isActionRunning: false));
        }
      },
      (detail) => emit(ProfileDetailLoadedState(detail: detail)),
    );
  }
}
