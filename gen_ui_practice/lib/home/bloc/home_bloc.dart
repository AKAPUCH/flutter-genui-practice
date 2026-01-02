import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:genui/genui.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeSurfaceAddEvent>(_onSurfaceAddEvent);
    on<HomeSurfaceRemoveEvent>(_onSurfaceRemoveEvent);
    on<HomeUserTextInputEvent>(_onUserTextInputEvent);
  }

  Future<void> _onUserTextInputEvent(
    HomeUserTextInputEvent event,
    Emitter<HomeState> emit,
  ) async {}

  void _onSurfaceRemoveEvent(
    HomeSurfaceRemoveEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(
      HomeGenUiUpdated(
        surfaceIdGroup: {...state.surfaceIdGroup, event.surfeceId},
      ),
    );
  }

  void _onSurfaceAddEvent(HomeSurfaceAddEvent event, Emitter<HomeState> emit) {
    emit(
      HomeGenUiUpdated(
        surfaceIdGroup: state.surfaceIdGroup
            .where((e) => e != event.surfeceId)
            .toSet(),
      ),
    );
  }

  void surce(SurfaceAdded add) {}
}
