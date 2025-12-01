import 'package:demo/book_locker_page.dart';
import 'package:demo/card_otp_page.dart';
import 'package:demo/card_payment_page.dart';
import 'package:demo/find_locker_map_page.dart';
import 'package:demo/find_locker_page.dart';
import 'package:demo/home_page.dart';
import 'package:demo/locker_duration_page.dart';
import 'package:demo/locker_otp_page.dart';
import 'package:demo/login_page.dart';
import 'package:demo/my_locker_page.dart';
import 'package:demo/otp_page.dart';
import 'package:demo/payment_complete_page.dart';
import 'package:demo/payment_page.dart';
import 'package:demo/profile_page.dart';
import 'package:demo/signup_page.dart';
import 'package:demo/thank_you_page.dart';
import 'package:demo/upi_app_page.dart';
import 'package:demo/upi_payment_page.dart';
import 'package:demo/welcome_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/otpscreen': (context) => const OtpPage(),
        '/home': (context) => const NBHomePage(),
        '/mylocker': (context) => const MyLockerPage(),
        '/lockerotp': (context) => LockerOtpPage(),
        '/thankyou': (context) => ThankYouPage(),
        '/bookerlocker': (context) => BookLockerPage(),
        '/sellockerduratioon': (context) => SelectLockerDurationPage(),
        '/payment': (context) => PaymentPage(),
        '/cardpayment': (context) => CardPaymentPage(),
        '/cardOtp': (context) => CardOtpPage(),
        '/paymentComplete': (context) => PaymentCompletePage(),
        '/upipayment': (context) => UpiPaymentPage(),
        '/upiapp': (context) => UpiAppPage(),
        '/findlocker': (context) => FindLockerAccessPage(),
        '/findermap': (context) => FindLockerMapPage(),
        'profile': (context) => ProfilePage(),
      },
      home: const WelcomePage(),
    );
  }
}
