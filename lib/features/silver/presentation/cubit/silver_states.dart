import 'package:goldy/features/gold/data/model/gold_model.dart';

abstract class SilverState {}

class SilverInitialState extends SilverState {}

class SilverErrorState extends SilverState {
  final String errM;

  SilverErrorState({required this.errM});
}

class SilverLoadingState extends SilverState {}

class SilverSuccessState extends SilverState {
  final Model silverModel;
  SilverSuccessState(this.silverModel);
}
