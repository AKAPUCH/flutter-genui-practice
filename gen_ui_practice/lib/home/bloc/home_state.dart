part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  final Set<String> surfaceIdGroup;
  const HomeState({this.surfaceIdGroup = const {}});
}

final class HomeInitial extends HomeState {}

final class HomeLoading extends HomeState {}

final class HomeGenUiUpdated extends HomeState {
  const HomeGenUiUpdated({super.surfaceIdGroup});
}
