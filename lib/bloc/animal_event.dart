abstract class AnimalEvent {}

class ProcessAnimalData extends AnimalEvent {
  final Map<String, dynamic> json;
  ProcessAnimalData(this.json);
}

class ResetAnimalData extends AnimalEvent {}