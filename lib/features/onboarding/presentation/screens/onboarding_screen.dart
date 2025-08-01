import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rafouf/core/routes/navigation_helper.dart';
import 'package:rafouf/core/routes/route_names.dart';
import 'package:rafouf/core/themes/color_manager.dart';
import 'package:rafouf/core/themes/font_manager.dart';
import 'package:rafouf/core/themes/strings_manager.dart';
import 'package:rafouf/core/themes/values_manager.dart';
import 'package:rafouf/features/onboarding/data/datasources/onboarding_data.dart';
import 'package:rafouf/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:rafouf/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:rafouf/shared/elevated_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatelessWidget {
  final pages = OnboardingData.getPages();

  OnboardingScreen({super.key});

  void _navigateToSignUp(BuildContext context) {
    NavigationHelper.navigateAndClearAll(context, RouteNames.signup);
  }

  void _navigateToLogin(BuildContext context) {
    NavigationHelper.navigateAndClearAll(context, RouteNames.login);
  }

  Widget _buildButton(BuildContext context, int currentIndex) {
    if (currentIndex == 0 || currentIndex == 1) {
      return AppButton(
        onPressed: () {
          context.read<OnboardingCubit>().nextPage(pages.length);
        },
        text: currentIndex == 0 ? AppStrings.next : AppStrings.getStarted,
      );
    } else {
      return Column(
        children: [
          AppButton(
            onPressed: () => _navigateToSignUp(context),
            text: AppStrings.signup,
          ),
          const SizedBox(height: AppSize.s15),
          AppButton(
            onPressed: () => _navigateToLogin(context),
            text: AppStrings.login,
            type: ButtonType.secondary,
          ),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final cubit = context.read<OnboardingCubit>();
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppPadding.p8),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: cubit.pageController,
                        onPageChanged: (index) {
                          cubit.changePage(index);
                        },
                        itemCount: pages.length,
                        itemBuilder: (context, index) {
                          final page = pages[index];
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(page.image, height: AppSize.s300),
                              const SizedBox(height: AppSize.s30),
                              Text(
                                page.title,
                                style: TextStyle(
                                  color: ColorManager.white,
                                  fontSize: AppSize.s30,
                                  fontWeight: FontWeightManager.bold,
                                ),
                              ),
                              const SizedBox(height: AppSize.s16),
                              Text(
                                page.subTitle,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeightManager.regular,
                                  fontSize: AppSize.s16,
                                  color: ColorManager.gray,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSize.s16),
                    SmoothPageIndicator(
                      controller: cubit.pageController,
                      count: pages.length,
                      effect: ExpandingDotsEffect(
                        activeDotColor: ColorManager.lightGreen,
                        dotHeight: AppSize.s8,
                        dotWidth: AppSize.s8,
                        spacing: AppSize.s8,
                      ),
                    ),
                    const SizedBox(height: AppSize.s30),
                    Padding(
                      padding: const EdgeInsets.all(AppPadding.p14),
                      child: _buildButton(context, state.currentPage),
                    ),
                    const SizedBox(height: AppSize.s18),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
