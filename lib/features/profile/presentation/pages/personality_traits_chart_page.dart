import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/api_keys.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/personality_traits_edit_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/personality_traits_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

/// Entry page that displays and manages the **Personality Traits Chart**.
///
/// This page handles both:
/// - Displaying a generated traits chart (if analysis exists)
/// - Allowing the user to edit or add traits to personalize results.
class PersonalityTraitsChartPage extends BasePage {
  const PersonalityTraitsChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PersonalityTraitsChartPage();
  }
}

/// Private stateful widget wrapper for [PersonalityTraitsChartPage].
class _PersonalityTraitsChartPage extends StatefulWidget {
  const _PersonalityTraitsChartPage();

  @override
  State<StatefulWidget> createState() {
    return _PersonalityTraitsChartPageState();
  }
}

/// Manages state for [PersonalityTraitsChartPage].
///
/// Handles:
/// - Initializing trait list from mock data or API response
/// - Switching between chart, setting, and edit steps
/// - Saving traits updates to [AuthBloc].
class _PersonalityTraitsChartPageState
    extends State<_PersonalityTraitsChartPage> {
  /// Current onboarding step type (chart, setting, or edit).
  OnboardingStepType type = OnboardingStepType.personalityTraitsChart;

  /// Current list of active traits chosen by the user.
  List<TraitModel> personalityTraitsSetting = [];

  /// Temporary list of traits available for selection.
  List<TraitModel> traitList = [];

  /// Tracks deleted traits so they can be re-added later.
  List<TraitModel> deletedList = [];

  // The traits list not in personalityFactors
  List<TraitModel> updatedList = [];

  /// Bloc reference to manage authentication and personality state.
  late final AuthBloc authBloc;

  // Loading state
  bool isLoading = false;

  /// Whether the user already has a personality analysis result.
  bool get isHasPersonalityAnalysis =>
      authBloc.state.personalityAnalysis != null;

  @override
  void initState() {
    super.initState();
    authBloc = context.read<AuthBloc>();
    initTraitList();
  }

  /// Initializes the trait list from mock data and existing personality factors.
  ///
  /// - If [AuthBloc.state.personalityFactors] exists, syncs values with traits.
  /// - Otherwise, defaults to mock trait data.
  void initTraitList() {
    var filteredList = List<TraitModel>.from(Mocks.traitList);

    if (authBloc.state.personalityFactors != null) {
      filteredList = [...filteredList, ...Mocks.defaultTraitList];

      final objects = authBloc.state.personalityFactors!;

      // Keep only traits that do NOT exist in personality factors
      final notInObjects = filteredList.where((trait) {
        return !objects.containsKey(trait.keyRight);
      }).toList();

      final updatedList = notInObjects
          .map((trait) => trait.copyWith(value: 0.5))
          .toList();

      setState(() {
        this.updatedList = updatedList;
      });

      // Keep only traits that exist in personality factors
      filteredList = filteredList.where((trait) {
        return objects.containsKey(trait.keyRight);
      }).toList();

      // Update trait values
      for (var i = 0; i < filteredList.length; i++) {
        final trait = filteredList[i];
        final value = (objects[trait.keyRight] as int) / 100;
        filteredList[i] = trait.copyWith(value: value);
      }

      // Sort filteredList according to the order of keys in objects
      final keysOrder = objects.keys.toList();
      filteredList.sort((a, b) {
        final indexA = keysOrder.indexOf(a.keyRight);
        final indexB = keysOrder.indexOf(b.keyRight);
        return indexA.compareTo(indexB);
      });

      // Remove duplicates by keyRight
      filteredList = {
        for (final trait in filteredList) trait.keyRight: trait,
      }.values.toList();
    }

    setState(() {
      personalityTraitsSetting = [...filteredList];
    });

    // Switch to setting mode if no analysis
    if (!isHasPersonalityAnalysis) {
      setState(() {
        type = OnboardingStepType.personalityTraitsSetting;
      });
    }
  }

  /// Handles when traits are updated and saved from [PersonalityTraitsWidget].
  void onPersonalityTraits(List<TraitModel> traitsSetting) {
    setState(() {
      personalityTraitsSetting = traitsSetting;
    });

    handleSaveFactors();
  }

  /// Handles deleting a trait and moving it to [deletedList].
  void onDeletedTrait(List<TraitModel> traitsSetting, TraitModel trait) {
    setState(() {
      deletedList.addAll([
        trait.copyWith(value: 0.5),
        TraitModel(
          keyLeft: trait.keyLeft,
          keyRight: trait.keyRight,
          left: trait.right,
          right: trait.left,
          value: 0.5,
          leftDescription: trait.rightDescription,
          rightDescription: trait.leftDescription,
        ),
      ]);
    });

    final list = traitsSetting
        .where((t) => t.keyLeft != trait.keyLeft)
        .toList();

    setState(() {
      personalityTraitsSetting = list;
    });
  }

  /// Adds a deleted trait back into the current [personalityTraitsSetting].
  void onPersonalityTraitsAdd(
    List<TraitModel> traitsSetting,
    TraitModel trait,
  ) {
    traitList.add(trait);

    final list = [...traitsSetting, trait];

    setState(() {
      final traitIds = list.map((e) => e.keyLeft).toSet();
      deletedList.removeWhere((item) => traitIds.contains(item.keyLeft));
      personalityTraitsSetting = list;
      type = OnboardingStepType.personalityTraitsSetting;
    });
  }

  /// Saves current traits as behavioral factors into [AuthBloc].
  void handleSaveFactors() {
    final behavioralFactors = <String, dynamic>{};

    for (final trait in personalityTraitsSetting) {
      final value = (trait.value * 100).toInt();
      behavioralFactors.addAll({trait.keyRight: value});
    }

    context.read<AuthBloc>().add(
      AuthPersonalityUpdateFactorsRequested(
        behavioralFactors: behavioralFactors,
      ),
    );

    setState(() {
      isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 2000), () {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        context.pop();
      }
    });
  }

  /// Saves and exits.
  void onSave() {
    handleSaveFactors();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: buildBackButton(context),
        title: TypographyText.header(
          context.language.personalityTraits,
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }

  /// Builds the back button logic depending on current [OnboardingStepType].
  IconButton buildBackButton(BuildContext context) {
    return IconButton(
      icon: const Icon(
        Icons.arrow_back_ios,
        color: AppColors.textPrimary,
      ),
      onPressed: () {
        if (type == OnboardingStepType.personalityTraitsEdit) {
          setState(() {
            type = OnboardingStepType.personalityTraitsSetting;
          });
        } else if (type == OnboardingStepType.personalityTraitsSetting &&
            isHasPersonalityAnalysis) {
          setState(() {
            type = OnboardingStepType.personalityTraitsChart;
          });
        } else {
          context.pop();
        }
      },
    );
  }

  /// Builds the body based on [OnboardingStepType].
  Widget _buildBody() {
    if (type == OnboardingStepType.personalityTraitsChart) {
      return _PersonalityTraitsChartWidget(
        isLoading: isLoading,
        onPersonalityTraits: () {
          setState(() {
            type = OnboardingStepType.personalityTraitsSetting;
          });
        },
        onSave: onSave,
      );
    } else if (type == OnboardingStepType.personalityTraitsSetting) {
      return PersonalityTraitsWidget(
        isLoading: isLoading,
        isEditTrain: personalityTraitsSetting.length < 10,
        traitList: personalityTraitsSetting,
        onPersonalityTraits: onPersonalityTraits,
        onPersonalityTraitsEdit: () {
          setState(() {
            type = OnboardingStepType.personalityTraitsEdit;
          });
        },
        onDeleted: (trait) => onDeletedTrait(personalityTraitsSetting, trait),
      );
    }

    return PersonalityTraitsEditWidget(
      key: const ValueKey(ApiKeys.personalityTraitsEdit),
      mockList: [...deletedList, ...updatedList],
      traitList: traitList,
      onPersonalityTraits: (trait) =>
          onPersonalityTraitsAdd(personalityTraitsSetting, trait),
    );
  }
}

/// Widget that displays the **chart view** for personality traits.
class _PersonalityTraitsChartWidget extends StatefulWidget {
  const _PersonalityTraitsChartWidget({
    required this.isLoading,
    required this.onPersonalityTraits,
    required this.onSave,
  });

  /// Loading state
  final bool isLoading;

  /// Callback triggered when user chooses to edit traits.
  final VoidCallback onPersonalityTraits;

  /// Callback triggered when user chooses to save.
  final VoidCallback onSave;

  @override
  State<_PersonalityTraitsChartWidget> createState() =>
      _PersonalityTraitsChartWidgetState();
}

/// State for [_PersonalityTraitsChartWidget].
///
/// Manages chart display, edit button, and save action.
class _PersonalityTraitsChartWidgetState
    extends State<_PersonalityTraitsChartWidget> {
  OnboardingStepType type = OnboardingStepType.personalityTraitsChart;

  /// Handles continue/save button.
  void onContinue(BuildContext context) {
    widget.onSave();
  }

  /// Switches to personality traits editing.
  void onPersonalityTraitsEdit(BuildContext context) {
    widget.onPersonalityTraits();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: _buildBody());
  }

  /// Builds main chart UI with loading state.
  Widget _buildBody() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.isProfileLoading) {
          return const Stack(
            children: [
              Positioned.fill(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoadingDots(
                        color: AppColors.greenColor,
                        size: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: EdgeInsets.only(
                top: Dimens.lineHeight42.h,
                left: Dimens.xxl.w,
                right: Dimens.xxl.w,
              ),
              child: _buildContent(context),
            ),

            // Display personality chart or placeholder
            BlocBuilder<AuthBloc, AuthState>(
              builder: (BuildContext context, state) {
                return state.personalityImage != null
                    ? Image.network(
                        state.personalityImage!,
                        width: Dimens.chartWidth.h,
                        height: Dimens.chartHeight.h,
                      )
                    : const SvgImageWidget(assetName: Assets.chart);
              },
            ),

            _buildButtons(context),
          ],
        );
      },
    );
  }

  /// Builds content text for the chart page (username + description).
  Widget _buildContent(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text: '${state.personalityUserName ?? state.userName} ',
            style: AppTypography.traitTitle,
            children: [
              TextSpan(
                text:
                    state.personalityContent ??
                    context.language.personalityTraitsChartContent,
                style: AppTypography.traitHeading,
              ),
            ],
          ),
        );
      },
    );
  }

  /// Builds action buttons (Edit & Save).
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: Dimens.xs.h),
        AppButton(
          title: L10n.of(context)!.personalityTraitsEdit,
          onPressed: () => onPersonalityTraitsEdit(context),
        ),
        SizedBox(height: Dimens.xs.h),
        AppButton(
          title: L10n.of(context)!.save,
          onPressed: () => onContinue(context),
          isLoading: widget.isLoading,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
