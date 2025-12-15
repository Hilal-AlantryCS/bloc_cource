// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'internet_bloc.dart';

@immutable
sealed class InternetState {}

final class InternetInitial extends InternetState {}

class ConnectedState extends InternetState {
  final String message;

  ConnectedState({
    required this.message,
  });
}

class NotConnectedState extends InternetState {
  final String message;

  NotConnectedState({
    required this.message,
  });
}
