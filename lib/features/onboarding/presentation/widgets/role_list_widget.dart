import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/add_custom_textfield_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/chip_entity.dart';

/// Widget for displaying and selecting user roles during onboarding.
/// Allows users to select predefined roles, add custom roles, and continue.
class RoleListWidget extends BasePage {
  const RoleListWidget({
    required this.onContinue,
    required this.onChanged,
    super.key,
    this.chips = const [],
  });

  /// List of selected chips (roles).
  final List<ChipEntity> chips;

  /// Callback when continue is pressed.
  final ValueChanged<List<ChipEntity>> onContinue;

  /// Callback when roles are changed.
  final ValueChanged<List<ChipEntity>> onChanged;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _RoleListWidget(
      onContinue: onContinue,
      onChanged: onChanged,
      chips: chips,
    );
  }
}

/// Internal stateful widget for handling UI and state.
class _RoleListWidget extends StatefulWidget {
  const _RoleListWidget({
    required this.onContinue,
    required this.onChanged,
    this.chips = const [],
  });

  final List<ChipEntity> chips;
  final ValueChanged<List<ChipEntity>> onContinue;
  final ValueChanged<List<ChipEntity>> onChanged;

  @override
  State<_RoleListWidget> createState() => _RoleListWidgetState();
}

/// State class for [_RoleListWidget].
class _RoleListWidgetState extends State<_RoleListWidget> {
  /// List of all roles (predefined and custom).
  late final List<ChipEntity> roles;

  /// Controller for custom role text field.
  final textController = TextEditingController(text: '');

  /// Focus node for custom role input.
  final focusNode = FocusNode();

  /// Scroll controller for the role list.
  final scrollController = ScrollController();

  /// Whether user is typing a custom role.
  bool isTyping = false;

  /// Whether custom role input is active.
  bool isCustomRole = false;

  /// Checks if at least one role is selected.
  bool get isContinue => roles.where((r) => r.selected).isNotEmpty;

  @override
  void initState() {
    init();
    super.initState();
  }

  /// Initializes the roles list from mocks and selected chips.
  void init() {
    roles = List<ChipEntity>.from(Mocks.roles);

    for (final role in widget.chips) {
      final idx = roles.indexWhere((r) => r.id == role.id);
      if (idx > -1) {
        roles[idx] = roles[idx].copyWith(selected: role.selected);
      } else {
        roles.add(role);
      }
      sort();
    }
  }

  /// Sorts roles by id.
  void sort() => roles.sort((a, b) => a.id.compareTo(b.id));

  /// Handles continue button press.
  void onContinue(BuildContext context) {
    if (!isContinue) return;

    // Callback data to API
    widget.onContinue(List<ChipEntity>.from(roles));
  }

  /// Handles role selection change.
  void onChanged() {
    widget.onChanged(List<ChipEntity>.from(roles));
  }

  /// Handles role selection tap.
  void onSelected(int index, int id) {
    if (id == 0) {
      setState(() {
        isCustomRole = true;
      });
      focusNode.requestFocus();
      return;
    }

    final role = roles[index];

    setState(() {
      roles[index] = role.copyWith(selected: !role.selected);
    });

    onChanged();
  }

  /// Handles custom role text change.
  void onCustomTextChanged(String text) {
    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != isTyping) {
      setState(() {
        isTyping = shouldBeTyping;
      });
    }
  }

  /// Adds a new custom role to the list.
  void onAddRole() {
    final text = textController.text.trim();
    if (text.isNotEmpty) {
      final newRole = ChipEntity(
        id: roles.last.id + 1,
        value: text,
        title: text,
      );

      setState(() {
        roles.add(newRole);
        sort();
      });

      onChanged();
    }

    scrollToBottom();
    onCancel();
  }

  /// Cancels custom role input and resets state.
  void onCancel() {
    DeviceUtils.hideKeyboard(context);
    setState(() {
      isCustomRole = false;
      isTyping = false;
      textController.clear();
    });
  }

  /// Scrolls the role list to the bottom.
  void scrollToBottom() {
    scrollController.jumpTo(scrollController.position.maxScrollExtent);
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody());
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    final newList = [
      ...roles,
      const ChipEntity(
        id: 0,
        title: Strings.addCustomKey,
        value: Strings.addCustomKey,
      ),
    ];
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ListView.separated(
            controller: scrollController,
            padding: EdgeInsets.only(
              left: Dimens.padding.w,
              right: Dimens.padding.w,
              bottom: Dimens.padding.h,
            ),
            itemCount: newList.length,
            itemBuilder: (context, index) {
              final rule = newList[index];
              final selected = rule.selected;

              final cardWidget = IgnorePointer(
                ignoring: isCustomRole,
                child: AppButton(
                  key: ValueKey(rule.id),
                  title: rule.title,
                  backgroundColor: selected
                      ? AppColors.greenColor
                      : AppColors.textInverse,
                  textColor: selected
                      ? AppColors.textInverse
                      : AppColors.textPrimary,
                  borderColor: selected ? null : AppColors.borderColor,
                  onPressed: () => onSelected(index, rule.id),
                  icon: rule.id == 0
                      ? const SvgImageWidget(assetName: Assets.add)
                      : null,
                ),
              );
              if (index == 0) {
                return Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: Dimens.lineHeight34.h),
                      child: _buildContent(context),
                    ),
                    SizedBox(height: Dimens.lineHeight42.h),
                    cardWidget,
                  ],
                );
              }
              return cardWidget;
            },
            separatorBuilder: (context, index) =>
                SizedBox(height: Dimens.lineHeight10.h),
          ),
        ),

        _buildButtons(context),
      ],
    );
  }

  /// Builds the title and subtitle content.
  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        TypographyText.heading3(
          L10n.of(context)!.roleListTitle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.xxss.h),
        TypographyText.bodySmall(
          L10n.of(context)!.roleListSubtitle,
          textAlign: TextAlign.center,
          color: AppColors.greyColor,
        ),
      ],
    );
  }

  /// Builds the add custom role field and continue button.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        if (isCustomRole)
          Padding(
            padding: EdgeInsets.only(
              left: Dimens.padding.w,
              right: Dimens.padding.w,
              bottom: Dimens.xxl.h,
              top: Dimens.lineHeight10.h,
            ),
            child: AddCustomTextFieldWidget(
              focusNode: focusNode,
              textController: textController,
              hintText: L10n.of(context)!.addRole,
              onChanged: onCustomTextChanged,
              onAddCustom: isTyping ? onAddRole : () {},
              onCancel: onCancel,
            ),
          ),
        AppButton(
          title: L10n.of(context)!.onboardingContinue,
          backgroundColor: isContinue
              ? AppColors.textPrimary
              : AppColors.buttonGreyColor,
          textColor: isContinue
              ? AppColors.textInverse
              : AppColors.textGreyColor,
          onPressed: isCustomRole ? () {} : () => onContinue(context),
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
