import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_state.dart';

class IncompletePersonasPage extends BasePage {
  const IncompletePersonasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BaseInjection.get<ProfileBloc>()
            ..add(const LoadIncompletePersonasEvent()),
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
            L10n.of(context)!.incompletePersonas,
          ),
          centerTitle: true,
        ),
        body: const _IncompletePersonasBody(),
      ),
    );
  }
}

class _IncompletePersonasBody extends BasePage {
  const _IncompletePersonasBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: AppColors.textPrimary,
            ),
          );
        }

        if (state is ProfileError) {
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
                    context.read<ProfileBloc>().add(
                      const RefreshIncompletePersonasEvent(),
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

        final drafts = state.incompleteDrafts ?? [];

        if (drafts.isEmpty) {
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
                  L10n.of(context)!.noIncompletePersonasFound,
                  color: Colors.grey[600],
                ),
              ],
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: drafts.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final draft = drafts[index];
            return _buildPersonaItem(context, draft);
          },
        );
      },
    );
  }

  Widget _buildPersonaItem(BuildContext context, PersonaDraftEntity draft) {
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
                  draft.title ?? L10n.of(context)!.defaultPersonaTitle,
                  fontSize: 14.sp,
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => _handleResumeTap(context, draft),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 8,
              ),
            ),
            child: TypographyText.buttonText(
              L10n.of(context)!.resume,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleResumeTap(
    BuildContext context,
    PersonaDraftEntity draft,
  ) async {
    // Navigate to persona builder with the draft data
    // Pass the draft ID as query parameter
    await context.push('${AppRoutes.personaBuilder}?draftId=${draft.id}');

    // Refresh the drafts list after returning from persona builder
    if (context.mounted) {
      context.read<ProfileBloc>().add(const RefreshIncompletePersonasEvent());
    }
  }
}
