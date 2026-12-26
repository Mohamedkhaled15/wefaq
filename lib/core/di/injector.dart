import 'package:get_it/get_it.dart';

import '../network/api_client.dart';
import '../network/dio_client.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/interceptors/language_interceptor.dart';
import '../network/network_info.dart';
import '../storage/token_storage.dart';
import '../../features/account/data/datasources/account_remote_data_source.dart';
import '../../features/account/data/repositories/account_repository_impl.dart';
import '../../features/account/domain/repositories/account_repository.dart';
import '../../features/account/presentation/controllers/account_cubit.dart';
import '../../features/account/presentation/controllers/invoices_cubit.dart';
import '../../features/account/presentation/controllers/packages_cubit.dart';
import '../../features/account/presentation/controllers/settings_cubit.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_country_dial_codes_usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/confirm_registration_code_usecase.dart';
import '../../features/auth/domain/usecases/request_password_reset_usecase.dart';
import '../../features/auth/domain/usecases/reset_password_usecase.dart';
import '../../features/auth/domain/usecases/send_registration_code_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_usecase.dart';
import '../../features/auth/domain/usecases/sign_out_usecase.dart';
import '../../features/auth/presentation/controllers/country_dial_codes_cubit.dart';
import '../../features/auth/presentation/controllers/forgot_password_cubit.dart';
import '../../features/auth/presentation/controllers/registration_cubit.dart';
import '../../features/auth/presentation/controllers/reset_password_cubit.dart';
import '../../features/chat/data/datasources/chat_remote_data_source.dart';
import '../../features/chat/data/repositories/chat_repository_impl.dart';
import '../../features/chat/domain/repositories/chat_repository.dart';
import '../../features/chat/domain/usecases/get_chat_threads_usecase.dart';
import '../../features/chat/presentation/controllers/chat_list_cubit.dart';
import '../../features/discover/data/datasources/discover_remote_data_source.dart';
import '../../features/discover/data/repositories/discover_repository_impl.dart';
import '../../features/discover/domain/repositories/discover_repository.dart';
import '../../features/discover/domain/usecases/discover_action_usecase.dart';
import '../../features/discover/domain/usecases/get_discover_feed_usecase.dart';
import '../../features/discover/domain/usecases/get_profile_detail_usecase.dart';
import '../../features/discover/domain/usecases/get_shortlists_usecase.dart';
import '../../features/discover/presentation/controllers/discover_cubit.dart';
import '../../features/discover/presentation/controllers/profile_detail_cubit.dart';
import '../../features/likes/data/datasources/likes_remote_data_source.dart';
import '../../features/likes/data/repositories/likes_repository_impl.dart';
import '../../features/likes/domain/repositories/likes_repository.dart';
import '../../features/likes/presentation/controllers/likes_cubit.dart';
import '../../features/startup/data/datasources/landing_remote_data_source.dart';
import '../../features/startup/data/repositories/landing_repository_impl.dart';
import '../../features/startup/domain/repositories/landing_repository.dart';
import '../../features/startup/domain/usecases/get_landing_slides_usecase.dart';
import '../../features/startup/presentation/controllers/landing_cubit.dart';
import '../../features/notifications/data/datasources/notifications_remote_data_source.dart';
import '../../features/notifications/data/repositories/notifications_repository_impl.dart';
import '../../features/notifications/domain/repositories/notifications_repository.dart';
import '../../features/notifications/domain/usecases/get_notifications_usecase.dart';
import '../../features/notifications/domain/usecases/mark_all_notifications_read_usecase.dart';
import '../../features/notifications/presentation/controllers/notifications_cubit.dart';
import '../../features/profile_builder/data/datasources/profile_draft_local_data_source.dart';
import '../../features/profile_builder/data/datasources/profile_remote_data_source.dart';
import '../../features/profile_builder/data/repositories/profile_draft_repository_impl.dart';
import '../../features/profile_builder/domain/repositories/profile_draft_repository.dart';
import '../../features/profile_builder/domain/usecases/get_profile_review_status_usecase.dart';
import '../../features/profile_builder/domain/usecases/load_profile_draft_usecase.dart';
import '../../features/profile_builder/domain/usecases/save_profile_draft_usecase.dart';
import '../../features/profile_builder/domain/usecases/submit_profile_usecase.dart';
import '../../features/profile_builder/presentation/controllers/profile_builder_cubit.dart';
import '../../features/profile_builder/presentation/controllers/profile_status_cubit.dart';
import '../../features/stories/data/datasources/stories_remote_data_source.dart';
import '../../features/stories/data/repositories/stories_repository_impl.dart';
import '../../features/stories/domain/repositories/stories_repository.dart';
import '../../features/stories/domain/usecases/get_stories_usecase.dart';
import '../../features/stories/presentation/controllers/stories_cubit.dart';
import '../../features/support/data/datasources/support_remote_data_source.dart';
import '../../features/support/data/repositories/support_repository_impl.dart';
import '../../features/support/domain/repositories/support_repository.dart';
import '../../features/support/presentation/controllers/support_cubit.dart';

final GetIt sl = GetIt.instance;

/// Wires the core services and every feature's dependencies.
Future<void> configureDependencies({void Function()? onSessionExpired}) async {
  // ── Core ────────────────────────────────────────────────────────────────
  if (!sl.isRegistered<TokenStorage>()) {
    sl.registerLazySingleton<TokenStorage>(() => TokenStorage());
  }
  if (!sl.isRegistered<NetworkInfo>()) {
    sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
  }
  if (!sl.isRegistered<AuthInterceptor>()) {
    sl.registerLazySingleton<AuthInterceptor>(
      () => AuthInterceptor(
        tokenStorage: sl<TokenStorage>(),
        onSessionExpired: onSessionExpired,
      ),
    );
  }
  if (!sl.isRegistered<LanguageInterceptor>()) {
    sl.registerLazySingleton<LanguageInterceptor>(() => LanguageInterceptor());
  }
  if (!sl.isRegistered<ApiClient>()) {
    sl.registerLazySingleton<ApiClient>(
      () => DioClient(
        authInterceptor: sl<AuthInterceptor>(),
        languageInterceptor: sl<LanguageInterceptor>(),
      ),
    );
  }

  // ── Features ────────────────────────────────────────────────────────────
  _registerStartupFeature();
  _registerAuthFeature();
  _registerChatFeature();
  _registerNotificationsFeature();
  _registerProfileBuilderFeature();
  _registerStoriesFeature();
  _registerDiscoverFeature();
  _registerLikesFeature();
  _registerAccountFeature();
  _registerSupportFeature();
}

void _registerStartupFeature() {
  if (sl.isRegistered<LandingRepository>()) return;

  sl.registerLazySingleton<LandingRemoteDataSource>(
    () => LandingRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<LandingRepository>(
    () => LandingRepositoryImpl(
      remoteDataSource: sl<LandingRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => GetLandingSlidesUseCase(sl<LandingRepository>()));
  sl.registerFactory(
    () => LandingCubit(getLandingSlides: sl<GetLandingSlidesUseCase>()),
  );
}

void _registerAuthFeature() {
  if (sl.isRegistered<AuthRepository>()) return;

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      tokenStorage: sl<TokenStorage>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => SignInUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => SignOutUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => GetCurrentUserUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => RequestPasswordResetUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => ResetPasswordUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => SendRegistrationCodeUseCase(sl<AuthRepository>()));
  sl.registerFactory(
    () => ConfirmRegistrationCodeUseCase(sl<AuthRepository>()),
  );
  sl.registerFactory(() => GetCountryDialCodesUseCase(sl<AuthRepository>()));
  sl.registerFactory(
    () => RegistrationCubit(
      sendRegistrationCode: sl<SendRegistrationCodeUseCase>(),
      confirmRegistrationCode: sl<ConfirmRegistrationCodeUseCase>(),
    ),
  );
  sl.registerFactory(
    () => CountryDialCodesCubit(
      getCountryDialCodes: sl<GetCountryDialCodesUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ForgotPasswordCubit(
      requestPasswordReset: sl<RequestPasswordResetUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ResetPasswordCubit(
      requestPasswordReset: sl<RequestPasswordResetUseCase>(),
      resetPassword: sl<ResetPasswordUseCase>(),
    ),
  );
}

void _registerChatFeature() {
  if (sl.isRegistered<ChatRepository>()) return;

  sl.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remoteDataSource: sl<ChatRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => GetChatThreadsUseCase(sl<ChatRepository>()));
  sl.registerFactory(
    () => ChatListCubit(getChatThreads: sl<GetChatThreadsUseCase>()),
  );
}

void _registerNotificationsFeature() {
  if (sl.isRegistered<NotificationsRepository>()) return;

  sl.registerLazySingleton<NotificationsRemoteDataSource>(
    () => NotificationsRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryImpl(
      remoteDataSource: sl<NotificationsRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(
    () => GetNotificationsUseCase(sl<NotificationsRepository>()),
  );
  sl.registerFactory(
    () => MarkAllNotificationsReadUseCase(sl<NotificationsRepository>()),
  );
  sl.registerFactory(
    () => NotificationsCubit(
      getNotificationsUseCase: sl<GetNotificationsUseCase>(),
      markAllNotificationsReadUseCase: sl<MarkAllNotificationsReadUseCase>(),
    ),
  );
}

void _registerProfileBuilderFeature() {
  if (sl.isRegistered<ProfileDraftRepository>()) return;

  sl.registerLazySingleton<ProfileDraftLocalDataSource>(
    () => ProfileDraftLocalDataSourceImpl(),
  );
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<ProfileDraftRepository>(
    () => ProfileDraftRepositoryImpl(
      localDataSource: sl<ProfileDraftLocalDataSource>(),
      remoteDataSource: sl<ProfileRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(
    () => LoadProfileDraftUseCase(sl<ProfileDraftRepository>()),
  );
  sl.registerFactory(
    () => SaveProfileDraftUseCase(sl<ProfileDraftRepository>()),
  );
  sl.registerFactory(() => SubmitProfileUseCase(sl<ProfileDraftRepository>()));
  sl.registerFactory(
    () => GetProfileReviewStatusUseCase(sl<ProfileDraftRepository>()),
  );
  sl.registerFactoryParam<ProfileBuilderCubit, String?, void>(
    (authorizationHeader, _) => ProfileBuilderCubit(
      loadDraft: sl<LoadProfileDraftUseCase>(),
      saveDraft: sl<SaveProfileDraftUseCase>(),
      submitProfile: sl<SubmitProfileUseCase>(),
      authorizationHeader: authorizationHeader,
    ),
  );
  sl.registerFactory(
    () => ProfileStatusCubit(
      getReviewStatus: sl<GetProfileReviewStatusUseCase>(),
    ),
  );
}

void _registerStoriesFeature() {
  if (sl.isRegistered<StoriesRepository>()) return;

  sl.registerLazySingleton<StoriesRemoteDataSource>(
    () => StoriesRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<StoriesRepository>(
    () => StoriesRepositoryImpl(
      remoteDataSource: sl<StoriesRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => GetStoriesUseCase(sl<StoriesRepository>()));
  sl.registerFactory(
    () => StoriesCubit(getStoriesUseCase: sl<GetStoriesUseCase>()),
  );
}

void _registerDiscoverFeature() {
  if (sl.isRegistered<DiscoverRepository>()) return;

  sl.registerLazySingleton<DiscoverRemoteDataSource>(
    () => DiscoverRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<DiscoverRepository>(
    () => DiscoverRepositoryImpl(
      remoteDataSource: sl<DiscoverRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => GetDiscoverFeedUseCase(sl<DiscoverRepository>()));
  sl.registerFactory(() => GetShortlistsUseCase(sl<DiscoverRepository>()));
  sl.registerFactory(() => GetProfileDetailUseCase(sl<DiscoverRepository>()));
  sl.registerFactory(() => DiscoverActionUseCase(sl<DiscoverRepository>()));
  sl.registerFactory(
    () => DiscoverCubit(
      getDiscoverFeed: sl<GetDiscoverFeedUseCase>(),
      getShortlists: sl<GetShortlistsUseCase>(),
      discoverAction: sl<DiscoverActionUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ProfileDetailCubit(
      getProfileDetailUseCase: sl<GetProfileDetailUseCase>(),
      discoverActionUseCase: sl<DiscoverActionUseCase>(),
    ),
  );
}

void _registerLikesFeature() {
  if (sl.isRegistered<LikesRepository>()) return;

  sl.registerLazySingleton<LikesRemoteDataSource>(
    () => LikesRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<LikesRepository>(
    () => LikesRepositoryImpl(
      remoteDataSource: sl<LikesRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => LikesCubit(repository: sl<LikesRepository>()));
}

void _registerAccountFeature() {
  if (sl.isRegistered<AccountRepository>()) return;

  sl.registerLazySingleton<AccountRemoteDataSource>(
    () => AccountRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<AccountRepository>(
    () => AccountRepositoryImpl(
      remoteDataSource: sl<AccountRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => AccountCubit(repository: sl<AccountRepository>()));
  sl.registerFactory(() => PackagesCubit(repository: sl<AccountRepository>()));
  sl.registerFactory(() => InvoicesCubit(repository: sl<AccountRepository>()));
  sl.registerFactory(() => SettingsCubit(repository: sl<AccountRepository>()));
}

void _registerSupportFeature() {
  if (sl.isRegistered<SupportRepository>()) return;

  sl.registerLazySingleton<SupportRemoteDataSource>(
    () => SupportRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<SupportRepository>(
    () => SupportRepositoryImpl(
      remoteDataSource: sl<SupportRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => SupportCubit(repository: sl<SupportRepository>()));
}
