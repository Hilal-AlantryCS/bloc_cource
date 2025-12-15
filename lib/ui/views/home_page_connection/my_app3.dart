// // import 'package:bloc_course/ui/views/home_page_connection/bloc/internet_bloc.dart';
// import 'package:bloc_course/ui/views/home_page_connection/cubit/internet_cubit.dart';
// import 'package:bloc_course/ui/views/home_page_connection/home_page_connection.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => InternetCubit()..checkConnection(),
//       // create: (context) => InternetBloc(),
//       child: MaterialApp(
//         title: 'Flutter Demo',
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           useMaterial3: true,
//         ),
//         home: HomePageConnection(),
//       ),
//     );
//   }
// }
