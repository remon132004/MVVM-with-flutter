import 'package:goldy/features/gold/data/model/gold_model.dart';

abstract class GoldState {}

class GoldInitialState extends GoldState {}

class GoldErrorState extends GoldState {
  final String errM;

  GoldErrorState({required this.errM});
}

class GoldLoadingState extends GoldState {}

class GoldSuccessState extends GoldState {
  final Model goldModel;
  GoldSuccessState(this.goldModel);
}
