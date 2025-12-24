import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:keyvo/core/themes/app_colors.dart';
import 'package:keyvo/core/themes/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/router/app_router.dart';
import 'features/auth/data/auth_remote_data_source.dart';
import 'features/auth/data/auth_repository_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';

class KeyvoApp extends StatelessWidget {
  const KeyvoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final supabase = Supabase.instance.client;
        final remote = AuthRemoteDataSource(supabase);
        final repository = AuthRepositoryImpl(remote);

        final bloc = AuthBloc(repository);
        bloc.add(AuthStarted());

        return bloc;
      },
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MaterialApp.router(
            title: 'KEYVO',

            theme: ThemeData(
              useMaterial3: false,
              scaffoldBackgroundColor: Kcolors.background,
              appBarTheme: const AppBarTheme(
                backgroundColor: Kcolors.background,
              ),
            ),
            darkTheme: AppTheme.light(),
            themeMode: ThemeMode.system,
            routerConfig: AppRouter.router,

            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
