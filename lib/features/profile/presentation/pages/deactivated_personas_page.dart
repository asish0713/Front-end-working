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
import 'package:sona_mobile/features/profile/presentation/bloc/deactivated_personas_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deactivated_personas_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/deactivated_personas_state.dart';

class DeactivatedPersonasPage extends BasePage {
  const DeactivatedPersonasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BaseInjection.get<DeactivatedPersonasBloc>()
            ..add(const LoadDeactivatedPersonasEvent()),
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
            L10n.of(context)!.deactivatedPersonas,
          ),
          centerTitle: true,
        ),
        body: const _DeactivatedPersonasBody(),
      ),
    );
  }
}

class _DeactivatedPersonasBody extends BasePage {
  const _DeactivatedPersonasBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeactivatedPersonasBloc, DeactivatedPersonasState>(
      builder: (context, state) {
        if (state.status == DeactivatedPersonasStatus.loading &&
            state.personas.isEmpty) {
          return const DashboardSkeletonWidget();
        }

        if (state.status == DeactivatedPersonasStatus.error &&
            state.personas.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Error: ${state.message}',
                  style: const TextStyle(color: Colors.red),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<DeactivatedPersonasBloc>().add(
                      const RefreshDeactivatedPersonasEvent(),
                    );
                  },
                  child: Text(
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
                Text(
                  L10n.of(context)!.noDeactivatedPersonasFound,
                  style: TextStyle(color: Colors.grey[600]),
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
              child: Text(
                L10n.of(context)!.deactivatedPersonasSubtitle,
                style: TextStyle(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
            ),
            // Personas list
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
    DeactivatedPersonasState state,
  ) {
    final isToggling = state.togglingPersonaIds.contains(persona.id);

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
                Text(
                  L10n.of(context)!.persona,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12.sp,
                  ),
                ),
                const SizedBox(height: 4),
                TypographyText.bodyMedium(
                  persona.title,
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: isToggling
                ? () {}
                : () => _handleActivateTap(context, persona),
            style: ElevatedButton.styleFrom(
              backgroundColor: isToggling ? Colors.grey : Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 8,
              ),
            ),
            child: isToggling
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    L10n.of(context)!.reactivate,
                    style: const TextStyle(color: Colors.white),
                  ),
          ),
        ],
      ),
    );
  }

  void _handleActivateTap(BuildContext context, PersonaEntity persona) {
    context.read<DeactivatedPersonasBloc>().add(
      TogglePersonaEvent(
        personaId: persona.id,
        isEnabled: true, // Always activate deactivated personas
      ),
    );
  }
}
