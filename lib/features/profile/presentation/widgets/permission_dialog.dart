import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';

class PermissionDialog {
  /// Show contacts permission dialog using app common dialog
  static Future<void> showContactsPermissionDialog(BuildContext context) async {
    context.showCommonDialog(
      title: L10n.of(context)!.contactsPermissionRequired,
      description: L10n.of(context)!.contactsPermissionMessage,
      iconCloseWidget: const Icon(
        Icons.contacts,
        size: 32,
        color: AppColors.greenColor,
      ),
      buttonCancel: L10n.of(context)!.cancel,
      buttonConfirm: L10n.of(context)!.openSettings,
      isDismissible: false,
      onCancel: () {
        // Dialog will be closed automatically by CommonDialogExtension
      },
      onConfirm: () async {
        await openAppSettings();
      },
    );
  }
}
