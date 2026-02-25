import 'package:auth_with_strapi/src/core/constants/theme/app_theme.dart';
import 'package:auth_with_strapi/src/core/utils/storageService/storage_service.dart';
import 'package:auth_with_strapi/src/features/auth/login/data/repository/login_repo_impl.dart';
import 'package:auth_with_strapi/src/features/auth/register/data/datasource/register_datasource_impl.dart';
import 'package:auth_with_strapi/src/features/auth/register/data/repository/register_repository_impl.dart';
import 'package:auth_with_strapi/src/features/auth/register/domain/useCase/register_use_case.dart';
import 'package:auth_with_strapi/src/features/auth/register/presentation/cubit/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/login/data/datasource/login_data_source_impl.dart';
import '../../features/auth/login/domain/useCase/login_use_case.dart';
import '../../features/auth/login/presentation/cubit/login_cubit.dart';
import '../router/app_router.dart';
import '../router/app_routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => RegisterCubit(
            registerUseCase: RegisterUseCase(
              registerRepository: RegisterRepositoryImpl(
                RegisterDataSourceImpl(),
              ),
            ),
          ),
        ),
        BlocProvider(
          create: (context) =>
              LoginCubit(LoginUseCase(LoginRepoImpl(LoginDataSourceImpl()))),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Auth with strapi",
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        onGenerateRoute: AppRouter.onGenerateRoute,
        initialRoute: StorageService.get("token") != null
            ? AppRoutes.profile
            : AppRoutes.onboarding,
      ),
    );
  }
}
