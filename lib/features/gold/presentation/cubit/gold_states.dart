import '../../data/models/gold_model.dart';

abstract class GoldState {}

class GoldInitial extends GoldState {}

class GoldLoading extends GoldState {}

class GoldSuccess extends GoldState {
  GoldSuccess(this.model);
  final GoldModel model;
}

class GoldError extends GoldState {
  GoldError(this.message);
  final String message;
}
