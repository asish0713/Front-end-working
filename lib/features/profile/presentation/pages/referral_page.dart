import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/profile/data/services/contacts_service.dart';
import 'package:sona_mobile/features/profile/data/services/messaging_service.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_invitee_list_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/invite_contact_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_event.dart';
import 'package:sona_mobile/features/profile/presentation/pages/contacts_list_page.dart';
import 'package:sona_mobile/features/profile/profile_injection.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

class ReferralPage extends BasePage {
  const ReferralPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: TypographyText(
          L10n.of(context)!.referrals,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        minimum: const EdgeInsets.all(20),
        child: Column(
          spacing: 16,
          children: [
            Column(
              spacing: 6,
              children: [
                TypographyText.linkTextRegular(
                  L10n.of(context)!.connectYourAccounts,
                  color: AppColors.textPrimary,
                  decorationColor: Colors.white,
                ),
                TypographyText.bodySmall(
                  L10n.of(context)!.connectYourAccountsSubtitle,
                  color: AppColors.profileSectionTitle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            Expanded(
              child: Stack(
                children: [
                  Assets.images.onboarding.referrals.image(
                    fit: BoxFit.contain,
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Assets.images.onboarding.referralOverlay.image(),
                  ),
                ],
              ),
            ),
            AppButton(
              title: L10n.of(context)!.syncPhoneContacts,
              onPressed: () => _handleSyncContacts(context),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSyncContacts(BuildContext context) async {
    final contactsService = ContactsService();
    final messagingService = MessagingService();

    // Check if permission is already granted
    final hasPermission = await contactsService.hasContactsPermission();

    if (hasPermission) {
      // Navigate to contacts list page with BLoC provider
      if (context.mounted) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (context) => ContactsBloc(
                contactsService: contactsService,
                messagingService: messagingService,
                authBloc: context.read<AuthBloc>(),
                inviteContactUseCase:
                    ProfileInjection.get<InviteContactUseCase>(),
                getInviteeListUseCase:
                    ProfileInjection.get<GetInviteeListUseCase>(),
              )..add(const LoadContactsEvent()),
              child: const ContactsListPage(),
            ),
          ),
        );
      }
    } else {
      // Request permission
      final granted = await contactsService.requestContactsPermission();

      if (granted) {
        // Permission granted, navigate to contacts list
        if (context.mounted) {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => ContactsBloc(
                  contactsService: contactsService,
                  messagingService: messagingService,
                  authBloc: context.read<AuthBloc>(),
                  inviteContactUseCase:
                      ProfileInjection.get<InviteContactUseCase>(),
                  getInviteeListUseCase:
                      ProfileInjection.get<GetInviteeListUseCase>(),
                )..add(const LoadContactsEvent()),
                child: const ContactsListPage(),
              ),
            ),
          );
        }
      } else {
        // Permission denied, show dialog
        if (context.mounted) {
          await contactsService.openAppSettings(context);
        }
      }
    }
  }
}
