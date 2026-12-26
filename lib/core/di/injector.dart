import 'package:get_it/get_it.dart';

import '../network/api_client.dart';
import '../network/dio_client.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/interceptors/language_interceptor.dart';
import '../network/network_info.dart';
import '../storage/token_storage.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/datasources/registration_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/data/repositories/registration_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/repositories/registration_repository.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../../features/auth/domain/usecases/confirm_registration_code_usecase.dart';
import '../../features/auth/domain/usecases/get_registration_options_usecase.dart';
import '../../features/auth/domain/usecases/request_password_reset_usecase.dart';
import '../../features/auth/domain/usecases/reset_password_usecase.dart';
import '../../features/auth/domain/usecases/send_registration_code_usecase.dart';
import '../../features/auth/domain/usecases/sign_in_usecase.dart';
import '../../features/auth/domain/usecases/sign_out_usecase.dart';
import '../../features/auth/domain/usecases/sign_up_usecase.dart';
import '../../features/auth/presentation/controllers/forgot_password_cubit.dart';
import '../../features/auth/presentation/controllers/registration_cubit.dart';
import '../../features/auth/presentation/controllers/registration_options_cubit.dart';
import '../../features/auth/presentation/controllers/reset_password_cubit.dart';
import '../../features/chat/data/datasources/chat_remote_data_source.dart';
import '../../features/chat/data/repositories/chat_repository_impl.dart';
import '../../features/chat/domain/repositories/chat_repository.dart';
import '../../features/chat/domain/usecases/get_chat_threads_usecase.dart';
import '../../features/chat/presentation/controllers/chat_list_cubit.dart';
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
import '../../features/profile_builder/data/datasources/profile_builder_remote_data_source.dart';
import '../../features/profile_builder/data/datasources/profile_draft_local_data_source.dart';
import '../../features/profile_builder/data/repositories/identity_verification_repository_impl.dart';
import '../../features/profile_builder/data/repositories/profile_draft_repository_impl.dart';
import '../../features/profile_builder/domain/repositories/identity_verification_repository.dart';
import '../../features/profile_builder/domain/repositories/profile_draft_repository.dart';
import '../../features/profile_builder/domain/usecases/get_identity_verification_status_usecase.dart';
import '../../features/profile_builder/domain/usecases/get_profile_status_usecase.dart';
import '../../features/profile_builder/domain/usecases/load_profile_draft_usecase.dart';
import '../../features/profile_builder/domain/usecases/save_profile_draft_usecase.dart';
import '../../features/profile_builder/domain/usecases/submit_identity_verification_usecase.dart';
import '../../features/profile_builder/domain/usecases/submit_profile_usecase.dart';
import '../../features/profile_builder/presentation/controllers/profile_builder_cubit.dart';
import '../../features/profile_builder/presentation/controllers/profile_status_cubit.dart';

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
  sl.registerLazySingleton<RegistrationRemoteDataSource>(
    () => RegistrationRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<RegistrationRepository>(
    () => RegistrationRepositoryImpl(
      remoteDataSource: sl<RegistrationRemoteDataSource>(),
      tokenStorage: sl<TokenStorage>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerFactory(() => SignInUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => SignOutUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => GetCurrentUserUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => RequestPasswordResetUseCase(sl<AuthRepository>()));
  sl.registerFactory(() => ResetPasswordUseCase(sl<AuthRepository>()));
  sl.registerFactory(
    () => GetRegistrationOptionsUseCase(sl<RegistrationRepository>()),
  );
  sl.registerFactory(
    () => SendRegistrationCodeUseCase(sl<RegistrationRepository>()),
  );
  sl.registerFactory(
    () => ConfirmRegistrationCodeUseCase(sl<RegistrationRepository>()),
  );
  sl.registerFactory(() => SignUpUseCase(sl<RegistrationRepository>()));
  sl.registerFactory(
    () => RegistrationCubit(
      sendRegistrationCode: sl<SendRegistrationCodeUseCase>(),
      confirmRegistrationCode: sl<ConfirmRegistrationCodeUseCase>(),
      signUp: sl<SignUpUseCase>(),
      saveProfileDraft: sl<SaveProfileDraftUseCase>(),
    ),
  );
  sl.registerFactory(
    () => RegistrationOptionsCubit(
      getOptions: sl<GetRegistrationOptionsUseCase>(),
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
  sl.registerLazySingleton<ProfileBuilderRemoteDataSource>(
    () => ProfileBuilderRemoteDataSourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<ProfileDraftRepository>(
    () => ProfileDraftRepositoryImpl(
      localDataSource: sl<ProfileDraftLocalDataSource>(),
      remoteDataSource: sl<ProfileBuilderRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerLazySingleton<IdentityVerificationRepository>(
    () => IdentityVerificationRepositoryImpl(
      remoteDataSource: sl<ProfileBuilderRemoteDataSource>(),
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
    () => GetProfileStatusUseCase(sl<ProfileDraftRepository>()),
  );
  sl.registerFactory(
    () => GetIdentityVerificationStatusUseCase(
      sl<IdentityVerificationRepository>(),
    ),
  );
  sl.registerFactory(
    () =>
        SubmitIdentityVerificationUseCase(sl<IdentityVerificationRepository>()),
  );
  sl.registerFactory(
    () => ProfileBuilderCubit(
      loadDraft: sl<LoadProfileDraftUseCase>(),
      saveDraft: sl<SaveProfileDraftUseCase>(),
      submitProfile: sl<SubmitProfileUseCase>(),
    ),
  );
  sl.registerFactory(
    () => ProfileStatusCubit(
      loadDraft: sl<LoadProfileDraftUseCase>(),
      getStatus: sl<GetProfileStatusUseCase>(),
    ),
  );
}
