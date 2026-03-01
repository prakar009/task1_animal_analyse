class AnimalModel {
  final String? animal;

  AnimalModel({this.animal});

  factory AnimalModel.fromJson(Map<String, dynamic> json) {
    return AnimalModel(
      animal: json["animal"],
    );
  }
}