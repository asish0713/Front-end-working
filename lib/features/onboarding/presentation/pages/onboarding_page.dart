import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/api_keys.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/playground_page.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/core/utils/navigation_color_helper.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/chip_entity.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/communication_app.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:sona_mobile/features/onboarding/presentation/bloc/onboarding_bloc.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/communicate_platforms_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/personality_traits_chart_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/personality_traits_edit_widget.dart';
// import 'package:sona_mobile/features/onboarding/presentation/widgets/personality_traits_widget.dart'; // Commented out - not using PersonalityTraitsWidget
import 'package:sona_mobile/features/onboarding/presentation/widgets/question_list_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/role_list_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/sona_completed_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/sona_ready_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/traits_list_widget.dart';

/// Main onboarding page widget.
/// Handles onboarding flow, navigation, and UI rendering for each onboarding step.
class OnboardingPage extends BasePage {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _OnboardingPage();
  }
}

/// Stateful widget for onboarding page.
/// Manages onboarding state, trait lists, and event callbacks.
class _OnboardingPage extends StatefulWidget {
  const _OnboardingPage();

  @override
  State<_OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<_OnboardingPage> {
  // Bloc instances for onboarding and authentication.
  late final OnboardingBloc onboardingBloc;
  late final AuthBloc authBloc;

  // Lists for trait models and deleted traits.
  final List<TraitModel> traitList = [];
  final List<TraitModel> deletedList = [];

  @override
  void initState() {
    // Initialize authentication bloc.
    authBloc = context.read<AuthBloc>();
    // Initialize onboarding bloc with dependencies.
    onboardingBloc = OnboardingBloc(
      authBloc: authBloc,
      sharedPreferencesHelper: BaseInjection.get<SharedPreferencesHelper>(),
    );

    // Set initial navigation bar color based on onboarding step.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final step = Mocks.onboardingSteps[onboardingBloc.state.currentStep];
      final backgroundColor = step.isTrain
          ? AppColors.textPrimary
          : AppColors.textInverse;
      _updateNavigationBarColor(backgroundColor);
    });

    // Initialize toast utility and trait list.
    ToastUtils.init(context);
    initTraitList();
    super.initState();
  }

  /// Initializes the trait list from authentication state.
  void initTraitList() {
    final behavioralFactors =
        context
            .read<AuthBloc>()
            .state
            .personalityAnalysis
            ?.behavioralFactors
            .toList() ??
        [];

    final traits = behavioralFactors
        .map((v) => v / 100)
        .toList()
        .cast<double>();

    final traitList = List<TraitModel>.from(Mocks.traitList);

    for (var i = 0; i < traits.length; i++) {
      final trait = traitList[i];
      traitList[i] = trait.copyWith(value: traits[i]);
    }

    addData({ApiKeys.personalityTraitsSetting: traitList});
  }

  /// Moves to the next onboarding step.
  void nextStep({int step = 1}) {
    onboardingBloc.add(OnboardingNextStep(step: step));
  }

  /// Moves to the previous onboarding step.
  void prevStep() {
    onboardingBloc.add(const OnboardingPreviousStep());
  }

  /// Adds new data to onboarding state.
  void addData(Map<String, dynamic> newData) {
    onboardingBloc.add(OnboardingLoad(answers: newData));
  }

  /// Handles pop navigation with result.
  void onPopInvokedWithResult(bool didPop) {
    if (!didPop) {
      prevStep();
    }
  }

  /// Handles personality traits edit event.
  void onPersonalityTraitsEdit() {
    // Skip the intermediate traits setting step and jump straight to the
    // editor. This ensures the history step is 2 so closing the editor
    // returns to the chart instead of re-entering the edit loop.
    nextStep(step: 2);
  }

  /// Handles adding a new personality trait.
  void onPersonalityTraitsAdd(
    List<TraitModel> traitsSetting,
    TraitModel trait,
  ) {
    debugPrint('Add trait: $trait');
    traitList.add(trait);

    final list = [
      ...traitsSetting,
      trait,
    ];

    setState(() {
      final traitIds = list.map((e) => e.keyLeft).toSet();
      deletedList.removeWhere((item) => traitIds.contains(item.keyLeft));
    });

    addData({ApiKeys.personalityTraitsSetting: List<TraitModel>.from(list)});
    prevStep();
  }

  /// Handles updating personality traits.
  void onPersonalityTraits(List<TraitModel> traitsSetting) {
    debugPrint('traitsSetting: $traitsSetting');

    addData({ApiKeys.personalityTraitsSetting: traitsSetting});
    nextStep(step: 2);
  }

  /// Handles deleting a trait from the trait list.
  void onDeletedTrait(List<TraitModel> traitsSetting, TraitModel trait) {
    debugPrint('Delete trait: $trait');

    // Add the deleted trait and its opposite to the deleted list
    setState(() {
      deletedList.addAll([
        trait.copyWith(
          value: 0.5,
        ),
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

    // Remove the trait from the current setting list
    final list = traitsSetting
        .where((t) => t.keyLeft != trait.keyLeft)
        .toList();
    // Update the state with the new list
    addData({ApiKeys.personalityTraitsSetting: List<TraitModel>.from(list)});

    debugPrint('Delete traits list: $deletedList');
  }

  /// Handles adding roles to onboarding state.
  void onRolesAdd(List<ChipEntity> roles) {
    debugPrint('roles: $roles');

    addData({ApiKeys.roles: roles});
    nextStep();
  }

  /// Handles adding traits to onboarding state.
  void onTraitsAdd(List<ChipEntity> traits) {
    debugPrint('traits: $traits');

    addData({ApiKeys.traits: traits});
    nextStep();
  }

  /// Handles adding answers to questions in onboarding state.
  void onQuestionsAdd(List<bool> questions, String key) {
    debugPrint('questions $key: $questions');

    addData({key: questions});
    nextStep();
  }

  /// Handles adding communication apps to onboarding state.
  void onAppsAdd(List<CommunicationApp> apps) {
    debugPrint('communicatePlatforms: $apps');

    addData({ApiKeys.communicatePlatforms: apps});
    nextStep();
  }

  /// Handles voice wakeup step.
  void onVoiceWakeupAdd() {
    addData({ApiKeys.customCall: null});
    nextStep(step: 2);
  }

  /// Handles custom voice wakeup step.
  void onVoiceCustomWakeupAdd(String? text) {
    debugPrint('Custom call: $text');

    addData({ApiKeys.customCall: text});
    nextStep();
  }

  /// Handles voice avatar step.
  void onVoiceAvatarAdd() {
    nextStep();
  }

  /// Handles voice avatar list step.
  void onVoiceAvatarList(String text) {
    debugPrint('Avatar name: $text');

    addData({ApiKeys.avatarName: text});
    nextStep();
  }

  /// Handles Sona ready step and advances the flow.
  void onSonaReadyAdd() {
    nextStep();
  }

  /// Handles completion of onboarding flow.
  void onCompleted() {
    // Navigate to the main dashboard instead of going to next step
    context.go(AppRoutes.dashboard);
  }

  /// Updates navigation bar color based on the current step's background.
  void _updateNavigationBarColor(Color backgroundColor) {
    NavigationColorHelper.setNavigationBarForBackground(backgroundColor);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.isOnboarding) {
          onboardingBloc.add(const OnboardingCompleted());
        } else if (state.hasProfileError) {
          onboardingBloc.add(OnboardingError(state.profileError!));
          ToastUtils.showToast(message: state.profileError!);
        } else if (state.personalityAnalysis != null) {
          initTraitList();
        }
      },
      child: BlocListener<OnboardingBloc, OnboardingState>(
        bloc: onboardingBloc,
        listener: (context, state) {
          // Update navigation bar color immediately when step changes
          final step = Mocks.onboardingSteps[state.currentStep];
          final backgroundColor = step.isTrain
              ? AppColors.textPrimary
              : AppColors.textInverse;
          _updateNavigationBarColor(backgroundColor);
        },
        child: BlocBuilder<OnboardingBloc, OnboardingState>(
          bloc: onboardingBloc,
          builder: (context, state) {
            final step = Mocks.onboardingSteps[state.currentStep];
            final backgroundColor = step.isTrain
                ? AppColors.textPrimary
                : AppColors.textInverse;
            final textColor = step.isTrain
                ? AppColors.textInverse
                : AppColors.textPrimary;

            return PopScope(
              onPopInvokedWithResult: (didPop, result) =>
                  onPopInvokedWithResult(didPop),
              child: PlaygroundPage(
                appBar: _appBar(
                  step,
                  backgroundColor,
                  textColor,
                  state.currentStep,
                ),
                backgroundColor: backgroundColor,
                body: _buildBody(
                  step,
                  state.answers,
                  state.isLoading,
                  state.currentStep,
                ),
                extendBodyBehindAppBar: false,
              ),
            );
          },
        ),
      ),
    );
  }

  /// Builds the app bar for the onboarding page.
  PreferredSizeWidget _appBar(
    OnboardingStep step,
    Color backgroundColor,
    Color textColor,
    int currentStep,
  ) {
    return AppBar(
      title: step.isShowTitle
          ? TypographyText(
              step.isEditTrain
                  ? context.language.personalityTraitAdd
                  : Strings.appName,
              style: step.isEditTrain
                  ? AppTypography.header
                  : AppTypography.heading2Inverse.copyWith(color: textColor),
            )
          : null,
      centerTitle: true,
      backgroundColor: backgroundColor,
      toolbarHeight: Dimens.toolbarHeight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leading: currentStep > 0 && step.isPrevStep
          ? IconButton(
              icon: Icon(Icons.arrow_back_ios, color: textColor),
              onPressed: prevStep,
            )
          : null,
      actions: [
        Row(
          children: [
            if (step.isEditTrain)
              IconButton(
                icon: Icon(Icons.close, color: textColor),
                onPressed: nextStep,
              )
            else
              SvgImageWidget(assetName: step.image),
            SizedBox(width: step.isEditTrain ? Dimens.xxs.w : Dimens.padding.w),
          ],
        ),
      ],
    );
  }

  /// Builds the body for the onboarding page based on the current step.
  Widget _buildBody(
    OnboardingStep step,
    Map<String, dynamic> answers,
    bool isLoading,
    int currentStep,
  ) {
    switch (step.type) {
      case OnboardingStepType.personalityTraitsChart:
        return PersonalityTraitsChartWidget(
          key: const ValueKey(ApiKeys.personalityTraitsChart),
          onPersonalityTraits: onPersonalityTraitsEdit,
          onContinue: () => context.go(AppRoutes.personaDetailsPath(PersonaType.work)),
        );
      case OnboardingStepType.personalityTraitsSetting:
        // PersonalityTraitsWidget commented out - skipping this step
        // Automatically proceed to next step
        WidgetsBinding.instance.addPostFrameCallback((_) {
          nextStep();
        });
        return Container(
          key: const ValueKey('personality_traits_setting_placeholder'),
          child: const Center(
            child: CircularProgressIndicator(),
          ),
        );
      // Original PersonalityTraitsWidget code commented out:
      // final personalityTraitsSetting =
      //     ((answers[ApiKeys.personalityTraitsSetting] ?? []) as List<dynamic>)
      //         .cast<TraitModel>();
      // return PersonalityTraitsWidget(
      //   key: const ValueKey(ApiKeys.personalityTraitsSetting),
      //   isEditTrain: personalityTraitsSetting.length < 10,
      //   traitList: personalityTraitsSetting,
      //   onPersonalityTraits: onPersonalityTraits,
      //   onPersonalityTraitsEdit: nextStep,
      //   onDeleted: (trait) => onDeletedTrait(
      //     personalityTraitsSetting,
      //     trait,
      //   ),
      // );
      case OnboardingStepType.personalityTraitsEdit:
        return PersonalityTraitsEditWidget(
          key: const ValueKey(ApiKeys.personalityTraitsEdit),
          mockList: [...deletedList, ...Mocks.defaultTraitList],
          traitList: traitList,
          onPersonalityTraits: (trait) => onPersonalityTraitsAdd(
            ((answers[ApiKeys.personalityTraitsSetting] ?? []) as List<dynamic>)
                .cast<TraitModel>(),
            trait,
          ),
        );
      case OnboardingStepType.roles:
        return RoleListWidget(
          onContinue: onRolesAdd,
          onChanged: (roles) => addData({ApiKeys.roles: roles}),
          chips: ((answers[ApiKeys.roles] ?? []) as List<dynamic>)
              .cast<ChipEntity>(),
        );
      case OnboardingStepType.traits:
        return TraitsListWidget(
          onContinue: onTraitsAdd,
          onChanged: (traits) => addData({ApiKeys.traits: traits}),
          chips: ((answers[ApiKeys.traits] ?? []) as List<dynamic>)
              .cast<ChipEntity>(),
        );
      case OnboardingStepType.confident:
        return QuestionListWidget(
          key: const ValueKey(ApiKeys.confident),
          textLink: step.title!,
          onContinue: (questions) =>
              onQuestionsAdd(questions, ApiKeys.confident),
          questionList: Mocks.confidentQuestions,
        );
      case OnboardingStepType.clear:
        return QuestionListWidget(
          key: const ValueKey(ApiKeys.clear),
          textLink: step.title!,
          onContinue: (questions) => onQuestionsAdd(questions, ApiKeys.clear),
          questionList: Mocks.clearQuestions,
        );
      case OnboardingStepType.grounded:
        return QuestionListWidget(
          key: const ValueKey(ApiKeys.grounded),
          textLink: step.title!,
          onContinue: (questions) =>
              onQuestionsAdd(questions, ApiKeys.grounded),
          questionList: Mocks.groundedQuestions,
          flex: 3,
        );
      case OnboardingStepType.empathetic:
        return QuestionListWidget(
          key: const ValueKey(ApiKeys.empathetic),
          textLink: step.title!,
          onContinue: (questions) =>
              onQuestionsAdd(questions, ApiKeys.empathetic),
          questionList: Mocks.empatheticQuestions,
          flex: 3,
        );
      case OnboardingStepType.warm:
        return QuestionListWidget(
          key: const ValueKey(ApiKeys.warm),
          textLink: step.title!,
          onContinue: (questions) => onQuestionsAdd(questions, ApiKeys.warm),
          questionList: Mocks.warmQuestions,
        );
      case OnboardingStepType.communicatePlatforms:
        return CommunicatePlatformsWidget(
          key: const ValueKey(ApiKeys.communicatePlatforms),
          onContinue: onAppsAdd,
          list: ((answers[ApiKeys.communicatePlatforms] ?? []) as List<dynamic>)
              .cast<CommunicationApp>(),
        );
      // case OnboardingStepType.voiceWakeup:
      //   return VoiceWakeupWidget(
      //     onContinue: onVoiceWakeupAdd,
      //     onCustomWakeup: nextStep,
      //   );
      // case OnboardingStepType.voiceCustomWakeup:
      //   return VoiceCustomWakeupWidget(
      //     text: (answers[ApiKeys.customCall]) as String?,
      //     onContinue: onVoiceCustomWakeupAdd,
      //   );
      // case OnboardingStepType.voiceTrainSona:
      //   return VoiceTrainSonaWidget(
      //     name: (answers[ApiKeys.customCall] ?? Strings.appName) as String,
      //     onContinue: nextStep,
      //   );
      // case OnboardingStepType.voiceAvatar:
      //   return VoiceAvatarWidget(onContinue: onVoiceAvatarAdd);
      // case OnboardingStepType.voiceAvatarList:
      //   return VoiceAvatarListWidget(
      //     onContinue: onVoiceAvatarList,
      //     onSkip: () => nextStep(step: 3),
      //   );
      // case OnboardingStepType.voiceAvatarReview:
      //   return VoiceAvatarReviewWidget(
      //     name: answers[ApiKeys.avatarName] as String,
      //     onContinue: nextStep,
      //     onSkip: () => nextStep(step: 2),
      //   );
      // case OnboardingStepType.voiceAvatarChoose:
      //   return VoiceAvatarChooseWidget(
      //     voiceList: Mocks.voiceList,
      //     onContinue: nextStep,
      //     onSkip: nextStep,
      //   );
      case OnboardingStepType.sonaReady:
        return SonaReadyWidget(onContinue: onSonaReadyAdd);
      case OnboardingStepType.sonaCompleted:
        return SonaCompletedWidget(
          onContinue: onCompleted,
          isLoading: isLoading,
        );
    }
  }
}