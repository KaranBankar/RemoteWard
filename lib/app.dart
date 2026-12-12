import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/app_constants.dart';
import 'core/di/injection.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'data/models/device_owner.dart';
import 'data/services/auth_service.dart';
import 'data/services/biometric_service.dart';
import 'data/services/csv_export_service.dart';
import 'data/services/database_service.dart';
import 'data/services/device_info_service.dart';
import 'data/services/media_storage_service.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/bloc/auth_event.dart';
import 'features/auth/bloc/auth_state.dart';
import 'features/auth/view/login_screen.dart';
import 'features/export/bloc/export_bloc.dart';
import 'features/feedback/bloc/feedback_bloc.dart';
import 'features/feedback/bloc/feedback_event.dart';
import 'features/feedback/view/feedback_shell.dart';

class RemoteWardApp extends StatelessWidget {
  const RemoteWardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthBloc(getIt<AuthService>())..add(const AuthStarted()),
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        builder: (context, child) {
          final scaler = MediaQuery.textScalerOf(context);
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: scaler.clamp(minScaleFactor: 0.9, maxScaleFactor: 1.2),
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, next) =>
          previous.status != next.status || previous.owner?.uid != next.owner?.uid,
      builder: (context, state) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 420),
          child: switch (state.status) {
            AuthStatus.unknown => const _Splash(key: ValueKey('splash')),
            AuthStatus.authenticated => AuthenticatedScope(
              key: ValueKey(state.owner!.uid),
              owner: state.owner!,
            ),
            AuthStatus.unauthenticated || AuthStatus.authenticating => const LoginScreen(
              key: ValueKey('login'),
            ),
          },
        );
      },
    );
  }
}

class AuthenticatedScope extends StatelessWidget {
  const AuthenticatedScope({super.key, required this.owner});

  final DeviceOwner owner;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => FeedbackBloc(
            database: getIt<DatabaseService>(),
            media: getIt<MediaStorageService>(),
            devices: getIt<DeviceInfoService>(),
            owner: owner,
          )..add(const FeedbackOpened()),
        ),
        BlocProvider(
          create: (_) => ExportBloc(
            database: getIt<DatabaseService>(),
            csv: getIt<CsvExportService>(),
            media: getIt<MediaStorageService>(),
            biometric: getIt<BiometricService>(),
          ),
        ),
      ],
      child: const FeedbackShell(),
    );
  }
}

class _Splash extends StatelessWidget {
  const _Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Mark(),
            SizedBox(height: 16),
            Text(
              AppConstants.appNameUpper,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
                fontSize: 13,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.pine,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Text(
        'W',
        style: TextStyle(
          color: AppColors.moss,
          fontSize: 26,
          fontWeight: FontWeight.w700,
          fontFamily: 'PlusJakartaSans',
        ),
      ),
    );
  }
}
