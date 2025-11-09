import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/blocs/switch/switch_example_bloc.dart';

class SwitchExampleScreen extends StatelessWidget {
  const SwitchExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('rebuild whole ui');
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Toggle'),
                BlocBuilder<SwitchExampleBloc, SwitchExampleState>(
                  builder: (context, state) {
                    return Switch.adaptive(
                      value: state.isSwitch,
                      onChanged: (value) {
                        context
                            .read<SwitchExampleBloc>()
                            .add(const EnableNotificationEvent());
                      },
                    );
                  },
                )
              ],
            ),
            BlocBuilder<SwitchExampleBloc, SwitchExampleState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Container(
                      width: double.maxFinite,
                      height: 200,
                      color: Colors.blue.withOpacity(state.slider),
                    ),
                    Slider.adaptive(
                      value: state.slider,
                      min: 0.2,
                      onChanged: (value) {
                        context
                            .read<SwitchExampleBloc>()
                            .add(ChangeSliderEvent(value));
                      },
                    ),
                  ],
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
