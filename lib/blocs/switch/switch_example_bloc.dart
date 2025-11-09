import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'switch_example_event.dart';
part 'switch_example_state.dart';

class SwitchExampleBloc extends Bloc<SwitchExampleEvent, SwitchExampleState> {
  SwitchExampleBloc() : super(SwitchExampleInitial()) {
    on<EnableNotificationEvent>(_enableOrDisableNotification);
    on<ChangeSliderEvent>(_changeSlider);
  }

  void _enableOrDisableNotification(
      EnableNotificationEvent event, Emitter<SwitchExampleState> emit) {
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }

  void _changeSlider(
      ChangeSliderEvent event, Emitter<SwitchExampleState> emit) {
    emit(state.copyWith(slider: event.newSliderValue));
  }
}
