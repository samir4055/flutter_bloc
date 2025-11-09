part of 'switch_example_bloc.dart';

class SwitchExampleState extends Equatable {
  bool isSwitch;
  double slider;

  SwitchExampleState({this.isSwitch = false, this.slider = 0.0});

  SwitchExampleState copyWith({bool? isSwitch, double? slider}) {
    return SwitchExampleState(
      isSwitch: isSwitch ?? this.isSwitch,
      slider: slider ?? this.slider,
    );
  }

  @override
  List<Object> get props => [isSwitch, slider];
}

class SwitchExampleInitial extends SwitchExampleState {
  SwitchExampleInitial() : super(slider: 0.2, isSwitch: false);
}
