import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/cubit/authcubit/auth_cubit.dart';
import 'package:grabber/cubit/cartcubit/cart_cubit.dart';
import 'package:grabber/cubit/favcubit/favorite_cubit.dart';
import 'package:grabber/cubit/quantitycubit/quantitycubit.dart';
import 'package:grabber/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => FavoriteCubit()),
          BlocProvider(create: (_) => CartCubit()),
          BlocProvider(create: (_) => QuantityCubit()),
          BlocProvider(create: (_) => AuthCubit()),
          BlocProvider(create: (_) => AuthCubit()..checkAuth()),
        ],
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          debugShowCheckedModeBanner: false,
          title: 'Grabber App',
          theme: ThemeData(scaffoldBackgroundColor: Colors.white),
          home: const SplashView(),
        );
      },
    );
  }
}
