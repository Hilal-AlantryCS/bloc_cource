import 'package:bloc_course/ui/views/home_page_locale/app_localizations.dart';
import 'package:bloc_course/ui/views/home_page_locale/cubit/locale_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPageLocale extends StatelessWidget {
  const SettingsPageLocale({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "settings".tr(context),
          ),
        ),
        body: Center(
          child: BlocConsumer<LocaleCubit, ChangeLocaleState>(
            listener: (context, state) {
              Navigator.of(context).pop();
            },
            builder: (context, state) {
              return DropdownButton<String>(
                value: state.locale.languageCode,
                icon: Icon(
                  Icons.keyboard_arrow_down,
                ),
                items: [
                  DropdownMenuItem(
                    value: 'ar',
                    child: Text('العربية'),
                  ),
                  DropdownMenuItem(
                    value: 'en',
                    child: Text('English'),
                  ),
                ],
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    //* BlocProvider.of<LocaleCubit>(context)
                    //*     .changeLanguageCode(newValue);
                    context.read<LocaleCubit>().changeLanguageCode(newValue);
                  }
                },
              );
            },
          ),
          // child: BlocListener<LocaleCubit, LocaleState>(
          //   listener: (context, state) {
          //     if (state is ChangeLocaleState) {
          //       Navigator.of(context).pop();
          //     }
          //   },
          //   child: BlocBuilder<LocaleCubit, LocaleState>(
          //     builder: (context, state) {
          //       if (state is ChangeLocaleState) {
          //         return DropdownButton<String>(
          //           value: state.locale.languageCode,
          //           icon: Icon(
          //             Icons.keyboard_arrow_down,
          //           ),
          //           items: [
          //             DropdownMenuItem(
          //               value: 'ar',
          //               child: Text('العربية'),
          //             ),
          //             DropdownMenuItem(
          //               value: 'en',
          //               child: Text('English'),
          //             ),
          //           ],
          //           onChanged: (String? newValue) {
          //             if (newValue != null) {
          //               //* BlocProvider.of<LocaleCubit>(context)
          //               //*     .changeLanguageCode(newValue);
          //               context
          //                   .read<LocaleCubit>()
          //                   .changeLanguageCode(newValue);
          //             }
          //           },
          //         );
          //       } else {
          //         return const CircularProgressIndicator(); // حالة تحميل
          //       }
          //     },
          //   ),
          // ),
        ),
      ),
    );
  }
}
