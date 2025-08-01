import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final PageController pageController = PageController();

  OnboardingCubit() : super(const OnboardingState(currentPage: 0));

  void nextPage(int totalPages) {
    if (state.currentPage < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      emit(state.copyWith(currentPage: state.currentPage + 1));
    }
  }

  void changePage(int index) {
    emit(state.copyWith(currentPage: index));
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
