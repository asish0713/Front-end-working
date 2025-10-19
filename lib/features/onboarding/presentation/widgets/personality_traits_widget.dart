import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/utils.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

/// Widget for displaying and editing personality traits.
/// Shows a list of trait sliders, allows editing and deleting traits,
/// and provides buttons to add traits or continue onboarding.
class PersonalityTraitsWidget extends BasePage {
  const PersonalityTraitsWidget({
    required this.isEditTrain,
    required this.traitList,
    required this.onPersonalityTraitsEdit,
    required this.onPersonalityTraits,
    required this.onDeleted,
    this.isLoading = false,
    super.key,
  });

  /// Loading state
  final bool isLoading;

  /// Whether the widget is in edit mode.
  final bool isEditTrain;

  /// List of traits to display.
  final List<TraitModel> traitList;

  /// Callback for editing traits.
  final VoidCallback onPersonalityTraitsEdit;

  /// Callback when traits are updated.
  final ValueChanged<List<TraitModel>> onPersonalityTraits;

  /// Callback when a trait is deleted.
  final ValueChanged<TraitModel> onDeleted;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _PersonalityTraitsWidget(
      isLoading: isLoading,
      isEditTrain: isEditTrain,
      traitList: traitList,
      onPersonalityTraitsEdit: onPersonalityTraitsEdit,
      onPersonalityTraits: onPersonalityTraits,
      onDeleted: onDeleted,
    );
  }
}

/// Internal stateful widget for handling UI and state.
class _PersonalityTraitsWidget extends StatefulWidget {
  const _PersonalityTraitsWidget({
    required this.isLoading,
    required this.isEditTrain,
    required this.traitList,
    required this.onPersonalityTraitsEdit,
    required this.onPersonalityTraits,
    required this.onDeleted,
  });

  final bool isLoading;
  final bool isEditTrain;
  final List<TraitModel> traitList;
  final VoidCallback onPersonalityTraitsEdit;
  final ValueChanged<List<TraitModel>> onPersonalityTraits;
  final ValueChanged<TraitModel> onDeleted;

  @override
  State<_PersonalityTraitsWidget> createState() =>
      _PersonalityTraitsWidgetState();
}

/// State class for [_PersonalityTraitsWidget].
class _PersonalityTraitsWidgetState extends State<_PersonalityTraitsWidget> {
  /// Local copy of traits for editing.
  List<TraitModel> traits = [];

  @override
  void initState() {
    initData();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant _PersonalityTraitsWidget oldWidget) {
    // Update traits if the trait list changes.
    if (oldWidget.traitList != widget.traitList) {
      initData();
    }
    super.didUpdateWidget(oldWidget);
  }

  /// Initializes the local traits list from widget.
  void initData() {
    traits = List<TraitModel>.from(widget.traitList);
  }

  /// Converts slider value to trait value in range -10 to 10.
  int convertTraitValue(double value) =>
      (Utils.roundPositive(value) * 10).toInt();

  /// Handles continue button press.
  /// Maps slider values to left/right trait values and triggers callback.
  void onContinue(BuildContext context) {
    for (final trait in traits) {
      // convert to range -1 .. 1
      final mapped = (trait.value - 0.5) * 2;

      trait
        ..valueLeft = 0
        ..valueRight = 0;

      if (mapped < 0) {
        trait.valueLeft = convertTraitValue(mapped);
      } else if (mapped > 0) {
        trait.valueRight = convertTraitValue(mapped);
      }
    }
    widget.onPersonalityTraits(traits);
  }

  /// Handles slider value change for a trait.
  void onChanged(double newValue, String left) {
    final index = traits.indexWhere((t) => t.left == left);
    if (index > -1) {
      final trait = traits[index];
      setState(() {
        traits[index] = trait.copyWith(value: newValue);
      });
      debugPrint('Traits $left $newValue');
    }
  }

  /// Handles edit traits button press.
  void onPersonalityTraitsEdit(BuildContext context) {
    widget.onPersonalityTraitsEdit();
  }

  /// Handles trait delete action.
  void onDeleted(BuildContext context, TraitModel trait) {
    widget.onDeleted(trait);
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody());
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: EdgeInsets.only(top: Dimens.lineHeight26.h),
          child: _buildContent(context),
        ),
        SizedBox(height: Dimens.lineHeight34.h),

        // Scrollable list of trait sliders.
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: traits
                  .map(
                    (t) => TraitSlider(
                      trait: t,
                      onChanged: (newValue) => onChanged(newValue, t.left),
                      enableSwipeToDelete: traits.length > 1,
                      onDelete: () => onDeleted(context, t),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        _buildButtons(context),
      ],
    );
  }

  /// Builds the title and subtitle content.
  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        TypographyText.heading2(
          L10n.of(context)!.personalityTraitsTitle,
          fontWeight: FontWeight.w400,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.xxss.h),
        TypographyText.bodySmall(
          L10n.of(context)!.personalityTraitsSubtitle,
          textAlign: TextAlign.center,
          color: AppColors.greyColor,
        ),
      ],
    );
  }

  /// Builds the add trait and continue buttons.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        if (widget.isEditTrain) ...[
          SizedBox(height: Dimens.lineHeight9.h),
          AppButton(
            title: L10n.of(context)!.personalityTraitsAdd,
            onPressed: () => onPersonalityTraitsEdit(context),
            backgroundColor: AppColors.textInverse,
            textColor: AppColors.textPrimary,
            borderColor: AppColors.borderColor,
          ),
        ],
        SizedBox(height: Dimens.lineHeight9.h),
        AppButton(
          title: L10n.of(context)!.onboardingContinue,
          onPressed: () => onContinue(context),
          isLoading: widget.isLoading,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
