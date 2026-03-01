abstract class AnimalState {}

class AnimalInitial extends AnimalState {}

class AnimalLoading extends AnimalState {}

class AnimalLoaded extends AnimalState {
  final String result;

  AnimalLoaded(this.result);
}

class AnimalError extends AnimalState {
  final String message;

  AnimalError(this.message);
}