import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_bloc.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_event.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_state.dart';
import 'package:sona_mobile/features/persona_builder/presentation/mixins/persona_builder_mixin.dart';
import 'package:sona_mobile/features/persona_builder/presentation/widgets/persona_title_input_widget.dart';
import 'package:sona_mobile/features/profile/presentation/pages/qr_contact_builder_category_page.dart';

/// A page that starts the flow of creating a QR Contact Persona.
/// 
/// - Provides a [PersonaBuilderBloc] to handle persona-building logic.
/// - Displays an input for persona title.
/// - Validates the input and allows navigation to the category selection page.
class QrContactBuilderPage extends BasePage with PersonaBuilderMixin {
  /// Creates a [QrContactBuilderPage].
  const QrContactBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        /// Initialize [PersonaBuilderBloc] and trigger [PersonaBuilderStarted] event.
        final bloc = BaseInjection.get<PersonaBuilderBloc>()
          ..add(const PersonaBuilderStarted());
        return bloc;
      },
      child: BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.white,

            /// Custom persona builder app bar with live persona data.
            appBar: buildPersonaBuilderAppBar(
              title: context.language.qrContact,
              persona: state.persona,
              traits: state.traits,
              draftId: state.draftId,
            ),

            /// The main body of the page.
            body: const _QrContactBuilderBody(),
          );
        },
      ),
    );
  }
}

/// Private body widget for [QrContactBuilderPage].
/// 
/// Handles UI layout for:
/// - Page header
/// - Persona title input
/// - Continue button
class _QrContactBuilderBody extends BasePage {
  const _QrContactBuilderBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(
            PersonaBuilderConstants.horizontalPadding,
          ),
          child: Column(
            children: [
              /// Title & subtitle section
              _buildHeader(context),

              SizedBox(height: Dimens.xxxl.h),

              /// Input field for persona name
              Expanded(child: _buildNameInput(context, state)),

              SizedBox(height: Dimens.lg.h),

              /// Continue button that navigates forward if valid
              _buildContinueButton(context, state),
            ],
          ),
        );
      },
    );
  }

  /// Builds the header section with title and subtitle.
  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        TypographyText(
          context.language.qrContactNamePersonaTitle,
          textAlign: TextAlign.center,
          style: AppTypography.heading2.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: PersonaBuilderConstants.titleSpacing),
        TypographyText.bodyMedium(
          context.language.qrContactNamePersonaSubTitle,
          textAlign: TextAlign.center,
          color: AppColors.greyColor,
        ),
      ],
    );
  }

  /// Builds the persona name input field.
  /// 
  /// - Shows validation errors if the title is invalid.
  /// - Updates bloc state when input changes.
  Widget _buildNameInput(BuildContext context, PersonaBuilderState state) {
    return PersonaTitleInputWidget(
      initialValue: state.persona.title,
      onChanged: (value) {
        context.read<PersonaBuilderBloc>().add(
          PersonaBuilderTitleChanged(value),
        );
      },
      errorText: _getValidationError(context, state.persona.title),
    );
  }

  /// Builds the continue button.
  /// 
  /// - Enabled only if persona title is non-empty.
  /// - Navigates to [QrContactBuilderCategoryPage] on tap.
  Widget _buildContinueButton(BuildContext context, PersonaBuilderState state) {
    final canContinue = state.persona.title?.trim().isNotEmpty ?? false;

    return AppButton(
      title: context.language.continueButton,
      backgroundColor: canContinue
          ? AppColors.textPrimary
          : AppColors.visibleButtonColor,
      textColor: canContinue ? AppColors.textInverse : AppColors.textGreyColor,
      onPressed: canContinue
          ? () async {
              // Navigate to category page while preserving bloc state
              await navigateForResult(
                context,
                BlocProvider.value(
                  value: context.read<PersonaBuilderBloc>(),
                  child: const QrContactBuilderCategoryPage(),
                ),
              );
            }
          : () {}, // Disabled state
    );
  }

  /// Validates the persona title and returns an error message if invalid.
  String? _getValidationError(BuildContext context, String? title) {
    return PersonaBuilderConstants.validateTitle(title, context);
  }
}
