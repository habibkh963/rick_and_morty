import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:upgrader/upgrader.dart';

import 'Features/Splash/Views/splash_screen.dart';
import 'Shared/Data/local/cache_helper.dart';
import 'Shared/Data/local/hive_service.dart';
import 'Shared/Data/remote/dio_helper.dart';
import 'Shared/Function/Animated_navigator.dart';
import 'Shared/localeCubit/locale_cubit.dart';
import 'Shared/themeCubit/theme_cubit.dart';
import 'Shared/styles/Theme.dart';
import 'Shared/styles/color.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // optional, allows upside down
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: AppColor.textFieldBack,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  // await initHiveForFlutter(); // required for caching
  //   final HttpLink httpLink = HttpLink('https://rickandmortyapi.com/graphql');
  // Initialize Hive for local storage
  await HiveService.init();

  // GraphQL initialization commented out - replaced with REST API
  // await initHiveForFlutter(); // required for caching
  // final HttpLink httpLink = HttpLink('https://rickandmortyapi.com/graphql');
  // final ValueNotifier<GraphQLClient> client = ValueNotifier(
  //   GraphQLClient(link: httpLink, cache: GraphQLCache(store: HiveStore())),
  // );
  // Bloc.observer = MyBlocObserver();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LocaleCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: BlocBuilder<LocaleCubit, ChangeLocaleState>(
        builder: (context, state) {
          return ScreenUtilInit(
            designSize: const Size(360, 800),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              DioHelper.init(context: context);
              return BlocBuilder<ThemeCubit, ThemeState>(
                builder: (context, themeState) {
                  final isDarkMode = context.read<ThemeCubit>().isDarkMode;

                  return MaterialApp(
                    navigatorKey: navigatorKey,
                    useInheritedMediaQuery: true,
                    // builder: DevicePreview.appBuilder,
                    themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
                    color: AppColor.appColor,
                    theme: appTheme(isDarkMode: isDarkMode),
                    darkTheme: appTheme(isDarkMode: true),
                    supportedLocales: [
                      Locale('en', ''), // English
                      // Spanish
                    ],
                    localeResolutionCallback: (deviceLocale, supportedLocales) {
                      for (var locale in supportedLocales) {
                        if (deviceLocale != null &&
                            deviceLocale.languageCode == locale.languageCode) {
                          return deviceLocale;
                        }
                      }

                      // If the desired locale is not supported, return a default locale (e.g., 'en')
                      return supportedLocales.first;
                    },
                    locale:
                        CacheHelper.getData(key: 'locale') != null
                            ? Locale(CacheHelper.getData(key: 'locale'))
                            : const Locale('ar'),
                    localizationsDelegates: [
                      // AppLocalizations.delegate,
                      // Required for built-in Flutter localizations (e.g., Material Components)
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    debugShowCheckedModeBanner: false,
                    routes: {
                      '/':
                          (context) => UpgradeAlert(
                            upgrader: Upgrader(
                              // debugLogging: true,
                              // debugDisplayAlways: true,
                              storeController: UpgraderStoreController(
                                onAndroid: () => UpgraderPlayStore(),
                                // oniOS: () => UpgraderAppcastStore(appcastURL: appcastURL),
                              ),
                              messages: UpgraderMessages(
                                code:
                                    CacheHelper.getData(key: 'locale') ?? "ar",
                              ),
                              // debugLogging: true,
                            ),
                            child: SplashScreen(),
                          ),
                    },
                    title: 'Rick And Morty',

                    initialRoute: '/',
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
