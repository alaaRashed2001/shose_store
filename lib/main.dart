import 'dart:io';
import 'package:shose_store/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shose_store/presentation/controller/locale_cubit.dart';
import 'presentation/controller/connection_cubit.dart';
import 'presentation/screens/internet_check_screen.dart';
import 'presentation/screens/splash_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ScreenUtil.ensureScreenSize();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ConnectionCubit()),
        BlocProvider(create: (context) => LocaleCubit()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (context, child) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp(
                theme: ThemeData(
                  scaffoldBackgroundColor: Colors.white,
                  appBarTheme: const AppBarTheme(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    iconTheme: IconThemeData(color: Colors.black),
                    titleTextStyle: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  useMaterial3: true,
                ),
                locale: locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                title: 'Shose Store',
                debugShowCheckedModeBanner: false,
                home: const SplashScreen(),
                builder: (context, child) {
                  return BlocBuilder<ConnectionCubit, ConnectionStatus>(
                    builder: (context, status) {
                      return SafeArea(
                        top: false,
                        bottom: Platform.isAndroid,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned.fill(child: child!),
                            if (status == ConnectionStatus.disconnected)
                              const Positioned.fill(
                                child: InternetCheckScreen(),
                              ),
                          ],
                        ),
                      );
                    },
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
