import 'package:bloc_concurrency/bloc_concurrency.dart' as bloc_concurrency;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_trainer/src/common/bloc/app_bloc_observer.dart';

void $configureBloc() {
  Bloc.observer = AppBlocObserver();
  Bloc.transformer = bloc_concurrency.sequential();
}
