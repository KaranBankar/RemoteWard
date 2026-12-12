import 'package:get_it/get_it.dart';

import '../../data/database/app_database.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/biometric_service.dart';
import '../../data/services/csv_export_service.dart';
import '../../data/services/database_service.dart';
import '../../data/services/device_info_service.dart';
import '../../data/services/media_storage_service.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  final auth = AuthService();
  await auth.prepare();
  getIt.registerSingleton<AuthService>(auth);

  getIt.registerSingleton<MediaStorageService>(MediaStorageService());

  final database = AppDatabase();
  getIt.registerSingleton<AppDatabase>(database);
  getIt.registerSingleton<DatabaseService>(DatabaseService(database));
  getIt.registerSingleton<DeviceInfoService>(DeviceInfoService());
  getIt.registerSingleton<BiometricService>(BiometricService());
  getIt.registerSingleton<CsvExportService>(CsvExportService());
}
