// import 'package:bloc_course/ui/views/home_page_locale/app_localizations.dart';
// import 'package:bloc_course/ui/views/home_page_locale/cubit/locale_cubit.dart';
// import 'package:bloc_course/ui/views/home_page_locale/home_page_locale.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => LocaleCubit()..getSavedLanguage(),
//         ),
//       ],
//       child: BlocBuilder<LocaleCubit, ChangeLocaleState>(
//         builder: (context, state) {
//           return MaterialApp(
//             locale: state.locale,
//             supportedLocales: const [
//               Locale('en'),
//               Locale('ar'),
//             ],
//             localizationsDelegates: const [
//               AppLocalizations.delegate,
//               GlobalMaterialLocalizations.delegate,
//               GlobalWidgetsLocalizations.delegate,
//               GlobalCupertinoLocalizations.delegate,
//             ],
//             localeListResolutionCallback: (locales, supportedLocales) {
//               for (var locale in supportedLocales) {
//                 if (locales != null &&
//                     locales[0].languageCode == locale.languageCode) {
//                   return locales[0];
//                 }
//                 ;
//               }
//               return supportedLocales.first;
//             },
//             title: 'Flutter Demo',
//             debugShowCheckedModeBanner: false,
//             theme: ThemeData(
//               colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//               useMaterial3: true,
//             ),
//             home: HomePageLocale(),
//           );
//         },
//       ),
//     );
//   }
// }
