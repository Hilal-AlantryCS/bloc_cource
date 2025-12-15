import 'package:bloc_course/ui/views/home_page_counter_bloc/widgets/buttons_widget.dart';
import 'package:bloc_course/ui/views/home_page_counter_bloc/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageCounterBloc extends StatelessWidget {
  const HomePageCounterBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Bloc"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Counter Value is :",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                if (state is CounterInitial) {
                  return const Text(
                    "0",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.blueGrey,
                    ),
                  );
                } else if (state is CounterValueChangedState) {
                  return Text(
                    "${state.counter}",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.blueGrey,
                    ),
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton: const ButtonsWidget(),
    );
  }
}
