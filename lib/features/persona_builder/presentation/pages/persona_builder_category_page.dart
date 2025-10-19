import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_bloc.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_event.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_state.dart';
import 'package:sona_mobile/features/persona_builder/presentation/mixins/persona_builder_mixin.dart';
import 'package:sona_mobile/features/persona_builder/presentation/pages/persona_builder_traits_page.dart';
import 'package:sona_mobile/features/persona_builder/presentation/widgets/category_selection_widget.dart';

class PersonaBuilderCategoryPage extends BasePage with PersonaBuilderMixin {
  const PersonaBuilderCategoryPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
      bloc: context.read<PersonaBuilderBloc>()
        ..add(const PersonaBuilderLoadCategories()),
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: buildPersonaBuilderAppBar(
            title: L10n.of(context)!.customPersonal,
            persona: state.persona,
            traits: state.traits,
            draftId: state.draftId,
          ),
          body: const _PersonaBuilderCategoryBody(),
        );
      },
    );
  }
}

class _PersonaBuilderCategoryBody extends BasePage {
  const _PersonaBuilderCategoryBody();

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
            children: [
              // Title and subtitle
              Expanded(
                child: Column(
                  children: [
                    _buildHeader(context),

                    const SizedBox(height: 40),

                    // Category selection
                    Expanded(child: _buildCategorySelection(context, state)),

                    const SizedBox(height: 20),
                  ],
                ),
              ),

              // Create button
              SafeArea(
                minimum: const EdgeInsets.only(bottom: 20),
                child: _buildCreateButton(context, state),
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
      children: [
        TypographyText(
          l10n.category,
          style: AppTypography.heading2.copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildCategorySelection(
    BuildContext context,
    PersonaBuilderState state,
  ) {
    return CategorySelectionWidget(
      categories: state.availableCategories,
      selectedCategory: state.persona.category,
      onCategorySelected: (category) {
        context.read<PersonaBuilderBloc>().add(
          PersonaBuilderCategorySelected(category),
        );
      },
      isLoading: state.isLoading,
    );
  }

  Widget _buildCreateButton(BuildContext context, PersonaBuilderState state) {
    final l10n = L10n.of(context)!;
    final canCreate = state.persona.category?.isNotEmpty ?? false;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        AppButton(
          title: l10n.continueButton,
          backgroundColor: canCreate
              ? AppColors.textPrimary
              : AppColors.visibleButtonColor.withValues(alpha: 0.7),
          textColor: canCreate
              ? AppColors.textInverse
              : AppColors.textGreyColor,
          onPressed: canCreate
              ? () async {
                  // Navigate to traits page

                  final result = await navigateForResult(
                    context,
                    BlocProvider.value(
                      value: context.read<PersonaBuilderBloc>(),
                      child: const PersonaBuilderTraitsPage(),
                    ),
                  );
                  if (result is bool && result) {
                    context.pop(result);
                  }
                }
              : () {},
          isLoading: state.isCreating,
        ),
      ],
    );
  }
}
