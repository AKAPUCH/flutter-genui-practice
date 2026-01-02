part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

final class HomeSurfaceAddEvent extends HomeEvent {
  final String surfeceId;

  HomeSurfaceAddEvent({required this.surfeceId});
}

final class HomeSurfaceRemoveEvent extends HomeEvent {
  final String surfeceId;

  HomeSurfaceRemoveEvent({required this.surfeceId});
}

final class HomeUserTextInputEvent extends HomeEvent {
  final String text;

  HomeUserTextInputEvent({required this.text});
}
