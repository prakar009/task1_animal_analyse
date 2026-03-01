import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task1/bloc/animal_bloc.dart';
import 'package:task1/bloc/animal_event.dart';
import 'package:task1/bloc/animal_state.dart';


class AnimalScreen extends StatelessWidget {
  const AnimalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleJson = {
      "animals": [
        {"animal": "dog, cat,dog,cow, monkey"},
        {"animal": "cow,cat, cat,lion"},
        {"animal": null},
        {"animal": ""}
      ]
    };

    return BlocBuilder<AnimalBloc, AnimalState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text("Animal Counter", style: TextStyle(fontWeight: FontWeight.bold)),
            centerTitle: true,
            leading: (state is AnimalLoaded || state is AnimalError)
                ? IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    onPressed: () => context.read<AnimalBloc>().add(ResetAnimalData()),
                  )
                : null,
          ),
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                const Text("Analyze dataset occurrences", style: TextStyle(color: Colors.grey)),
                Expanded(child: Center(child: _buildContent(state))),
                _buildButton(context, state, sampleJson),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(AnimalState state) {
    if (state is AnimalLoading) return const CircularProgressIndicator(color: Colors.black);
    if (state is AnimalLoaded) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
        child: Text(state.result, textAlign: TextAlign.center, 
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
      );
    }
    return Icon(Icons.pets_outlined, size: 80, color: Colors.grey[200]);
  }

  Widget _buildButton(BuildContext context, AnimalState state, dynamic data) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black, foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: state is AnimalLoading ? null : () => 
            context.read<AnimalBloc>().add(ProcessAnimalData(data)),
        child: Text(state is AnimalLoaded ? "Analyze Again" : "Process Data"),
      ),
    );
  }
}