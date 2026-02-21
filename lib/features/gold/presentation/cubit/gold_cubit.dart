import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/gold_repo.dart';
import 'gold_states.dart';

class GoldCubit extends Cubit<GoldState> {
  GoldCubit(this._repo) : super(GoldInitial());

  final GoldRepo _repo;

  void fetchGoldPrice() {
    emit(GoldLoading());
    _repo.fetchGoldPrice().then((result) {
      result.fold(
        (error) => emit(GoldError(error)),
        (model) => emit(GoldSuccess(model)),
      );
    });
  }
}
