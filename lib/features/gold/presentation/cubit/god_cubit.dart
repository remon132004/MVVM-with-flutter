import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:goldy/features/gold/data/repo/repo.dart';
import 'package:goldy/features/gold/presentation/cubit/gold_states.dart';

class GoldCubit extends Cubit<GoldState> {
  final Repo goldRepo;

  GoldCubit(this.goldRepo) :super(GoldInitialState());

  Future<void> getGold() async {
    emit(GoldLoadingState());
    final res = await goldRepo.getGold();
    res.fold((error) {
      emit(GoldErrorState(errM: error));
    }, (goldModel) {
      emit(GoldSuccessState(goldModel));
    });
  }
}