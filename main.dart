import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'features/cart/presentation/viewmodels/cart_viewmodel.dart';
import 'features/checkout/presentation/viewmodels/checkout_viewmodel.dart';
import 'features/laundry/presentation/viewmodels/laundry_viewmodel.dart';
import 'features/orders/presentation/viewmodels/order_viewmodel.dart';
import 'features/pickup/presentation/viewmodels/pickup_viewmodel.dart';
import 'features/profile/presentation/viewmodels/profile_viewmodel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()..bootstrap()),
        ChangeNotifierProvider(create: (_) => LaundryViewModel()..loadInitialData()),
        ChangeNotifierProvider(create: (_) => PickupViewModel()),
        ChangeNotifierProvider(create: (_) => CartViewModel()),
        ChangeNotifierProvider(create: (_) => CheckoutViewModel()),
        ChangeNotifierProvider(create: (_) => OrderViewModel()),
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
      ],
      child: const LaundryAtelierApp(),
    ),
  );
}
