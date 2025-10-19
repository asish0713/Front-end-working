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

/// Widget for displaying and selecting personality traits during onboarding.
/// Allows users to select predefined traits, add custom traits, and continue.
class TraitsListWidget extends BasePage {
  const TraitsListWidget({
    required this.onContinue,
    required this.onChanged,
    this.chips = const [],
    super.key,
  });

  /// List of selected traits.
  final List<ChipEntity> chips;

  /// Callback when continue is pressed.
  final ValueChanged<List<ChipEntity>> onContinue;

  /// Callback when traits are changed.
  final ValueChanged<List<ChipEntity>> onChanged;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _TraitsListWidget(
      onContinue: onContinue,
      onChanged: onChanged,
      chips: chips,
    );
  }
}

/// Internal stateful widget for handling UI and state.
class _TraitsListWidget extends StatefulWidget {
  const _TraitsListWidget({
    required this.onContinue,
    required this.onChanged,
    this.chips = const [],
  });
  final List<ChipEntity> chips;
  final ValueChanged<List<ChipEntity>> onContinue;
  final ValueChanged<List<ChipEntity>> onChanged;

  @override
  State<_TraitsListWidget> createState() => _TraitsListWidgetState();
}

/// State class for [_TraitsListWidget].
/// Manages trait selection, custom trait input, and UI updates.
class _TraitsListWidgetState extends State<_TraitsListWidget> {
  /// List of all traits (predefined and custom).
  late final List<ChipEntity> traits;

  /// Controller for custom trait text field.
  final textController = TextEditingController(text: '');

  /// Focus node for custom trait input.
  final focusNode = FocusNode();

  /// Scroll controller for the trait list.
  final scrollController = ScrollController();

  /// Whether user is typing a custom trait.
  bool isTyping = false;

  /// Whether custom trait input is active.
  bool isCustom = false;

  /// Checks if at least one trait is selected.
  bool get isContinue => traits.where((r) => r.selected).isNotEmpty;

  @override
  void initState() {
    init();
    super.initState();
  }

  /// Initializes the traits list from mocks and selected chips.
  void init() {
    traits = List<ChipEntity>.from(Mocks.traits);

    for (final chip in widget.chips) {
      final idx = traits.indexWhere((r) => r.id == chip.id);
      if (idx > -1) {
        traits[idx] = traits[idx].copyWith(selected: chip.selected);
      } else {
        traits.add(chip);
      }
      sort();
    }
  }

  /// Sorts traits by id.
  void sort() => traits.sort((a, b) => a.id.compareTo(b.id));

  /// Handles continue button press.
  void onContinue(BuildContext context) {
    if (!isContinue) return;

    // Callback data to API
    widget.onContinue(List<ChipEntity>.from(traits));
  }

  /// Handles trait selection change.
  void onChanged() {
    widget.onChanged(List<ChipEntity>.from(traits));
  }

  /// Handles trait selection tap.
  void onSelected(int index, int id) {
    if (id == 0) {
      setState(() {
        isCustom = true;
      });
      focusNode.requestFocus();
      return;
    }

    final role = traits[index];

    setState(() {
      traits[index] = role.copyWith(selected: !role.selected);
    });

    onChanged();
  }

  /// Handles custom trait text change.
  void onCustomTextChanged(String text) {
    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != isTyping) {
      setState(() {
        isTyping = shouldBeTyping;
      });
    }
  }

  /// Adds a new custom trait to the list.
  void onAddRole() {
    final text = textController.text.trim();
    if (text.isNotEmpty) {
      final newRole = ChipEntity(
        id: traits.last.id + 1,
        value: text,
        title: text,
        selected: true,
      );

      setState(() {
        traits.add(newRole);
        sort();
      });

      onChanged();
    }

    scrollToBottom();
    onCancel();
  }

  /// Cancels custom trait input and resets state.
  void onCancel() {
    DeviceUtils.hideKeyboard(context);
    setState(() {
      isCustom = false;
      isTyping = false;
      textController.clear();
    });
  }

  /// Scrolls the trait list to the bottom.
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
      ...traits,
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
                ignoring: isCustom,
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
                      margin: EdgeInsets.only(top: Dimens.xl.h),
                      child: _buildContent(context),
                    ),
                    SizedBox(height: Dimens.xxl.h),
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
          L10n.of(context)!.traitListTitle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.xxss.h),
        TypographyText.bodySmall(
          L10n.of(context)!.traitListSubtitle,
          textAlign: TextAlign.center,
          color: AppColors.greyColor,
        ),
      ],
    );
  }

  /// Builds the add custom trait field and continue button.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        if (isCustom)
          Padding(
            padding: EdgeInsets.only(
              left: Dimens.padding.w,
              right: Dimens.padding.w,
              top: Dimens.lineHeight10.h,
              bottom: Dimens.xxxl.h,
            ),
            child: AddCustomTextFieldWidget(
              focusNode: focusNode,
              textController: textController,
              hintText: L10n.of(context)!.addTrait,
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
          onPressed: isCustom ? () {} : () => onContinue(context),
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
