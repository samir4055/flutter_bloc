part of 'switch_example_bloc.dart';

sealed class SwitchExampleEvent extends Equatable {
  const SwitchExampleEvent();

  @override
  List<Object> get props => [];
}

class EnableNotificationEvent extends SwitchExampleEvent {
  const EnableNotificationEvent();

  @override
  List<Object> get props => [];
}

class DisableNotificationEvent extends SwitchExampleEvent {
  const DisableNotificationEvent();

  @override
  List<Object> get props => [];
}

class ChangeSliderEvent extends SwitchExampleEvent {
  final double newSliderValue;

  const ChangeSliderEvent(this.newSliderValue);

  @override
  List<Object> get props => [newSliderValue];
}
