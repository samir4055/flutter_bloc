import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/blocs/posts/posts_bloc.dart';
import 'package:flutter_bloc_practice/cubits/counter_cubit/counter_cubit.dart';
import 'package:flutter_bloc_practice/repositories/posts_repository.dart';
import 'blocs/counter/counter_bloc.dart';
import 'blocs/switch/switch_example_bloc.dart';
import 'blocs/todos/todos_bloc.dart';

final List<BlocProvider> blocProviders = [
  BlocProvider<CounterBloc>(
    create: (context) => CounterBloc(),
  ),
  BlocProvider<CounterCubit>(
    create: (context) => CounterCubit(),
  ),
  BlocProvider<TodosBloc>(
    create: (context) => TodosBloc(),
  ),
  BlocProvider<PostsBloc>(
    create: (context) => PostsBloc(PostsRepository()),
  ),
  BlocProvider<SwitchExampleBloc>(
    create: (context) => SwitchExampleBloc(),
  ),
];
