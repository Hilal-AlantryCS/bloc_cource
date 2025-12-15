import 'package:bloc_course/ui/views/home_page_theme/theme/app_theme.dart';
import 'package:bloc_course/ui/views/home_page_theme/theme/bloc/theme_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPageTheme extends StatelessWidget {
  const SettingsPageTheme({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Settings Theme"),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: AppTheme.values.length,
          itemBuilder: (context, index) {
            final itemAppTheme = AppTheme.values[index];
            return Card(
              color: appThemeData[itemAppTheme]!.primaryColor,
              child: ListTile(
                title: Text(
                  itemAppTheme.name,
                  style: appThemeData[itemAppTheme]!.textTheme.titleMedium,
                ),
                onTap: () {
                  context
                      .read<ThemeBloc>()
                      .add(ThemeChangedEvent(theme: itemAppTheme));
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
