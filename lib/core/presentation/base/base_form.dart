import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/error/exceptions.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// A base form widget that provides common form functionalities.
///
/// Supports form validation, submission, error handling, loading states,
/// and text controller/focus node management.
abstract class BaseForm extends StatefulWidget {
  /// Creates a [BaseForm] instance.
  const BaseForm({super.key});

  @override
  BaseFormState createState() => BaseFormState();
}

/// The state class for [BaseForm].
///
/// Provides helper methods for managing form fields, controllers, focus nodes,
/// loading/error states, submission, and UI components like submit/cancel buttons.
class BaseFormState<T extends BaseForm> extends State<T> {
  /// Key for the form widget.
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  /// Map of text controllers identified by a key.
  final Map<String, TextEditingController> controllers = {};

  /// Map of focus nodes identified by a key.
  final Map<String, FocusNode> focusNodes = {};

  /// Current form state using [CompleteState] for loading, error, and success management.
  CompleteState<void> _formState = const CompleteState();

  /// Returns `true` if the form is currently submitting.
  bool get isSubmitting => _formState.isInLoadingState;

  /// Returns `true` if the form has an error.
  bool get hasError => _formState.hasError;

  /// Returns `true` if the form is valid.
  bool get isValid => formKey.currentState?.validate() ?? false;

  /// Returns the current error message, if any.
  String? get errorMessage => _formState.errorMessage;

  /// Returns the current loading message, if any.
  String? get loadingMessage => _formState.loadingMessage;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: buildFormContent(),
    );
  }

  /// Override this method to build the form content.
  ///
  /// By default, it shows a placeholder text prompting override.
  Widget buildFormContent() {
    return const Center(
      child: Text('Override buildFormContent() in your form'),
    );
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    for (final focusNode in focusNodes.values) {
      focusNode.dispose();
    }
    super.dispose();
  }

  /// Updates the form state internally.
  void _updateFormState(CompleteState<void> newState) {
    setState(() {
      _formState = newState;
    });
  }

  /// Sets the form to a loading state with an optional message.
  void setLoading([String? message]) {
    _updateFormState(CompleteState.loading(message));
  }

  /// Sets the form to a success state.
  void setSuccess() {
    _updateFormState(CompleteState.success(null));
  }

  /// Sets the form to an error state with a message and optional error code.
  void setError(String message, {String? code}) {
    _updateFormState(CompleteState.error(message, code: code));
  }

  /// Clears the form state to initial.
  void clearFormState() {
    _updateFormState(const CompleteState());
  }

  /// Adds a text controller for a field identified by [key].
  ///
  /// Optional [initialValue] can be provided.
  TextEditingController addController(String key, {String? initialValue}) {
    final controller = TextEditingController(text: initialValue);
    controllers[key] = controller;
    return controller;
  }

  /// Adds a focus node for a field identified by [key].
  FocusNode addFocusNode(String key) {
    final focusNode = FocusNode();
    focusNodes[key] = focusNode;
    return focusNode;
  }

  /// Retrieves a controller by [key].
  TextEditingController? getController(String key) => controllers[key];

  /// Retrieves a focus node by [key].
  FocusNode? getFocusNode(String key) => focusNodes[key];

  /// Returns the text value of the field identified by [key].
  String getTextValue(String key) => controllers[key]?.text ?? '';

  /// Sets the text value of the field identified by [key].
  void setTextValue(String key, String value) {
    controllers[key]?.text = value;
  }

  /// Clears all text fields in the form.
  void clearForm() {
    for (final controller in controllers.values) {
      controller.clear();
    }
  }

  /// Resets the form to its initial state, clearing fields and state.
  void resetForm() {
    formKey.currentState?.reset();
    clearForm();
    clearFormState();
  }

  /// Validates the form and returns whether it is valid.
  bool validateForm() => formKey.currentState?.validate() ?? false;

  /// Submits the form.
  ///
  /// Validates the form, sets loading state, and calls [onSubmit].
  /// On error, sets error state and calls [onError].
  Future<void> submitForm() async {
    if (!validateForm()) return;

    setLoading('Submitting...');

    try {
      await onSubmit();
      setSuccess();
    } catch (e) {
      final errorMessage = extractErrorMessage(e);
      setError(errorMessage);
      onError(errorMessage);
    }
  }

  /// Override this method to implement form submission logic.
  Future<void> onSubmit() async {}

  /// Override this method to handle form errors.
  ///
  /// By default, shows a [SnackBar] with the error message.
  void onError(String error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: TypographyText.bodyMedium(error),
        backgroundColor: Colors.red,
      ),
    );
  }

  /// Builds a text form field with common styling.
  Widget buildFormField({
    required String label,
    required TextEditingController controller,
    FocusNode? focusNode,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? prefixIcon,
    Widget? suffixIcon,
    int? maxLines = 1,
    int? maxLength,
    String? hintText,
    bool enabled = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Dimens.md),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        validator: validator,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLines: maxLines,
        maxLength: maxLength,
        enabled: enabled,
        decoration: InputDecoration(
          labelText: label,
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: Dimens.md,
            vertical: Dimens.sm,
          ),
        ),
      ),
    );
  }

  /// Builds a submit button.
  ///
  /// Shows a loading indicator when submitting.
  Widget buildSubmitButton({
    required String text,
    VoidCallback? onPressed,
    bool isLoading = false,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: (isLoading || isSubmitting)
            ? null
            : (onPressed ?? submitForm),
        child: (isLoading || isSubmitting)
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : TypographyText.bodyMedium(text),
      ),
    );
  }

  /// Builds a cancel button.
  ///
  /// Defaults to popping the current route if [onPressed] is not provided.
  Widget buildCancelButton({
    required String text,
    VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed ?? () => Navigator.of(context).pop(),
        child: TypographyText.bodyMedium(text),
      ),
    );
  }
}
