import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/personality_traits_edit_widget.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_traits_constants.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_bloc.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_event.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_state.dart';
import 'package:sona_mobile/features/persona_builder/presentation/mixins/persona_builder_mixin.dart';
import 'package:sona_mobile/features/persona_builder/presentation/widgets/category_dropdown_widget.dart';

class PersonaBuilderTraitsPage extends BasePage with PersonaBuilderMixin {
  const PersonaBuilderTraitsPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
      bloc: context.read<PersonaBuilderBloc>()
        ..add(const PersonaBuilderLoadTraits()),
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: buildPersonaBuilderAppBar(
            title: L10n.of(context)!.customPersonal,
            persona: state.persona,
            traits: state.traits,
            draftId: state.draftId,
          ),
          body: const _PersonaBuilderTraitsBody(),
        );
      },
    );
  }
}

class _PersonaBuilderTraitsBody extends BasePage {
  const _PersonaBuilderTraitsBody();

  @override
  Widget build(BuildContext context) {
    return BlocListener<PersonaBuilderBloc, PersonaBuilderState>(
      listener: (context, state) {
        if (state.status == PersonaBuilderStatus.created) {
          // Navigate back to dashboard
          context.pop(true);
        }
      },
      child: BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
        builder: (context, state) {
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              children: [
                // Editable title
                _buildEditableTitle(context, state),

                // Category tabs
                _buildCategoryTabs(context, state),

                const SizedBox(height: 20),

                // Description
                _buildDescription(context),

                const SizedBox(height: 30),

                // Traits sliders
                _buildTraitsSliders(context, state),

                const SizedBox(height: 20),

                // Save button
                SafeArea(
                  minimum: const EdgeInsets.only(bottom: 20),
                  child: _buildSaveButton(context, state),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildEditableTitle(BuildContext context, PersonaBuilderState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: TextEditingController(text: state.persona.title),
        style: AppTypography.heading2.copyWith(
          color: AppColors.textPrimary,
        ),
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: L10n.of(context)?.namePersona,
        ),
        onChanged: (value) {
          context.read<PersonaBuilderBloc>().add(
            PersonaBuilderTitleChanged(value),
          );
        },
        textCapitalization: TextCapitalization.words,
      ),
    );
  }

  Widget _buildCategoryTabs(BuildContext context, PersonaBuilderState state) {
    return CategoryDropdownWidget(
      categories: state.availableCategories,
      selectedCategory: state.persona.category ?? '',
      onCategorySelected: (category) {
        context.read<PersonaBuilderBloc>().add(
          PersonaBuilderCategoryChanged(category),
        );
      },
    );
  }

  Widget _buildDescription(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TypographyText.bodySmall(
        L10n.of(context)?.personBuilderDesc ?? '',
        textAlign: TextAlign.center,
        color: AppColors.greyColor,
      ),
    );
  }

  Widget _buildTraitsSliders(BuildContext context, PersonaBuilderState state) {
    if (state.traits.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Column(
      children: state.traits.map((trait) {
        return TraitSlider(
          trait: trait,
          enableSwipeToDelete: state.traits.length > 1,
          onChanged: (value) {
            context.read<PersonaBuilderBloc>().add(
              PersonaBuilderTraitChanged(trait.keyLeft, value),
            );
          },
          onDelete: () {
            context.read<PersonaBuilderBloc>().add(
              PersonaBuilderTraitDeleted(trait.keyLeft),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildSaveButton(BuildContext context, PersonaBuilderState state) {
    final canSave =
        (state.persona.title?.trim().isNotEmpty ?? false) &&
        (state.persona.category?.isNotEmpty ?? false);

    // Check if we can add more traits (maximum 10)
    final canAddMoreTraits = state.traits.length < 10;

    return Column(
      spacing: 8,
      children: [
        // Only show Add Personality Trait button if we have less than 10 traits
        if (canAddMoreTraits)
          AppButton(
            title: L10n.of(context)!.personalityTraitsAdd,
            onPressed: () => onPersonalityTraitsEdit(context),
            backgroundColor: AppColors.textInverse,
            textColor: AppColors.textPrimary,
            borderColor: AppColors.borderColor,
          ),
        AppButton(
          title: L10n.of(context)!.save,
          backgroundColor: canSave
              ? AppColors.textPrimary
              : AppColors.visibleButtonColor,
          isLoading: state.isCreating,
          textColor: canSave ? AppColors.textInverse : AppColors.textGreyColor,
          onPressed: canSave
              ? () {
                  context.read<PersonaBuilderBloc>().add(
                    const PersonaBuilderCreatePressed(),
                  );
                }
              : null,
        ),
      ],
    );
  }

  Future<void> onPersonalityTraitsEdit(BuildContext context) async {
    final bloc = context.read<PersonaBuilderBloc>();
    final result = await navigateForResult(
      context,
      _AddTraitPage(selectedTraits: bloc.state.traits),
    );
    if (result != null && context.mounted) {
      context.read<PersonaBuilderBloc>().add(
        PersonaBuilderTraitAdded(result as TraitModel),
      );
    }
  }
}

class _AddTraitPage extends BasePage {
  const _AddTraitPage({
    required this.selectedTraits,
  });

  final List<TraitModel> selectedTraits;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TypographyText.bodyLarge(
          L10n.of(context)?.personalityTraitAdd ?? '',
          color: AppColors.textPrimary,
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: ColoredBox(
        color: AppColors.white,
        child: PersonalityTraitsEditWidget(
          traitList: selectedTraits,
          mockList: PersonaTraitsConstants.allTraits,
          onPersonalityTraits: (trait) {
            context.pop(trait);
          },
        ),
      ),
    );
  }
}
