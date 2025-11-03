import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'forgot_password_screen.dart';
import 'registration_success_screen.dart';
import 'account_info_screen.dart';
import 'start_screen.dart';
import 'home_page.dart';
import 'order_page.dart';
import 'forum_page.dart';
import 'profile_page.dart';
import 'change_password_screen.dart';
import 'providers/cart_provider.dart';
import 'providers/thema_provider.dart';
import 'providers/order_provider.dart'; 
import 'payment_page.dart';
import 'pages/belanja_tab_page.dart';
import 'ubah_password_page.dart';
import 'privasi_page.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()), 
        ChangeNotifierProvider(create: (_) => OrderProvider()), 
      ],
      child: const ResQFoodApp(),
    ),
  );
}

class ResQFoodApp extends StatelessWidget {
  const ResQFoodApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Provider.of<ThemeProvider>(context).isDarkMode;

    return MaterialApp(
      title: 'ResQFood App',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode
          ? ThemeData.dark().copyWith(
              scaffoldBackgroundColor: Colors.black,
              primaryColor: Colors.teal,
              textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Inter'),
            )
          : ThemeData(
              primarySwatch: Colors.teal,
              fontFamily: 'Inter',
              scaffoldBackgroundColor: Colors.white,
            ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StartScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/forgotPassword': (context) => const ForgotPasswordScreen(),
        '/success': (context) => const RegistrationSuccessScreen(),
        '/accountInfo': (context) => const AccountInfoScreen(),
        '/homepage': (context) => const HomePage(),
        '/order': (context) => const OrdersPage(),
        '/forum': (context) => const ForumPage(),
        '/profile': (context) => ProfilePage(toggleTheme: Provider.of<ThemeProvider>(context).toggleTheme),
        '/change-password': (context) => const ChangePasswordScreen(),
        '/payment': (context) {
  final cartProvider = Provider.of<CartProvider>(context, listen: false);
  return PaymentPage(items: cartProvider.items);
},
        '/belanja': (context) => const BelanjaTabPage(),
        '/ubah-password': (context) => const UbahPasswordPage(),
        '/privasi': (context) => const PrivasiPage(),
      },
    );
  }
}