import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_bloc.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_event.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_state.dart';
import 'package:sona_mobile/features/persona_builder/presentation/mixins/persona_builder_mixin.dart';
import 'package:sona_mobile/features/persona_builder/presentation/widgets/category_selection_widget.dart';

/// A page in the QR Contact Builder flow where the user selects a category
/// for their persona before final creation.
///
/// - Uses [PersonaBuilderBloc] to load available categories.
/// - Displays a list of selectable categories.
/// - Provides a button to finalize persona creation and navigate to the dashboard.
class QrContactBuilderCategoryPage extends BasePage with PersonaBuilderMixin {
  /// Creates a [QrContactBuilderCategoryPage].
  const QrContactBuilderCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonaBuilderBloc, PersonaBuilderState>(
      bloc: context.read<PersonaBuilderBloc>()
        ..add(const PersonaBuilderLoadCategories()), // Load categories on init
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.white,

          /// Custom app bar with persona data preview
          appBar: buildPersonaBuilderAppBar(
            title: context.language.qrContact,
            persona: state.persona,
            traits: state.traits,
            draftId: state.draftId,
          ),

          /// Body of the page (category selection UI)
          body: const _QrContactBuilderCategoryBody(),
        );
      },
    );
  }
}

/// Private body widget for [QrContactBuilderCategoryPage].
///
/// Handles the UI layout for:
/// - Page title
/// - Category selection grid/list
/// - Create button that finalizes persona setup
class _QrContactBuilderCategoryBody extends BasePage {
  const _QrContactBuilderCategoryBody();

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
              /// Title header
              _buildHeader(context),

              SizedBox(height: Dimens.xxxl.h),

              /// Category selection widget
              Expanded(child: _buildCategorySelection(context, state)),

              SizedBox(height: Dimens.lg.h),

              /// Create button
              _buildCreateButton(context, state),
            ],
          ),
        );
      },
    );
  }

  /// Builds the header section with page title.
  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        TypographyText(
          context.language.category,
          style: AppTypography.heading2.copyWith(color: AppColors.textPrimary),
        ),
      ],
    );
  }

  /// Builds the category selection list/grid.
  ///
  /// - Displays [state.availableCategories].
  /// - Shows loading state when categories are being fetched.
  /// - Updates [PersonaBuilderBloc] when a category is selected.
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

  /// Builds the "Create" button.
  ///
  /// - Enabled only when a category is selected.
  /// - Navigates to [AppRoutes.dashboard] with the chosen category.
  /// - Shows a loading indicator if persona is being created.
  Widget _buildCreateButton(BuildContext context, PersonaBuilderState state) {
    final canCreate = state.persona.category?.isNotEmpty ?? false;

    return AppButton(
      title: context.language.continueButton,
      backgroundColor: canCreate
          ? AppColors.textPrimary
          : AppColors.visibleButtonColor.withValues(alpha: 0.7),
      textColor: canCreate ? AppColors.textInverse : AppColors.textGreyColor,
      onPressed: canCreate
          ? () {
              // Navigate to dashboard page with category param
              context.push(
                '${AppRoutes.dashboard}?category=${state.persona.category}',
              );
            }
          : () {}, // Disabled state
      isLoading: state.isCreating,
    );
  }
}
