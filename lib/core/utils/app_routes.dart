import 'package:flutter/material.dart';

import '../../presentation/about/about_us_screen.dart';
import '../../presentation/auth/login_screen.dart';
import '../../presentation/auth/otp_verification_screen.dart';
import '../../presentation/auth/phone_login_screen.dart';
import '../../presentation/bloc/bloc_widget/qoute_page.dart';
import '../../presentation/contact/contact_us_screen.dart';
import '../../presentation/cubit/qoute_page.dart';
import '../../presentation/custom_widget/dashboard_screen.dart';
import '../../presentation/feedback/feedback_screen.dart';
import '../../presentation/getx/quotes_page.dart';
import '../../presentation/inherited_widget/quotes_page.dart';
import '../../presentation/isolate/isolate_in_flutter.dart';
import '../../presentation/mixin/quotes_page_mixin.dart';
import '../../presentation/post/posts_feed_screen.dart';
import '../../presentation/profile/profile_page.dart';
import '../../presentation/provider/quotes_page.dart';
import '../../presentation/riverpod/quotes_page.dart';
import '../../presentation/set_state/quotes_page_state.dart';
import '../../presentation/settings/settings_screen.dart';
import '../../presentation/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String phoneLogin = '/phone_login';
  static const String otpVerification = '/otp_verification';
  static const String dashboard = '/dashboard';
  static const String setState = '/set_state';
  static const String inheritedWidget = '/inherited_widget';
  static const String provider = '/provider';
  static const String bloc = '/bloc';
  static const String cubit = '/cubit';
  static const String riverpod = '/riverpod';
  static const String getx = '/getx';
  static const String mixin = '/mixin';
  static const String isolateInFlutter = '/isolateInFlutter';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String aboutUs = '/about_us';
  static const String feedback = '/feedback';
  static const String contactUs = '/contact_us';
  static const String posts = '/posts';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => const SplashScreen(),
      login: (context) => const LoginScreen(),
      phoneLogin: (context) => const PhoneLoginScreen(),
      otpVerification: (context) {
        final phone = ModalRoute.of(context)?.settings.arguments as String? ?? '';
        return OtpVerificationScreen(phoneNumber: phone);
      },
      dashboard: (context) => const DashboardScreen(),
      setState: (context) => const QuotesPageState(),
      inheritedWidget: (context) => const InheritedWidgetQuotesPage(),
      provider: (context) => const ProviderQuotesPage(),
      bloc: (context) => const QuotesPage(),
      cubit: (context) => const CubitQuotesPage(),
      riverpod: (context) => const RiverpodQuotesPage(),
      getx: (context) => const GetXQuotesPage(),
      mixin: (context) => const MixinQuotesPage(),
      isolateInFlutter: (context) => const IsolateInFlutter(),
      profile: (context) => const ProfilePage(),
      settings: (context) => const SettingsScreen(),
      aboutUs: (context) => const AboutUsScreen(),
      feedback: (context) => const FeedbackScreen(),
      contactUs: (context) => const ContactUsScreen(),
      posts: (context) => const PostsFeedScreen(),
    };
  }
}
