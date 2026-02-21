import '../../data/models/silver_model.dart';

abstract class SilverState {}

class SilverInitial extends SilverState {}

class SilverLoading extends SilverState {}

class SilverSuccess extends SilverState {
  SilverSuccess(this.model);
  final SilverModel model;
}

class SilverError extends SilverState {
  SilverError(this.message);
  final String message;
}
