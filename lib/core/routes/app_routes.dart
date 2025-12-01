import 'package:flutter/material.dart';

import '../../features/dashboard/presentation/dashboard_page.dart';
import '../../features/products/presentation/add_multiple_products_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String dashboard = '/';
  static const String addMultipleProducts = '/products/add-multiple';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case dashboard:
        return _buildAnimatedRoute(const DashboardPage());
      case addMultipleProducts:
        return _buildAnimatedRoute(const AddMultipleProductsPage());
      default:
        return _buildAnimatedRoute(const DashboardPage());
    }
  }

  static PageRouteBuilder<dynamic> _buildAnimatedRoute(Widget page) {
    return PageRouteBuilder<dynamic>(
      transitionDuration: const Duration(milliseconds: 260),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );

        final offsetTween = Tween<Offset>(
          begin: const Offset(0.08, 0.02),
          end: Offset.zero,
        );

        final opacityTween = Tween<double>(begin: 0, end: 1);

        return FadeTransition(
          opacity: opacityTween.animate(curved),
          child: SlideTransition(
            position: offsetTween.animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}




