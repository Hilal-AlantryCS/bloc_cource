// import 'package:bloc_course/ui/views/home_page_connection/bloc/internet_bloc.dart';
import 'package:bloc_course/ui/views/home_page_connection/cubit/internet_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageConnection extends StatelessWidget {
  const HomePageConnection({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Home"),
        ),
        // body: BlocBuilder<InternetBloc, InternetState>(
        // body: BlocBuilder<InternetCubit, InternetState>(
        //   builder: (context, state) {
        //     if (state is ConnectedState) {
        //       return bulidTextWidget(state.message);
        //     } else if (state is NotConnectedState) {
        //       return bulidTextWidget(state.message);
        //     } else {
        //       return const SizedBox();
        //     }
        //   },
        // ),
        body: BlocConsumer<InternetCubit, InternetState>(
          listener: (context, state) {
            if (state is NotConnectedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
            if (state is ConnectedState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is ConnectedState) {
              return bulidTextWidget(state.message);
            } else if (state is NotConnectedState) {
              return bulidTextWidget(state.message);
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }

  Center bulidTextWidget(String message) {
    return Center(
      child: Text(
        message,
        style: const TextStyle(fontSize: 30),
      ),
    );
  }
}
