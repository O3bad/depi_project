// Fixed app router
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';

import '../../features/products/presentation/screens/home_screen.dart';
import '../../features/products/presentation/screens/cart_screen.dart';
import '../../features/products/presentation/screens/search_screen.dart';
import '../../features/products/presentation/screens/profile_screen.dart';

import '../../features/products/presentation/screens/product_list_screen.dart';
import '../../features/products/presentation/screens/product_details_screen.dart';
import '../../features/products/presentation/screens/checkout_screen.dart';
import '../../features/products/presentation/screens/order_confirmation_screen.dart';
import '../../features/products/presentation/screens/order_history_screen.dart';

import '../../features/seller/presentation/screens/onboarding_1.dart';
import '../../features/seller/presentation/screens/onboarding_2.dart';
import '../../features/seller/presentation/screens/onboarding_3.dart';
import '../../features/seller/presentation/screens/seller_dashboard.dart';
import '../../features/seller/presentation/screens/seller_product_list.dart';
import '../../features/seller/presentation/screens/add_product_screen.dart';
import '../../features/seller/presentation/screens/seller_order_list.dart';
import '../../features/seller/presentation/screens/seller_order_details.dart';
import '../../features/seller/presentation/screens/seller_earnings_screen.dart';
import '../../features/seller/presentation/screens/write_review_screen.dart';
import '../../features/seller/presentation/screens/seller_profile_screen.dart';

import '../theme/saudi_theme.dart';

import '../../features/products/presentation/screens/wishlist_screen.dart';
import '../../features/products/presentation/screens/notifications_screen.dart';
import '../../widgets/noon_bottom_nav.dart';
import '../../cubits/shopping_cubit.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',

  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),

    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),

    // ── Onboarding ──────────────────────────────────────────────────────
    GoRoute(
      path: '/onboarding/1',
      builder: (context, state) => const Onboarding1(),
    ),
    GoRoute(
      path: '/onboarding/2',
      builder: (context, state) => const Onboarding2(),
    ),
    GoRoute(
      path: '/onboarding/3',
      builder: (context, state) => const Onboarding3(),
    ),

    // ── Seller screens (standalone, no customer shell) ──────────────────
    GoRoute(
      path: '/provider-home',
      builder: (context, state) => const SellerDashboard(),
    ),
    GoRoute(
      path: '/seller/dashboard',
      builder: (context, state) => const SellerDashboard(),
    ),
    GoRoute(
      path: '/seller/products',
      builder: (context, state) => const SellerProductList(),
    ),
    GoRoute(
      path: '/seller/add-product',
      builder: (context, state) => const AddProductScreen(),
    ),
    GoRoute(
      path: '/seller/orders',
      builder: (context, state) => const SellerOrderList(),
    ),
    GoRoute(
      path: '/seller/orders/:id',
      builder: (context, state) => const SellerOrderDetails(),
    ),
    GoRoute(
      path: '/seller/earnings',
      builder: (context, state) => const SellerEarningsScreen(),
    ),
    GoRoute(
      path: '/seller/profile',
      builder: (context, state) => const SellerProfileScreen(),
    ),

    // ── Review ──────────────────────────────────────────────────────────
    GoRoute(
      path: '/write-review',
      builder: (context, state) => const WriteReviewScreen(),
    ),

    // ── Customer shell (bottom nav) ─────────────────────────────────────
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/user-home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/admin-home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/search',
          builder: (context, state) => const SearchScreen(),
        ),
        GoRoute(
          path: '/cart',
          builder: (context, state) => const CartScreen(),
        ),
        GoRoute(
          path: '/account',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: '/products',
          builder: (context, state) => const ProductListScreen(),
        ),
        GoRoute(
          path: '/products/:id',
          builder: (context, state) => ProductDetailsScreen(
            productId: state.pathParameters['id'] ?? '',
          ),
        ),
        GoRoute(
          path: '/orders',
          builder: (context, state) => const OrderHistoryScreen(),
        ),
        GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutScreen(),
        ),
        GoRoute(
          path: '/wishlist',
          builder: (context, state) => const WishlistScreen(),
        ),
        GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationsScreen(),
        ),
      ],
    ),

    GoRoute(
      path: '/order-confirmation',
      builder: (context, state) => OrderConfirmationScreen(
        orderId: state.uri.queryParameters['orderId'] ?? '',
        total: double.tryParse(state.uri.queryParameters['total'] ?? '0') ?? 0,
      ),
    ),
  ],
);

class MainShell extends StatefulWidget {
  final Widget child;

  const MainShell({
    super.key,
    required this.child,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    if (location == '/' ||
        location == '/user-home' ||
        location == '/admin-home') {
      return 0;
    }

    if (location == '/search') return 1;
    if (location == '/cart') return 2;
    if (location == '/account') return 3;

    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/search');
        break;
      case 2:
        context.go('/cart');
        break;
      case 3:
        context.go('/account');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BlocBuilder<ShoppingCubit, ShoppingState>(
        builder: (context, state) {
          return NoonBottomNav(
            currentIndex: _calculateSelectedIndex(context),
            onTap: (index) => _onItemTapped(index, context),
            cartBadge: state.cartCount > 0 ? state.cartCount : null,
          );
        },
      ),
    );
  }
}
