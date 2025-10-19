import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';

class PersonaTitleInputWidget extends StatefulWidget {
  final String? initialValue;
  final ValueChanged<String> onChanged;
  final String? errorText;

  const PersonaTitleInputWidget({
    super.key,
    this.initialValue,
    required this.onChanged,
    this.errorText,
  });

  @override
  State<PersonaTitleInputWidget> createState() =>
      _PersonaTitleInputWidgetState();
}

class _PersonaTitleInputWidgetState extends State<PersonaTitleInputWidget> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
    _focusNode = FocusNode();

    // Auto focus when widget is created
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void didUpdateWidget(PersonaTitleInputWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update controller text when initialValue changes (e.g., from draft data)
    if (widget.initialValue != oldWidget.initialValue) {
      _controller.text = widget.initialValue ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.inputColor,
              borderRadius: BorderRadius.all(
                Radius.circular(PersonaBuilderConstants.borderRadius),
              ),
            ),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: widget.onChanged,
              maxLength: PersonaBuilderConstants.maxTitleLength,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: L10n.of(context)!.namePersona,
                hintStyle: AppTypography.bodyMedium.copyWith(
                  color: AppColors.greyColor,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: PersonaBuilderConstants.horizontalPadding,
                  vertical: 16,
                ),
                counterText: '', // Hide character counter
              ),
              textCapitalization: TextCapitalization.words,
            ),
          ),
        ),
        if (widget.errorText != null) ...[
          const SizedBox(height: 8),
          TypographyText.bodySmall(widget.errorText!, color: AppColors.error),
        ],
      ],
    );
  }
}
