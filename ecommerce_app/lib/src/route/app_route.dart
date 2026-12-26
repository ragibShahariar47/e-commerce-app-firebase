import 'package:ecommerce_app/src/features/account/account_screen.dart';
import 'package:ecommerce_app/src/features/account/data/fake_auth_repo.dart';
import 'package:ecommerce_app/src/features/checkout/checkout_screen.dart';
import 'package:ecommerce_app/src/features/leave_review_page/leave_review_screen.dart';
import 'package:ecommerce_app/src/features/orders_list/orders_list_screen.dart';
import 'package:ecommerce_app/src/features/product_page/product_screen.dart';
import 'package:ecommerce_app/src/features/products_list/presentation/products_list_screen.dart';
import 'package:ecommerce_app/src/features/shopping_cart/shopping_cart_screen.dart';
import 'package:ecommerce_app/src/route/go_router_refreash_stream.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

enum AppRoute {
  home,
  account,
  orders,
  cart,
  checkout,
  signin,
  product,
  leaveReview
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return GoRouter(
    redirect: (context, state){
          bool isLoggedIn = authRepository.currentUser != null;
          final path = state.uri.path;
          if (isLoggedIn){
            if (path == '/signin'){
              return '/';
            }
          }else{
            if (path == "/account" || path == "/orders"){
              return '/';
            }
          }
          return null;
        },
    refreshListenable: GoRouterRefreshStream(authRepository.authStateChanges()),
    routes: [
    GoRoute(
        path: '/',
        
        name: AppRoute.home.name,
        
        builder: (context, state) => ProductsListScreen(),
        routes: [
          GoRoute(
              path: 'product/:id',
              name: AppRoute.product.name,
              builder: (context, state) {
                final id = state.pathParameters['id'];
                return ProductScreen(productId: id!);
              },
              routes: [
                GoRoute(
                  path: 'review',
                  name: AppRoute.leaveReview.name,
                  pageBuilder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return MaterialPage(
                        fullscreenDialog: true,
                        key: state.pageKey,
                        child: LeaveReviewScreen(
                          productId: id,
                        ));
                  },
                ),
              ]),
          GoRoute(
              path: 'cart',
              name: AppRoute.cart.name,
              pageBuilder: (context, state) {
                return MaterialPage(
                    fullscreenDialog: true,
                    key: state.pageKey,
                    child: ShoppingCartScreen());
              },
              routes: [
                GoRoute(
                  path: 'checkout',
                  name: AppRoute.checkout.name,
                  pageBuilder: (context, state) {
                    return MaterialPage(
                        fullscreenDialog: true,
                        key: state.pageKey,
                        child: CheckoutScreen());
                  },
                ),
              ]),
          GoRoute(
            path: 'orders',
            name: AppRoute.orders.name,
            pageBuilder: (context, state) {
              return MaterialPage(
                  fullscreenDialog: true,
                  key: state.pageKey,
                  child: OrdersListScreen());
            },
          ),
          GoRoute(
            path: 'account',
            name: AppRoute.account.name,
            pageBuilder: (context, state) {
              return MaterialPage(
                  fullscreenDialog: true,
                  key: state.pageKey,
                  child: AccountScreen());
            },
          ),
        ])
  ]);
});
