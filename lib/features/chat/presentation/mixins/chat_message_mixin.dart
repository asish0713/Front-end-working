import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/services/text_to_speech_service.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/core/utils/navigation_color_helper.dart';
import 'package:sona_mobile/core/utils/permission_utils.dart';
import 'package:sona_mobile/core/utils/speech_recognition_utils.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';
import 'package:sona_mobile/core/utils/utils.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/domain/entities/chat_message_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/feedback_bottom_sheet.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/list_overlay.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:uuid/uuid.dart';

/// A mixin that provides common functionality for chat message handling.
mixin ChatMessageMixin<T extends StatefulWidget> on State<T> {
  /// Focus node for the main text input.
  final focus = FocusNode();

  /// Focus node for the custom tone text input.
  final customToneFocus = FocusNode();

  /// Controller for the main text input.
  final textController = TextEditingController(text: '');

  /// Controller for scrolling the chat.
  final scrollController = ScrollController();

  /// Controller for the custom tone text input.
  final customToneController = TextEditingController(text: '');

  /// Global key for the tone list overlay.
  final GlobalKey toneKey = GlobalKey();

  /// Global key for the persona list overlay.
  final GlobalKey personaKey = GlobalKey();

  /// Text-to-speech service instance.
  final TTSService ttsService = TTSService();

  /// Render object for the editable text field.
  RenderEditable? renderEditable;

  /// Left offset of the text field.
  double? textFieldOffsetLeft;

  /// Top offset of the text field.
  double? textFieldOffsetTop;

  /// Overlay entry for the tone list.
  OverlayEntry? toneListOverlay;

  /// Overlay entry for the persona list.
  OverlayEntry? personaListOverlay;

  /// Indicates if the main text input has focus.
  bool hasFocus = false;

  /// Indicates if the custom tone text input has focus.
  bool hasCustomToneFocus = false;

  /// Returns true if either the main or custom tone input has focus.
  bool get isShowKeyboard => hasFocus || hasCustomToneFocus;

  /// The message output from the chat.
  String outputMessage = '';

  /// Returns true if there is an output message.
  bool get isHasMessage => outputMessage.isNotEmpty;

  /// The ID of the current conversation.
  String? conversationId;

  /// The ID of the prompt output.
  String? promptOutputId;

  /// Temporary output ID.
  String? tempOutputId;

  /// Returns true if there is an active conversation.
  bool get isHasConversation => conversationId != null;

  /// Indicates if the message is liked.
  bool isLike = false;

  /// Indicates if the message is disliked.
  bool isDisLike = false;

  /// Text confirmed by user (typed or spoken).
  String finalText = '';

  /// Live voice preview.
  String interimText = '';

  /// Current sound level for speech recognition.
  double soundLevel = 0;

  /// Indicates if speech recognition is currently listening.
  bool isListening = false;

  /// Returns true if there is voice text available.
  bool get hasVoiceText =>
      interimText.isNotEmpty && finalText.contains(interimText);

  /// Indicates if the user is typing in the main input.
  bool isTyping = false;

  /// Returns true if the main input is not typing.
  bool get isInvisible => !isTyping;

  /// Indicates if the user is typing in the custom tone input.
  bool isCustomToneTyping = false;

  /// The ID of the selected tone.
  String? selectedToneId;

  /// The ID of the selected persona.
  String? selectedPersonaId;

  /// The index of the selected tone.
  int? selectedToneIndex;

  /// The index of the selected persona.
  int? selectedPersonaIndex;

  /// The index of the loading tone.
  int? loadingToneIndex;

  /// The index of the loading persona.
  int? loadingPersonaIndex;

  /// Returns true if a tone is currently loading.
  bool get isLoadingTone => loadingToneIndex != null;

  /// Returns true if a persona is currently loading.
  bool get isLoadingPersona => loadingPersonaIndex != null;

  /// The value of the selected tone.
  String? toneValue;

  /// The value of the selected persona.
  String? personaValue;

  /// Returns true if a tone is selected.
  bool get hasTone => toneValue != null;

  /// Returns true if a persona is selected.
  bool get hasPersona => personaValue != null;

  /// Returns true if either a tone or a persona is selected.
  bool get hasTonePersona => hasTone || hasPersona;

  /// Returns true if a custom tone is selected.
  bool get isCustomToneSelected => toneValue == Strings.customToneKey;

  /// Returns true if a custom persona is selected.
  bool get isCustomPersonaSelected => personaValue == Strings.customPersonaKey;

  /// Returns true if speech recognition is listening.
  bool get isSpeechListening => SpeechRecognitionUtils.isListening;

  /// Returns true if voice-to-text is active.
  bool get isVoiceToText =>
      isSpeechListening &&
      textFieldOffsetLeft != null &&
      textFieldOffsetTop != null;

  /// Returns true if the chat is ignoring input (e.g., during regeneration or loading).
  bool get ignoring => isRegenerated || isLoadingTone || isLoadingPersona;

  /// Indicates if the message has been regenerated.
  bool isRegenerated = false;

  /// Indicates if the custom tone input is shown.
  bool showCustomTone = false;

  /// Indicates if the chat composer is expanded.
  bool isExpandChatComposer = false;

  /// Indicates if the chat message is expanded.
  bool isExpandChatMessage = false;

  /// Returns true if either the chat composer or chat message is expanded.
  bool get isExpand => isExpandChatComposer || isExpandChatMessage;

  /// Indicates if speak chat is selected.
  bool isSpeakChatSelected = false;

  /// Indicates if speak chat message is selected.
  bool isSpeakChatMessageSelected = false;

  /// Returns true if either speak chat or speak chat message is selected.
  bool get isSpeakSelected => isSpeakChatSelected || isSpeakChatMessageSelected;

  /// The number of tones.
  final toneNumbers = 8;

  /// The text scale factor.
  int textScale = 1;

  /// The number of lines in the text input.
  int lineCount = 1;

  /// The width of the text field.
  double textFieldWidth = 0;

  @override
  void initState() {
    ToastUtils.init(context);
    textController.addListener(() => onTextChanged(textController.text));
    customToneController.addListener(
      () => onCustomTextChanged(customToneController.text),
    );
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      context.findRenderObject()?.visitChildren(visitor);
      // Also set it in post-frame callback to ensure it takes effect
      NavigationColorHelper.setDefaultNavigationBar();
    });
    focus.addListener(onFocusChange);
    customToneFocus.addListener(onCustomToneFocusChange);
    super.initState();
  }

  @override
  void dispose() {
    textController.removeListener(() => onTextChanged(textController.text));
    customToneController.removeListener(
      () => onCustomTextChanged(customToneController.text),
    );
    focus
      ..removeListener(onFocusChange)
      ..dispose();
    customToneFocus
      ..removeListener(onCustomToneFocusChange)
      ..dispose();

    isTyping = false;
    isCustomToneTyping = false;
    selectedToneId = null;
    selectedPersonaId = null;
    selectedToneIndex = null;
    selectedPersonaIndex = null;
    loadingToneIndex = null;
    loadingPersonaIndex = null;
    toneValue = null;
    personaValue = null;
    textController.dispose();
    customToneController.dispose();
    super.dispose();
  }

  void onFocusChange() {
    if (focus.hasFocus) {
      stopListening();
    }

    setState(() {
      hasFocus = focus.hasFocus;
    });
  }

  void unfocus() {
    if (mounted) {
      focus.unfocus();
      customToneFocus.unfocus();
    }
  }

  void showToast({required String message}) {
    ToastUtils.showToast(
      message: message,
      marginBottom: Dimens.lineHeight140,
    );
  }

  void onCustomToneFocusChange() {
    setState(() {
      hasCustomToneFocus = customToneFocus.hasFocus;
    });

    if (!hasCustomToneFocus) {
      resetCustomTone();
    }
  }

  void visitor(RenderObject child) {
    if (child is RenderEditable) {
      setState(() {
        // assign RenderEditable node to widget state
        // make sure you get the correct child, for me there is only one textfield for testing
        renderEditable = child;
      });
      return;
    }
    child.visitChildren(visitor);
  }

  void resetConversationData() {
    tempOutputId = promptOutputId;
    conversationId = null;
    promptOutputId = null;
  }

  void resetTextScale() {
    setState(() {
      textScale = 1;
    });
  }

  void reset() {
    resetTone();
    resetPersona();
    resetCustomTone();
    resetConversationData();
    resetTextScale();
  }

  void onTextChanged(String text) {
    finalText = text.trim();

    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != isTyping) {
      setTypingIndicator(shouldBeTyping);
    }

    if (!shouldBeTyping) {
      reset();
    }
    updateLineCount();
  }

  void updateLineCount() {
    final span = TextSpan(
      text: textController.text,
      style: AppTypography.bodyMedium.copyWith(
        fontSize: textScaleMaptoTextFontSize().sp,
      ),
    );

    final tp =
        TextPainter(
          text: span,
          textDirection: TextDirection.ltr,
        )..layout(
          maxWidth: textFieldWidth, // must match TextField width
        );

    final length = tp.computeLineMetrics().length;
    setState(() {
      lineCount = length == 0
          ? 0
          : length >= 4
          ? 5
          : length;
    });
  }

  void setTypingIndicator(bool shouldBeTyping) {
    setState(() {
      isTyping = shouldBeTyping;
    });
  }

  void onCustomTextChanged(String text) {
    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != isCustomToneTyping) {
      setState(() {
        isCustomToneTyping = shouldBeTyping;
      });
    }
  }

  Future<void> onDeletedTone(int index, String id) async {
    context.read<ChatBloc>().add(DeleteToneEvent(id: id));

    if (selectedToneId == id) {
      setState(resetTone);
    } else {
      debugPrint('Selected tone ID does not match deleted tone ID');
    }

    await Future.delayed(const Duration(milliseconds: 500));
    removeToneListOverlay();
  }

  Future<void> onSelectedTone(
    int index,
    String id,
    String value,
    int length,
  ) async {
    debugPrint('Selected tone: $value, ID: $id');

    setState(() {
      selectedToneIndex = index;
    });

    toneListOverlay?.markNeedsBuild();
    await Future.delayed(const Duration(milliseconds: 500));
    removeToneListOverlay();

    if (value == Strings.customToneKey) {
      if (length == toneNumbers) {
        onShowAddToneErrorDialog();
      } else {
        setState(() {
          showCustomTone = true;
          selectedToneIndex = null;
        });
        customToneFocus.requestFocus();
      }

      return;
    }

    setState(() {
      loadingToneIndex = index;
      toneValue = value;
      selectedToneId = id;
    });

    if (isCustomToneSelected) {
      setState(() {
        loadingToneIndex = null;
      });

      if (isCustomPersonaSelected) {
        setState(resetPersona);
      }
      return;
    }

    // Trigger API call immediately when tone is selected
    // persona will use default value 'Neutral' if not selected
    await onAddToneAndPersonaEvent();
  }

  Future<void> onSelectedPersona(int index, String id, String value) async {
    debugPrint('Selected persona: $value, ID: $id');

    setState(() {
      selectedPersonaIndex = index;
    });

    personaListOverlay?.markNeedsBuild();
    await Future.delayed(const Duration(milliseconds: 500));
    removePersonaListOverlay();

    setState(() {
      loadingPersonaIndex = index;
      personaValue = value;
      selectedPersonaId = id;
    });

    if (isCustomPersonaSelected) {
      setState(() {
        loadingPersonaIndex = null;
      });

      if (isCustomToneSelected) {
        setState(resetTone);
      }
      return;
    }

    // Trigger API call immediately when persona is selected
    // tone will use default value 'Neutral' if not selected
    await onAddToneAndPersonaEvent();
  }

  Future<void> onAddToneAndPersonaEvent({bool isRegenerated = false}) async {
    final message = textController.text.trim();

    // Validate message is not empty
    if (message.isEmpty) {
      showToast(message: 'Please enter a message');
      await Future.delayed(const Duration(milliseconds: 500));
      hideLoading();
      return;
    }

    // No need to validate tone and persona - they will use default values if not selected
    // Repository has default values: tone = 'Neutral', persona = 'Neutral'

    context.read<ChatBloc>().add(
      ToneAndPersonaEvent(
        input: message,
        message: isRegenerated ? outputMessage : message,
        tone: toneValue, // Can be null, will use default 'Neutral'
        persona: personaValue, // Can be null, will use default 'Neutral'
        conversationId: conversationId,
        outputId: isRegenerated ? promptOutputId : null,
        isRegenerated: isRegenerated,
      ),
    );
  }

  void hideLoading() {
    setState(() {
      loadingToneIndex = null;
      loadingPersonaIndex = null;
    });
  }

  void clearTextController() {
    setState(() {
      textController.clear();
      customToneController.clear();
    });
  }

  void resetOutputMessage() {
    setState(() {
      outputMessage = '';
    });
  }

  void removeExpandChat() {
    setState(() {
      isExpandChatComposer = false;
      isExpandChatMessage = false;
    });
  }

  void toggleExpandChatComposer() {
    setState(() {
      isExpandChatComposer = !isExpandChatComposer;
    });
  }

  void toggleExpandChatMessage() {
    setState(() {
      isExpandChatMessage = !isExpandChatMessage;
    });
  }

  void collapseContent() {
    if (isExpandChatComposer) {
      toggleExpandChatComposer();
    }
    if (isExpandChatMessage) {
      toggleExpandChatMessage();
    }
  }

  void onShowDeleteDialog(int index, String id) {
    context.showCommonDialog(
      title: context.language.titleDeleteDialog,
      description: context.language.contentDeleteDialog,
      buttonConfirm: context.language.delete,
      onCancel: resetTone,
      onConfirm: () => onDeletedTone(index, id),
    );
  }

  void onShowAddToneErrorDialog() {
    context.showCommonDialog(
      title: context.language.titleAddToneErrorDialog,
      description: context.language.contentAddToneErrorDialog,
      buttonCancel: context.language.close,
      iconCloseWidget: const SvgImageWidget(assetName: Assets.warning),
      isConfirm: false,
      onCancel: () => {},
    );
  }

  Future<void> onNewConversation() async {
    // Handle new conversation action
    resetTone();
    resetPersona();
    resetConversationData();
    clearTextController();
    resetOutputMessage();

    context.read<ChatBloc>().add(const DeleteChatMessageEvent());

    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      // Refresh list tones and personas
      context.read<ChatBloc>().add(RefreshTonesAndPersonasEvent());
    }
  }

  void onShowConversationDialog() {
    removeExpandChat();
    // Hanlde show dialog
    context.showCommonDialog(
      title: context.language.titleNewConversationDialog,
      description: context.language.contentConversationDialog,
      buttonCancel: context.language.resume,
      buttonConfirm: context.language.newConversation,
      iconCloseWidget: const SvgImageWidget(assetName: Assets.edit),
      onConfirm: onNewConversation,
    );
  }

  void resetTone() {
    selectedToneId = null;
    selectedToneIndex = null;
    loadingToneIndex = null;
    toneValue = null;
  }

  void resetPersona() {
    selectedPersonaId = null;
    selectedPersonaIndex = null;
    loadingPersonaIndex = null;
    personaValue = null;
  }

  void onAddTone() {
    final customText = customToneController.text.trim();
    if (customText.isNotEmpty) {
      context.read<ChatBloc>().add(AddToneEvent(value: customText));
      customToneFocus.unfocus();
    }
  }

  void resetCustomTone() {
    setState(() {
      customToneController.clear();
      showCustomTone = false;
    });
  }

  void handleCopy() {
    // Copy message
    Utils.copyToClipboard(text: outputMessage);

    // Show message success
    showToast(message: context.language.copied);
  }

  Future<void> handleShare() async {
    try {
      final result = await Utils.shareText(
        text: outputMessage,
        title: context.language.messageSelected,
      );
      if (mounted && result.status == ShareResultStatus.success) {
        showToast(message: context.language.shared);
      }
    } catch (e) {
      showToast(message: 'Error sharing text: $e');
    }
  }

  void updateLastTextRect(TextPosition textPosition) {
    if (renderEditable != null) {
      // Get local rect for caret at last text position
      final caretRect = Utils.getLocalRectForCaret(
        renderEditable!,
        textPosition,
      );

      setState(() {
        textFieldOffsetLeft = caretRect.left;
        textFieldOffsetTop = caretRect.top + Dimens.xxl;
      });
    }
  }

  /// This callback is invoked each time new recognition results are
  /// available after `listen` is called.
  Future<void> resultListener(SpeechRecognitionResult result) async {
    debugPrint(
      'Result listener final: ${result.finalResult}, words: ${result.recognizedWords}',
    );

    // Text speech recognition
    final recognized = result.recognizedWords.trim();

    if (hasVoiceText) {
      // Duplicate message
      finalText = finalText.replaceAll(interimText, recognized);
    } else {
      // Append message
      finalText = '$finalText $recognized';
    }

    // Update new interimText
    interimText = result.finalResult ? '' : recognized;

    if (result.finalResult) {
      soundLevelListener(0);
    }

    setState(() {
      textController.text = finalText;
      textController.selection = TextSelection.fromPosition(
        TextPosition(offset: textController.text.length),
      );
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    });

    // Update UI Voice Microphone
    updateLastTextRect(textController.selection.base);
  }

  Future<void> onGranted() async {
    await SpeechRecognitionUtils.startListening(
      onResult: resultListener,
      onSoundLevelChange: soundLevelListener,
    );
    isListening = true;
  }

  void onDenied() {
    if (!mounted) return;

    // Hanlde show dialog
    context.showCommonDialog(
      title: context.language.titleMicrophonePermissionDialog,
      description: context.language.contentMicrophonePermissionDialog,
      buttonCancel: context.language.allow,
      buttonConfirm: context.language.dontAllow,
      iconCloseWidget: const SvgImageWidget(assetName: Assets.mic),
      onCancel: PermissionUtils.openAppSettings,
    );
  }

  // This is called each time the users wants to start a new speech
  // recognition session
  Future<void> startListening() async {
    hideKeyboard();

    // Init speech recognition
    await SpeechRecognitionUtils.init(
      onGranted: onGranted,
      onDenied: onDenied,
      onStatus: handleSpeechStatus,
      onError: (_) => handleSpeechError(),
    );

    // Set last voice text to empty
    setState(() {
      interimText = '';
    });
  }

  Future<void> stopListening() async {
    isListening = false;
    await SpeechRecognitionUtils.stopListening();
    soundLevelListener(0);
  }

  void soundLevelListener(double level) {
    setState(() {
      soundLevel = level;
    });
  }

  Future<void> handleSpeechStatus(String status) async {
    if (status == 'done' && isListening) {
      await stopListening();
    }
  }

  Future<void> handleSpeechError() async {
    if (isListening) {
      await stopListening();
    }
  }

  void setChatMessage(ChatMessageEntity chatMessage) {
    setState(() {
      outputMessage = chatMessage.message;
      textController.text = textController.text.isNotEmpty
          ? textController.text
          : chatMessage.input ?? '';
      conversationId = chatMessage.conversationId;
      promptOutputId = chatMessage.outputId;
      tempOutputId = promptOutputId;
      isLike = chatMessage.isLike;
      isDisLike = chatMessage.isDisLike;
    });
  }

  void handleTextScale() {
    if (textScale > 0 && textScale < 5) {
      textScale++;
    } else {
      textScale = 1;
    }

    setState(() {});
  }

  double textScaleMaptoTextFontSize() {
    return Dimens.textFontSize15 +
        ((textScale > 0 && textScale < 5) ? (textScale - 1) * 2.0 : 8.0);
  }

  String mapAssetTextFontSize() {
    switch (textScale) {
      case 1:
        return Assets.textScale1;
      case 2:
        return Assets.textScale2;
      case 3:
        return Assets.textScale3;
      case 4:
        return Assets.textScale4;
      default:
        return Assets.textScale5;
    }
  }

  String mapAssetTextFontSizeSelected() {
    switch (textScale) {
      case 1:
        return Assets.textScale1Selected;
      case 2:
        return Assets.textScale2Selected;
      case 3:
        return Assets.textScale3Selected;
      case 4:
        return Assets.textScale4Selected;
      default:
        return Assets.textScale5Selected;
    }
  }

  void onRegenerated() {
    onAddToneAndPersonaEvent(isRegenerated: true);
  }

  void onNext() {
    if (conversationId == null || promptOutputId == null) {
      return;
    }

    context.read<ChatBloc>().add(
      AddNextMessageEvent(
        message: textController.text.trim(),
        conversationId: conversationId!,
        promptOutputId: promptOutputId!,
      ),
    );
  }

  void onBack() {
    if (conversationId == null || promptOutputId == null) {
      return;
    }

    context.read<ChatBloc>().add(
      AddPreviousMessageEvent(
        message: textController.text.trim(),
        conversationId: conversationId!,
        promptOutputId: promptOutputId!,
      ),
    );
  }

  Future<void> onSpeakChat(String text) async {
    setState(() {
      isSpeakChatSelected = true;
      isSpeakChatMessageSelected = false;
    });

    await ttsService.stop();
    await ttsService.speak(
      text.trim(),
      onCompleted: () {
        setState(() {
          isSpeakChatSelected = false;
        });
      },
    );
  }

  Future<void> onSpeakChatMessage(String text) async {
    setState(() {
      isSpeakChatMessageSelected = true;
      isSpeakChatSelected = false;
    });

    await ttsService.stop();
    await ttsService.speak(
      text.trim(),
      onCompleted: () {
        setState(() {
          isSpeakChatMessageSelected = false;
        });
      },
    );
  }

  void onStop() {
    setState(() {
      isSpeakChatMessageSelected = false;
      isSpeakChatSelected = false;
    });
    ttsService.stop();
  }

  void onFeedback() {
    unfocus();

    FeedbackBottomSheet.show(
      context,
      onSubmit: (additionalFeedback, reasons) {
        setState(() {
          isDisLike = true;
        });

        final outputId = promptOutputId ?? tempOutputId;

        if (outputId != null) {
          context.read<ChatBloc>().add(
            DisLikeFeedbackEvent(
              outputId: outputId,
              additionalFeedback: additionalFeedback,
              reasons: reasons,
            ),
          );
        }
      },
    ).then((_) => unfocus());
  }

  void onLike() {
    setState(() {
      isLike = true;
    });

    final outputId = promptOutputId ?? tempOutputId;
    if (outputId != null) {
      context.read<ChatBloc>().add(LikeFeedbackEvent(outputId: outputId));
    }
  }

  void hideKeyboard() {
    DeviceUtils.hideKeyboard(context);
  }

  Widget loadingIndicator() {
    return isRegenerated
        ? Container(
            margin: EdgeInsets.only(
              bottom: Dimens.lineHeight100.h,
            ),
            child: const LoadingDots(
              color: AppColors.greenColor,
              size: Dimens.lineHeight10,
            ),
          )
        : const Offstage();
  }

  // Build the list tones overlay
  void showToneListOverlay(List<ToneEntity> toneList) {
    setState(() {
      selectedToneIndex = null;
    });

    final choices = [
      ToneModel(
        id: 0,
        uuid: const Uuid().v4(),
        title: Strings.customTonePersonaKey,
        value: Strings.customToneKey,
      ),
      ...List<ToneModel>.from(toneList).reversed,
    ];

    toneListOverlay = ListOverlay(
      globalKey: toneKey,
      choices: choices,
      selectedIndexGetter: () => selectedToneIndex,
      onDissMiss: removeToneListOverlay,
      onSelected: (selectedIndex) {
        onSelectedTone(
          selectedIndex,
          choices[selectedIndex].uuid,
          choices[selectedIndex].value,
          choices.length - 1,
        );
      },
      onDeleted: (selectedIndex) {
        onShowDeleteDialog(selectedIndex, choices[selectedIndex].uuid);
      },
    );

    Overlay.of(context).insert(toneListOverlay!);
  }

  void removeToneListOverlay() {
    toneListOverlay?.remove();
    toneListOverlay = null;
  }

  // Build the list persona overlay
  void showPersonaListOverlay(List<PersonaEntity> personaList) {
    setState(() {
      selectedPersonaIndex = null;
    });

    final choices = List<PersonaModel>.from(personaList.reversed);

    personaListOverlay = ListOverlay(
      globalKey: personaKey,
      choices: choices,
      isTone: false,
      selectedIndexGetter: () => selectedPersonaIndex,
      onDissMiss: removePersonaListOverlay,
      onSelected: (selectedIndex) {
        onSelectedPersona(
          selectedIndex,
          choices[selectedIndex].uuid,
          choices[selectedIndex].value,
        );
      },
    );

    Overlay.of(context).insert(personaListOverlay!);
  }

  void removePersonaListOverlay() {
    personaListOverlay?.remove();
    personaListOverlay = null;
  }
}
