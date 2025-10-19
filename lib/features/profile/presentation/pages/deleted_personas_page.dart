import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/dashboard_skeleton_widget.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deleted_personas_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deleted_personas_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deleted_personas_state.dart';

class DeletedPersonasPage extends BasePage {
  const DeletedPersonasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BaseInjection.get<DeletedPersonasBloc>()
            ..add(const LoadDeletedPersonasEvent()),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: AppColors.textPrimary,
            ),
            onPressed: () => context.pop(),
          ),
          title: TypographyText(
            L10n.of(context)!.deletedPersonas,
          ),
          centerTitle: true,
        ),
        body: const _DeletedPersonasBody(),
      ),
    );
  }
}

class _DeletedPersonasBody extends BasePage {
  const _DeletedPersonasBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeletedPersonasBloc, DeletedPersonasState>(
      builder: (context, state) {
        if (state.status == DeletedPersonasStatus.loading &&
            state.personas.isEmpty) {
          return const DashboardSkeletonWidget();
        }

        if (state.status == DeletedPersonasStatus.error &&
            state.personas.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TypographyText.bodyMedium(
                  'Error: ${state.message}',
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<DeletedPersonasBloc>().add(
                      const RefreshDeletedPersonasEvent(),
                    );
                  },
                  child: TypographyText.buttonText(
                    L10n.of(context)!.retry,
                  ),
                ),
              ],
            ),
          );
        }

        if (state.personas.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person_outline,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                TypographyText.bodyMedium(
                  L10n.of(context)!.noDeletedPersonasFound,
                  color: Colors.grey[600],
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            // Subtitle at the top
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),

              child: TypographyText.bodySmall(
                L10n.of(context)!.deletedPersonasSubtitle,
                color: Colors.grey[600],
                textAlign: TextAlign.center,
              ),
            ),
            // List of deleted personas
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.personas.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final persona = state.personas[index];
                  return _buildPersonaItem(context, persona, state);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPersonaItem(
    BuildContext context,
    PersonaEntity persona,
    DeletedPersonasState state,
  ) {
    final isRestoring = state.restoringPersonaIds.contains(persona.id);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.profileSectionBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TypographyText.bodyMedium(
                  L10n.of(context)!.persona,
                  color: Colors.grey[600],
                  fontSize: 12.sp,
                ),
                const SizedBox(height: 4),
                TypographyText.bodyMedium(
                  persona.title,
                ),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: isRestoring
                ? () {}
                : () => _handleReactivateTap(context, persona),
            style: ElevatedButton.styleFrom(
              backgroundColor: isRestoring ? Colors.grey : Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 8,
              ),
            ),
            child: isRestoring
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : TypographyText.buttonText(
                    L10n.of(context)!.reactivate,
                    color: Colors.white,
                  ),
          ),
        ],
      ),
    );
  }

  void _handleReactivateTap(BuildContext context, PersonaEntity persona) {
    context.read<DeletedPersonasBloc>().add(
      RestorePersonaEvent(personaId: persona.id),
    );
  }
}
