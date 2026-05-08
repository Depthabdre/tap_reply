import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import '../core/network/network_info.dart';
// import 'app_router.dart'; // Uncomment when routing is added

final sl = GetIt.instance;

Future<void> init() async {
  // 1. Core & External
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnection());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // 2. Features (e.g., Reply Feature)
  // await reply_di.initReplyFeature();
  
  // 3. App Router
  // sl.registerLazySingleton<AppRouter>(() => AppRouter());
}
