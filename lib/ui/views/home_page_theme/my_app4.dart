// import 'package:bloc_course/core/theme/bloc/theme_bloc.dart';
// import 'package:bloc_course/ui/views/home_page_theme/home_page_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<ThemeBloc>(
//       create: (context) => ThemeBloc()..add(GetCurrentThemeEvent()),
//       child: BlocBuilder<ThemeBloc, ThemeState>(
//         builder: (context, state) {
//           if (state is LoadedThemeState) {
//             return MaterialApp(
//               theme: state.themeData,
//               title: 'Flutter Demo',
//               debugShowCheckedModeBanner: false,
//               home: HomePageTheme(),
//             );
//           }
//           return Container();
//         },
//       ),
//     );
//   }
// }
