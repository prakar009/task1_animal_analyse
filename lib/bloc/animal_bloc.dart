import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/animal_model.dart';
import 'animal_event.dart';
import 'animal_state.dart';

class AnimalBloc extends Bloc<AnimalEvent, AnimalState> {
  AnimalBloc() : super(AnimalInitial()) {
    on<ProcessAnimalData>((event, emit) {
      emit(AnimalLoading());
      try {
        List animalsList = event.json["animals"] ?? [];
        Map<String, int> counts = {};

        for (var item in animalsList) {
          final model = AnimalModel.fromJson(item);
          if (model.animal == null || model.animal!.trim().isEmpty) continue;

          List<String> raw = model.animal!.split(",");
          for (var a in raw) {
            String name = a.trim().toLowerCase();
            if (name.isNotEmpty) {
              counts[name] = (counts[name] ?? 0) + 1;
            }
          }
        }

        List<String> output = [];
        counts.forEach((name, count) {
          if (count > 1) {
            output.add("$name($count)"); 
          } else {
            output.add(name); 
          }
        });

        emit(AnimalLoaded(output.join(", ")));
      } catch (e) {
        emit(AnimalError("Kuch galat hua!"));
      }
    });

    on<ResetAnimalData>((event, emit) => emit(AnimalInitial()));
  }
}