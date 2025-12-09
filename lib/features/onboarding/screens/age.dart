import 'package:advanceui/features/home/screens/homepage.dart';
import 'package:advanceui/features/onboarding/logic/bloc_events.dart';
import 'package:advanceui/features/onboarding/logic/bloc_logic.dart';
import 'package:advanceui/features/onboarding/logic/bloc_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AgePage extends StatefulWidget {

  const AgePage({super.key});

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {


  final ageController = TextEditingController();

  @override
  void dispose() {
   
    super.dispose();
    ageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Enter Age")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(label: Text("Age")),
            ),
            BlocConsumer<OnboardingBloc, OnBoardingState>(
              listener: (context, state) {
                if (state.isComplete) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => HomeScreenPage()),
                  );
                } else if (state.errorMessage != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
                }
              },
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () {
                    if (ageController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Age is required")),
                      );
                      return;
                    }
                    final age = int.tryParse(ageController.text);
                    if (age == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Enter valid age")),
                      );
                      return;
                    }

                    context.read<OnboardingBloc>().add(SetAge(age: age));
                    Duration(milliseconds: 5000);
                    context.read<OnboardingBloc>().add(SubmitOnboardingEvent());
                  },
                  child: Text("Finish"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
