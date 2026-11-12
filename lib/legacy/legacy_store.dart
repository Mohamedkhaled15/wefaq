import 'package:redux/redux.dart';
import 'package:redux_thunk/redux_thunk.dart';

import '../redux/app/app_state.dart';
import '../redux/app/reducer.dart';

/// Temporary bridge for screens that have not been migrated to BLoC yet.
///
/// It is exported from `main.dart` so legacy imports keep resolving while the
/// remaining features are converted. Delete together with `lib/redux` and
/// `lib/screens/*_action|_reducer|_middleware.dart` once migration completes.
final Store<AppState> store = Store<AppState>(
  reducer,
  initialState: AppState.initialState(),
  middleware: [thunkMiddleware],
);
