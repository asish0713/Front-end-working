import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_builder_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/delete_draft_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/save_draft_use_case.dart';
import 'package:uuid/uuid.dart';

mixin PersonaBuilderMixin on BasePage {
  /// Handle back button press with draft save option
  Future<bool> handleClosePress(
    PersonaBuilderEntity persona,
    List<TraitModel> traits,
    BuildContext context,
    String? draftId,
  ) async {
    // Check if there's any data to save
    final hasData =
        (persona.title?.trim().isNotEmpty ?? false) ||
        (persona.category?.isNotEmpty ?? false) ||
        traits.any((trait) => trait.value != 0.5); // 0.5 is default value

    if (!hasData) {
      // No data to save, just go back
      if (draftId != null) {
        backToIncemplatePersona(context);
      } else {
        backToDashBoard(context);
      }
      return true;
    }

    // Show save draft dialog
    bool? shouldSave;
    if (draftId == null) {
      await _saveDraft(persona, traits, context, draftId);
      if (context.mounted) {
        await context.showCommonDialog(
          title: L10n.of(context)!.closeCustomPersona,
          description: L10n.of(context)!.closeCustomPersonaMessage,
          buttonCancel: L10n.of(context)!.viewSettings,
          isDismissible: false,
          isConfirm: false,
          onCancel: () {},
        );
        if (context.mounted) {
          await context.push(AppRoutes.incompletePersonas);
          if (context.mounted) {
            context.pop(true);
          }
        }
      }
    } else {
      await context.showCommonDialog(
        title: L10n.of(context)!.saveDraft,
        description: L10n.of(context)!.saveDraftMessage,
        buttonCancel: L10n.of(context)!.deleteDraft,
        buttonConfirm: L10n.of(context)!.save,
        onCancel: () {
          shouldSave = false;
        },
        onConfirm: () {
          shouldSave = true;
        },
      );

      // Wait for dialog result
      await Future.delayed(const Duration(milliseconds: 100));

      if (shouldSave ?? false) {
        // User chose to save draft
        // Use addPostFrameCallback to avoid using context across async gaps
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _saveDraft(persona, traits, context, draftId);
        });
      } else {
        // User dismissed without saving, delete the existing draft
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _deleteDraftIfExists(draftId);
          backToIncemplatePersona(context);
        });
      }
    }

    return false; // Prevent default back behavior
  }

  void backToDashBoard(BuildContext context) {
    Navigator.of(context).popUntil(
      (context) =>
          context.settings.name?.contains(AppRoutes.dashboard) ?? false,
    );
  }

  void backToIncemplatePersona(BuildContext context) {
    Navigator.of(context).popUntil(
      (context) =>
          context.settings.name?.contains(AppRoutes.incompletePersonas) ??
          false,
    );
  }

  /// Save persona draft to local storage
  Future<void> _saveDraft(
    PersonaBuilderEntity persona,
    List<TraitModel> traits,
    BuildContext context,
    String? draftId,
  ) async {
    try {
      // Create draft entity - use existing ID if updating, or generate new one
      final draft = PersonaDraftEntity(
        id: draftId ?? const Uuid().v4(), // Use existing ID or create new
        title: (persona.title?.trim().isNotEmpty ?? false)
            ? persona.title
            : null,
        category: (persona.category?.isNotEmpty ?? false)
            ? persona.category
            : null,
        traits: traits,
        createdAt: DateTime.now(), // Keep original creation time if updating
        updatedAt: DateTime.now(),
      );

      // Save draft using use case
      final saveDraftUseCase = BaseInjection.get<SaveDraftUseCase>();
      final result = await saveDraftUseCase(SaveDraftParams(draft: draft));

      // Handle result without using context after async operation
      await result.fold(
        (failure) async {
          // Schedule the error dialog to be shown in the next frame
          // This avoids using context across async gaps
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showErrorDialog(
              context: context,
              confirmText: L10n.of(context)!.confirm,
              onConfirm: () {
                if (draftId == null) {
                  backToDashBoard(context);
                } else {
                  backToIncemplatePersona(context);
                }
              },
              title: L10n.of(context)!.anErrorOccurred,
              message: L10n.of(context)!.failedToSaveDraft,
            );
          });
        },
        (_) async {
          // Schedule the toast to be shown in the next frame
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (draftId != null) {
              backToIncemplatePersona(context);
            }
          });
        },
      );
    } on Exception {
      // Schedule the error dialog to be shown in the next frame
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showErrorDialog(
          context: context,
          confirmText: L10n.of(context)!.confirm,
          onConfirm: () {
            backToDashBoard(context);
          },
          title: L10n.of(context)!.anErrorOccurred,
          message: L10n.of(context)!.failedToSaveDraft,
        );
      });
    }
  }

  /// Delete draft if exists when user dismisses without saving
  Future<void> _deleteDraftIfExists(String draftId) async {
    try {
      final deleteDraftUseCase = BaseInjection.get<DeleteDraftUseCase>();
      await deleteDraftUseCase(DeleteDraftParams(id: draftId));
    } catch (e) {
      debugPrint('Failed to delete draft: $e');
      // Silently fail - not critical if draft deletion fails
      // User can manually delete from incomplete personas list
    }
  }

  /// Create AppBar with custom back button
  PreferredSizeWidget buildPersonaBuilderAppBar({
    required String title,
    required PersonaBuilderEntity persona,
    required List<TraitModel> traits,
    String? draftId,
    List<Widget>? actions,
  }) {
    return AppBar(
      title: TypographyText.header(
        title,
        textAlign: TextAlign.center,
      ),
      centerTitle: true,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      scrolledUnderElevation: 0,
      actions:
          actions ??
          [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.close),
                onPressed: () =>
                    handleClosePress(persona, traits, context, draftId),
              ),
            ),
          ],
    );
  }
}
