import 'package:accounting_app/modules/auth/config/helpers/validate_route.dart';
import 'package:accounting_app/modules/auth/presentation/screens/screens.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final StatefulShellBranch authRoutes = StatefulShellBranch(
  initialLocation: '/auth-login',
  routes: [
    GoRoute(
      path: '/auth-login',
      name: LoginScreen.name,
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
      redirect: (context, state) async {
        final validationRoute = ValidateRoute();

        final isLogin = await validationRoute.validateLogin();

        if (isLogin) return '/auth-profile';

        final isRegister = await validationRoute.validateRegister();

        if (isRegister) return '/auth-login';

        return '/auth/information';
      },
    ),
    GoRoute(
      path: '/auth/information',
      name: AuthInformationScreen.name,
      builder: (context, state) => const AuthInformationScreen(),
    ),
    GoRoute(
      path: '/auth/register',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        transitionDuration: const Duration(milliseconds: 300),
        child: const RegisterScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offset = Tween<Offset>(
            begin: const Offset(
                1, 0), // empieza fuera de la pantalla, a la derecha
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic)).animate(animation);

          return SlideTransition(position: offset, child: child);
        },
      ),
    ),
    GoRoute(
      path: '/auth-profile',
      name: ProfileScreen.name,
      builder: (BuildContext context, GoRouterState state) {
        return const ProfileScreen();
      },
    ),
  ],
);
