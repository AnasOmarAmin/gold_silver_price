import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/silver_repo.dart';
import 'silver_states.dart';

class SilverCubit extends Cubit<SilverState> {
  SilverCubit(this._repo) : super(SilverInitial());

  final SilverRepo _repo;

  void fetchSilverPrice() {
    emit(SilverLoading());
    _repo.fetchSilverPrice().then((result) {
      result.fold(
        
        (error) => emit(SilverError(error)),
        (model) => emit(SilverSuccess(model)),
      );
    });
  }
}
