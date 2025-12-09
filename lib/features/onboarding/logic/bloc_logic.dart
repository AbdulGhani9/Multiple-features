import 'package:advanceui/features/onboarding/data/model/onboarding_model.dart';
import 'package:advanceui/features/onboarding/logic/bloc_events.dart';
import 'package:advanceui/features/onboarding/logic/bloc_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnBoardingState> {
  OnboardingBloc()
    : super(OnBoardingState(onboardingModel: OnboardingModel())) {
    on<SetGender>((event, emit) {
      emit(
        state.copyWith(
          data: state.onboardingModel.copyWith(gender: event.gender),
        ),
      );
    });

    on<SetInterests>((event, emit) {
      emit(
        state.copyWith(
          data: state.onboardingModel.copyWith(interests: event.interests),
        ),
      );
    });

    on<SetAge>((event, emit) {
      emit(
        state.copyWith(data: state.onboardingModel.copyWith(age: event.age)),
      );
    });

    on<SubmitOnboardingEvent>((event, emit) {
      if (state.onboardingModel.isComplete) {
        emit(state.copyWith(isComplete: true, errorMessage: null));
      } else {
        emit(
          state.copyWith(
            errorMessage: "Please fill all fields",
            isComplete: false,
          ),
        );
      }
    });
  }
}
