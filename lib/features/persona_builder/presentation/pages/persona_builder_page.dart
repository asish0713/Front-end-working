import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_bloc.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_event.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_state.dart';
import 'package:sona_mobile/features/persona_builder/presentation/mixins/persona_builder_mixin.dart';
import 'package:sona_mobile/features/persona_builder/presentation/pages/persona_builder_category_page.dart';
import 'package:sona_mobile/features/persona_builder/presentation/widgets/persona_title_input_widget.dart';

class PersonaBuilderPage extends BasePage with PersonaBuilderMixin {
  final String? draftId;

  const PersonaBuilderPage({
    super.key,
    this.draftId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = BaseInjection.get<PersonaBuilderBloc>();
        if (draftId != null) {
          bloc.add(PersonaBuilderStartedWithDraft(draftId!));
        } else {
          bloc.add(const PersonaBuilderStarted());
        }
        return bloc;
      },
      child: BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.white,
            appBar: buildPersonaBuilderAppBar(
              title: L10n.of(context)!.customPersonal,
              persona: state.persona,
              traits: state.traits,
              draftId: state.draftId,
            ),
            body: const _PersonaBuilderBody(),
          );
        },
      ),
    );
  }
}

class _PersonaBuilderBody extends BasePage {
  const _PersonaBuilderBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.only(
            left: PersonaBuilderConstants.horizontalPadding,
            right: PersonaBuilderConstants.horizontalPadding,
            top: PersonaBuilderConstants.horizontalPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title and subtitle
              _buildHeader(context),

              const SizedBox(height: 40),

              // Name input
              Expanded(child: _buildNameInput(context, state)),

              const SizedBox(height: 20),

              // Continue button
              SafeArea(
                minimum: const EdgeInsets.only(bottom: 20),
                child: _buildContinueButton(context, state),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = L10n.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TypographyText(
          l10n.namePersonaTitle,
          textAlign: TextAlign.center,
          style: AppTypography.heading2.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: PersonaBuilderConstants.titleSpacing),
        TypographyText.bodyMedium(
          l10n.namePersonaSubtitle,
          textAlign: TextAlign.center,
          color: AppColors.greyColor,
        ),
      ],
    );
  }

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

  Widget _buildContinueButton(BuildContext context, PersonaBuilderState state) {
    final l10n = L10n.of(context)!;
    final canContinue = state.persona.title?.trim().isNotEmpty ?? false;

    return AppButton(
      title: l10n.continueButton,
      backgroundColor: canContinue
          ? AppColors.textPrimary
          : AppColors.visibleButtonColor,
      textColor: canContinue ? AppColors.textInverse : AppColors.textGreyColor,
      onPressed: canContinue
          ? () async {
              // Navigate to category page
              final result = await navigateForResult(
                context,
                BlocProvider.value(
                  value: context.read<PersonaBuilderBloc>(),
                  child: const PersonaBuilderCategoryPage(),
                ),
              );

              if (result is bool && result) {
                context.pop(result);
              }
            }
          : () {},
      isLoading: false,
    );
  }

  String? _getValidationError(BuildContext context, String? title) {
    return PersonaBuilderConstants.validateTitle(title, context);
  }
}
