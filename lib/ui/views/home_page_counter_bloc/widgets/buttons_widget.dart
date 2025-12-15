import 'package:bloc_course/ui/views/home_page_counter_bloc/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtonsWidget extends StatelessWidget {
  const ButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          onPressed: () {
            BlocProvider.of<CounterBloc>(context).add(IncreamentEvent());
          },
          child: const Icon(Icons.add),
        ),
        const SizedBox(height: 10),
        FloatingActionButton(
          onPressed: () {
            BlocProvider.of<CounterBloc>(context).add(ResertEvent());
          },
          child: const Icon(Icons.exposure_zero),
        ),
        const SizedBox(height: 10),
        FloatingActionButton(
          onPressed: () {
            // BlocProvider.of<CounterBloc>(context).add(DecreamentEvent());
            context.read<CounterBloc>().add(DecreamentEvent());
          },
          child: const Icon(Icons.remove),
        ),
      ],
    );
  }
}
