import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/screens.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/cubits/language/language_cubit.dart';
import 'package:sona_mobile/core/presentation/cubits/theme/theme_cubit.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => BaseInjection.get<AuthBloc>()),
        BlocProvider(create: (_) => BaseInjection.get<LanguageCubit>()),
        BlocProvider(create: (_) => BaseInjection.get<ThemeCubit>()),

      ],
      child: const _AppRouterView(),
    );
  }
}

class _AppRouterView extends StatefulWidget {
  const _AppRouterView();

  @override
  State<_AppRouterView> createState() => _AppRouterViewState();
}

class _AppRouterViewState extends State<_AppRouterView> {
  @override
  void initState() {
    super.initState();
    // It's safe to use `context.read` in initState for a widget
    // that is a direct child of the provider, as is the case here.
    AppRouter.createRouter(context.read<AuthBloc>());
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeCubit>().state;
    final locale = context.watch<LanguageCubit>().state;

    return ScreenUtilInit(
      designSize: Screens.designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: Strings.appName,
          theme: ThemeData.light(useMaterial3: true).copyWith(
            appBarTheme: AppBarTheme(
              foregroundColor: Colors.black,
              titleTextStyle: AppBarTheme.of(context).titleTextStyle?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          darkTheme: ThemeData.dark(useMaterial3: true).copyWith(
            appBarTheme: AppBarTheme(
              foregroundColor: Colors.black,
              titleTextStyle: AppBarTheme.of(context).titleTextStyle?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          themeMode: themeMode,
          locale: locale,
          localizationsDelegates: L10n.localizationsDelegates,
          supportedLocales: L10n.supportedLocales,
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
        );
      },
    );
  }
}
