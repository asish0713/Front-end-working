import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

class PersonaTraitsConstants {
  PersonaTraitsConstants._();

  static List<TraitModel> get defaultTraits => [
    // Reuse existing traits from Mocks but with default 0.5 values
    ...Mocks.traitList.map(
      (trait) => TraitModel(
        left: trait.left,
        keyLeft: trait.keyLeft,
        right: trait.right == 'Past Paced'
            ? 'Fast Paced'
            : trait.right, // Fix typo
        keyRight: trait.keyRight == 'pastPaced'
            ? 'fastPaced'
            : trait.keyRight, // Fix key
        leftDescription: trait.leftDescription,
        rightDescription: trait.rightDescription,
        value: 0.5, // Default value for persona builder
      ),
    ),
    // Add missing Creative - Analytical trait
    TraitModel(
      left: 'Creative',
      keyLeft: 'creative',
      right: 'Analytical',
      keyRight: 'analytical',
      value: 0.5,
      leftDescription:
          'Imaginative and innovative, preferring to think outside the box.',
      rightDescription:
          'Logical and systematic, preferring to analyze and break down problems.',
    ),
  ];

  static List<TraitModel> get allTraits => [
    ...Mocks.defaultTraitList + defaultTraits,
  ];
}
