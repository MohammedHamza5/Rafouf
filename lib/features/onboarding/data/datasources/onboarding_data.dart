import 'package:rafouf/features/onboarding/domain/entities/onboarding_model.dart';
import 'package:rafouf/core/themes/assets_manager.dart';
import 'package:rafouf/core/themes/strings_manager.dart';

class OnboardingData {
  static List<OnboardingModel> getPages() {
    return [
      OnboardingModel(
        image: ImageAssets.onboarding_1,
        title: AppStrings.onboardingTitle1,
        subTitle: AppStrings.onboardingSubTitle1,
      ),
      OnboardingModel(
        image: ImageAssets.onboarding_2,
        title: AppStrings.onboardingTitle2,
        subTitle: AppStrings.onboardingSubTitle2,
      ),
      OnboardingModel(
        image: ImageAssets.onboarding_1,
        title: AppStrings.onboardingTitle3,
        subTitle: AppStrings.onboardingSubTitle3,
      ),
    ];
  }
}
