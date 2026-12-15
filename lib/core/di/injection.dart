import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../localization/locale_cubit.dart';
import '../network/dio_client.dart';

import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';

import '../../features/requests/data/datasources/requests_remote_datasource.dart';
import '../../features/requests/domain/repositories/requests_repository.dart';
import '../../features/requests/presentation/bloc/requests_cubit.dart';

import '../../features/offers/data/datasources/offers_remote_datasource.dart';
import '../../features/offers/domain/repositories/offers_repository.dart';
import '../../features/offers/presentation/bloc/offers_cubit.dart';
import '../../shared/data/firestore_app_data_service.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // ── External ─────────────────────────────────────────────────────────────
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);
  sl.registerLazySingleton(() => DioClient());
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // ── Core ──────────────────────────────────────────────────────────────────
  sl.registerLazySingleton(() => LocaleCubit());

  // ── Auth (Mock-first for seamless demo & offline/web reliability) ─────────
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthMockDataSource());
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerSingleton<AuthCubit>(AuthCubit(sl()));

  // ── Requests ──────────────────────────────────────────────────────────────
  sl.registerLazySingleton<RequestsRemoteDataSource>(
      () => RequestsMockDataSource());
  sl.registerLazySingleton<RequestsRepository>(
      () => RequestsRepositoryImpl(sl()));
  sl.registerFactory(() => RequestsCubit(sl()));

  // ── Offers ────────────────────────────────────────────────────────────────
  sl.registerLazySingleton<OffersRemoteDataSource>(
      () => OffersMockDataSource());
  sl.registerLazySingleton<OffersRepository>(() => OffersRepositoryImpl(sl()));
  sl.registerFactory(() => OffersCubit(sl()));

  // ── App Data Service ──────────────────────────────────────────────────────
  sl.registerLazySingleton(() => FirestoreAppDataService(sl(), useMockData: true));
}
