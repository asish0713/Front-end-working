import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/mixins/side_menu_mixin.dart';
import 'package:sona_mobile/core/presentation/widgets/add_custom_textfield_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/animated_side_menu_wrapper.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/core/utils/navigation_color_helper.dart';
import 'package:sona_mobile/core/utils/permission_utils.dart';
import 'package:sona_mobile/core/utils/speech_recognition_utils.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';
import 'package:sona_mobile/core/utils/utils.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/action_tools_widget.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/bottom_widget.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/chat_composer.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/chat_widget.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/copy_share_menu_widget.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/delete_chip_widget.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/tone_persona_widget.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:uuid/uuid.dart';

/// A page for displaying and interacting with chat functionalities.
class ChatPage extends BasePage {
  /// Creates a [ChatPage].
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _ChatPageContent();
  }
}

/// The content of the [ChatPage].
class _ChatPageContent extends StatefulWidget {
  /// Creates a [_ChatPageContent].
  const _ChatPageContent();

  @override
  State<_ChatPageContent> createState() => _ChatPageContentState();
}

/// The state for [_ChatPageContent].
class _ChatPageContentState extends State<_ChatPageContent> with SideMenuMixin {
  /// Focus node for the text input.
  final FocusNode _focus = FocusNode();

  /// Controller for the main text input.
  final _textController = TextEditingController(text: '');

  /// Controller for the custom tone/persona text input.
  final _customTonPersonaController = TextEditingController(text: '');

  /// Global key for the bottom widget.
  final GlobalKey<BottomWidgetState> _bottomWidgetKey = GlobalKey();

  /// Text confirmed by user (typed or spoken).
  String finalText = '';

  /// Live voice preview.
  String interimText = '';

  /// Current sound level for speech recognition.
  double soundLevel = 0;

  /// Indicates if speech recognition is currently listening.
  bool _isListening = false;

  /// Returns true if there is voice text available.
  bool get hasVoiceText =>
      interimText.isNotEmpty && finalText.contains(interimText);

  /// Indicates if the user is typing in the main input.
  bool _isTyping = false;

  /// Indicates if the user is typing in the custom tone/persona input.
  bool _isCustomTonePersonaTyping = false;

  /// Indicates if the copy/share menu is shown.
  bool _showMenu = false;

  /// Global key for the currently selected chip.
  GlobalKey? _chipKey;

  /// Top offset for the chip.
  double _offsetTop = 0.0;

  /// ID of the selected tone.
  int? _selectedToneId;

  /// ID of the selected persona.
  int? _selectedPersonaId;

  /// ID of the deleted tone.
  int? _deletedToneId;

  /// Index of the deleted tone.
  int? _deletedToneIndex;

  /// ID of the deleted persona.
  int? _deletedPersonaId;

  /// Index of the deleted persona.
  int? _deletedPersonaIndex;

  /// Returns true if a tone is marked for deletion.
  bool get isDeletedTone => _deletedToneId != null && _deletedToneIndex != null;

  /// Index of the selected tone.
  int? _selectedToneIndex;

  /// Index of the selected persona.
  int? _selectedPersonaIndex;

  /// Index of the loading tone.
  int? _loadingToneIndex;

  /// Index of the loading persona.
  int? _loadingPersonaIndex;

  /// Value of the selected tone.
  String? _toneValue;

  /// Value of the selected persona.
  String? _personaValue;

  /// Returns true if either a tone or a persona is selected.
  bool get hasTonePersona => _toneValue != null || _personaValue != null;

  /// Indicates if a custom tone is selected.
  bool _isRegenerated = false;

  /// Returns true if a custom tone is selected.
  bool get isCustomToneSelected => _toneValue == Strings.customToneKey;

  /// Returns true if a custom persona is selected.
  bool get isCustomPersonaSelected => _personaValue == Strings.customPersonaKey;

  /// Render object for the editable text field.
  RenderEditable? renderEditable;

  /// Left offset of the text field.
  double? textFieldOffsetLeft;

  /// Top offset of the text field.
  double? textFieldOffsetTop;

  /// Returns true if voice-to-text is active.
  bool get isVoiceToText =>
      SpeechRecognitionUtils.isListening &&
      textFieldOffsetLeft != null &&
      textFieldOffsetTop != null;

  @override
  void initState() {
    super.initState();
    ToastUtils.init(context);
    _textController.addListener(() => _onTextChanged(_textController.text));
    _customTonPersonaController.addListener(
      () => _onCustomTextChanged(_customTonPersonaController.text),
    );
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      context.findRenderObject()?.visitChildren(_visitor);
      // Also set it in post-frame callback to ensure it takes effect
      NavigationColorHelper.setDefaultNavigationBar();
    });
    _focus.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _textController.removeListener(() => _onTextChanged(_textController.text));
    _customTonPersonaController.removeListener(
      () => _onCustomTextChanged(_customTonPersonaController.text),
    );
    _focus.removeListener(_onFocusChange);
    _focus.dispose();

    _isTyping = false;
    _isCustomTonePersonaTyping = false;
    _showMenu = false;
    _selectedToneId = null;
    _selectedPersonaId = null;
    _deletedToneId = null;
    _deletedPersonaId = null;
    _selectedToneIndex = null;
    _selectedPersonaIndex = null;
    _loadingToneIndex = null;
    _loadingPersonaIndex = null;
    _toneValue = null;
    _personaValue = null;
    _textController.dispose();
    _customTonPersonaController.dispose();
    _chipKey = null;
    _offsetTop = 0.0;
    _resetTonePersona();
    super.dispose();
  }

  void _onFocusChange() {
    debugPrint("Focus: ${_focus.hasFocus.toString()}");
    if (_focus.hasFocus) {
      _toggleMenu(show: false);
      _cancelDeleteChip();
      stopListening();
    }
  }

  void _visitor(RenderObject child) {
    if (child is RenderEditable) {
      setState(() {
        // assign RenderEditable node to widget state
        // make sure you get the correct child, for me there is only one textfield for testing
        renderEditable = child;
      });
      return;
    }
    child.visitChildren(_visitor);
  }

  void _toggleMenu({bool? show}) {
    setState(() {
      _showMenu = show ?? !_showMenu;
    });

    if (_showMenu) {
      DeviceUtils.hideKeyboard(context);
    }
  }

  void _reset() {
    _resetTone();
    _resetPersona();
    _resetCustomTonePersona();
  }

  void _onTextChanged(String text) {
    finalText = text.trim();

    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != _isTyping) {
      _setTypingIndicator(shouldBeTyping);
    }

    if (!shouldBeTyping) {
      _reset();
    }

    final currentState = context.read<ChatBloc>().state;
    String? textMessage = currentState.message?.message;
    if (textMessage != null && textMessage.trim() != text.trim()) {
      context.read<ChatBloc>().add(ClearChatMessagesEvent());
    }
  }

  void _setTypingIndicator(bool isTyping) {
    setState(() {
      _isTyping = isTyping;
    });
  }

  void _onCustomTextChanged(String text) {
    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != _isCustomTonePersonaTyping) {
      setState(() {
        _isCustomTonePersonaTyping = shouldBeTyping;
      });
    }
  }

  void _onLongPressTone(
    GlobalKey globalKey,
    int index,
    int id,
    double offetTop,
  ) {
    setState(() {
      _chipKey = globalKey;
      _offsetTop = offetTop;
    });
    _deletedToneId = id;
    _deletedToneIndex = index;
    _deletedPersonaId = null;
    _deletedPersonaIndex = null;

    DeviceUtils.hideKeyboard(context);
    _toggleMenu(show: false);
  }

  void _onLongPressPersona(
    GlobalKey globalKey,
    int index,
    int id,
    double offetTop,
  ) {
    setState(() {
      _chipKey = globalKey;
      _offsetTop = offetTop;
    });
    _deletedPersonaId = id;
    _deletedPersonaIndex = index;
    _deletedToneId = null;
    _deletedToneIndex = null;

    DeviceUtils.hideKeyboard(context);
    _toggleMenu(show: false);
  }

  Future<void> _onSelectedTone(int index, int id, String value) async {
    debugPrint('Selected tone: $value, ID: $id');

    setState(() {
      _selectedToneIndex = index;
      _loadingToneIndex = index;
      _toneValue = value;
      _selectedToneId = id;
    });

    _customTonPersonaController.clear();

    if (isCustomToneSelected) {
      setState(() {
        _loadingToneIndex = null;
      });

      if (isCustomPersonaSelected) {
        setState(() {
          _resetPersona();
        });
      }
      return;
    }

    // Trigger API call immediately when tone is selected
    // persona will use default value 'Neutral' if not selected
    _onAddToneAndPersonaEvent();
  }

  void _onSelectedPersona(int index, int id, String value) {
    debugPrint('Selected persona: $value, ID: $id');

    setState(() {
      _selectedPersonaIndex = index;
      _loadingPersonaIndex = index;
      _personaValue = value;
      _selectedPersonaId = id;
    });

    _customTonPersonaController.clear();

    if (isCustomPersonaSelected) {
      setState(() {
        _loadingPersonaIndex = null;
      });

      if (isCustomToneSelected) {
        setState(() {
          _resetTone();
        });
      }
      return;
    }

    // Trigger API call immediately when persona is selected
    // tone will use default value 'Neutral' if not selected
    _onAddToneAndPersonaEvent();
  }

  void _onAddToneAndPersonaEvent({bool isRegenerated = false}) {
    final message = _textController.text.trim();

    // Validate message is not empty
    if (message.isEmpty) {
      ToastUtils.showToast(message: 'Please enter a message');
      return;
    }

    // No need to validate tone and persona - they will use default values if not selected
    // Repository has default values: tone = 'Neutral', persona = 'Neutral'

    context.read<ChatBloc>().add(
      ToneAndPersonaEvent(
        input: message,
        message: message,
        tone: _toneValue, // Can be null, will use default 'Neutral'
        persona: _personaValue, // Can be null, will use default 'Neutral'
        isRegenerated: isRegenerated,
      ),
    );
  }

  // A simple function to simulate deleting a chip
  void _deleteChip() {
    // You could add a Snackbar or other feedback here
    if (isDeletedTone) {
      // BlocProvider.of<ChatBloc>(
      //   context,
      // ).add(DeleteToneEvent(id: _deletedToneIndex!));

      if (_selectedToneId == _deletedToneId) {
        setState(() {
          _resetTone();
        });
      }
    }
    if (_deletedPersonaId != null && _deletedPersonaIndex != null) {
      BlocProvider.of<ChatBloc>(
        context,
      ).add(DeletePersonaEvent(id: _deletedPersonaIndex!));

      if (_selectedPersonaId == _deletedPersonaId) {
        setState(() {
          _resetPersona();
        });
      }
    }

    Future.delayed(const Duration(milliseconds: 200), () {
      _cancelDeleteChip();
    });
  }

  void _closeTooltip() {
    setState(() {
      _chipKey = null;
      _offsetTop = 0.0;
    });
  }

  void _cancelDeleteChip() {
    _closeTooltip();
    _resetTonePersona();
  }

  void _resetTonePersona() {
    _deletedToneId = null;
    _deletedToneIndex = null;
    _deletedPersonaId = null;
    _deletedPersonaIndex = null;
  }

  void _onShowDeleteDialog() {
    context.showCommonDialog(
      title: isDeletedTone
          ? L10n.of(context)!.titleDeleteDialog
          : L10n.of(context)!.titleDeletePersonaDialog,
      description: isDeletedTone
          ? L10n.of(context)!.contentDeleteDialog
          : L10n.of(context)!.contentDeletePersonaDialog,
      buttonConfirm: L10n.of(context)!.delete,
      onCancel: () {
        _cancelDeleteChip();
      },
      onConfirm: () {
        _deleteChip();
      },
    );
  }

  void _onShowConversationDialog() {
    _toggleMenu(show: false);

    // Hanlde show dialog
    context.showCommonDialog(
      title: L10n.of(context)!.titleNewConversationDialog,
      description: L10n.of(context)!.contentConversationDialog,
      buttonCancel: L10n.of(context)!.resume,
      buttonConfirm: L10n.of(context)!.newConversation,
      iconCloseWidget: SvgImageWidget(assetName: Assets.edit),
      onConfirm: () async {
        // Handle new conversation action
        _resetTone();
        _resetPersona();
        _onCloseCopyAndShare();
        _textController.clear();
        _customTonPersonaController.clear();

        // Refresh list tones and personas
        context.read<ChatBloc>().add(RefreshTonesAndPersonasEvent());

        await Future.delayed(const Duration(milliseconds: 500));

        if (!mounted) return;
        context.read<ChatBloc>().add(ClearChatMessagesEvent());
      },
    );
  }

  void _resetTone() {
    _selectedToneId = null;
    _selectedToneIndex = null;
    _loadingToneIndex = null;
    _toneValue = null;
  }

  void _resetPersona() {
    _selectedPersonaId = null;
    _selectedPersonaIndex = null;
    _loadingPersonaIndex = null;
    _personaValue = null;
  }

  void _onAddTonePersona() {
    final customText = _customTonPersonaController.text.trim();
    if (customText.isNotEmpty) {
      final ChatBloc chatBloc = BlocProvider.of<ChatBloc>(context);
      if (_toneValue == Strings.customToneKey) {
        chatBloc.add(AddToneEvent(value: customText));
      } else if (_personaValue == Strings.customPersonaKey) {
        chatBloc.add(AddPersonaEvent(value: customText));
      }

      Future.delayed(const Duration(milliseconds: 200), () {
        _resetCustomTonePersona();
      });
    }
  }

  void _resetCustomTonePersona() {
    _cancelDeleteChip();
    _customTonPersonaController.clear();

    setState(() {
      _isCustomTonePersonaTyping = false;
    });
  }

  void _onCloseCopyAndShare() {
    // Reset data
    _bottomWidgetKey.currentState?.resetData();
  }

  void _onCopy() {
    _toggleMenu();

    // Handle copy action
    _bottomWidgetKey.currentState?.handleCopy();
  }

  void _onShare() {
    _toggleMenu();

    // Handle share action
    _bottomWidgetKey.currentState?.handleShare();
  }

  void _updateLastTonePersona(
    List<ToneEntity> tones,
    List<PersonaEntity> personas,
  ) {
    if (isCustomToneSelected) {
      final lastTone = tones.last;
      setState(() {
        _selectedToneId = lastTone.id;
        _selectedToneIndex = tones.length - 1;
        _loadingToneIndex = null;
        _toneValue = lastTone.value;
      });
    } else if (isCustomPersonaSelected) {
      final lastPersona = personas.last;
      setState(() {
        _selectedPersonaId = lastPersona.id;
        _selectedPersonaIndex = personas.length - 1;
        _loadingPersonaIndex = null;
        _personaValue = lastPersona.value;
      });
    }
  }

  void updateLastTextRect(TextPosition textPosition) {
    if (renderEditable != null) {
      // Get local rect for caret at last text position
      final Rect caretRect = Utils.getLocalRectForCaret(
        renderEditable!,
        textPosition,
      );

      setState(() {
        textFieldOffsetLeft = caretRect.left;
        textFieldOffsetTop = caretRect.top + Dimens.xxxl;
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
      soundLevelListener(0.0);
    }

    setState(() {
      _textController.text = finalText;
      _textController.selection = TextSelection.fromPosition(
        TextPosition(offset: _textController.text.length),
      );
    });

    // Update UI Voice Microphone
    updateLastTextRect(_textController.selection.base);
  }

  Future<void> onGranted() async {
    await SpeechRecognitionUtils.startListening(
      onResult: resultListener,
      onSoundLevelChange: soundLevelListener,
    );
    _isListening = true;
  }

  void onDenied() {
    if (!mounted) return;

    // Hanlde show dialog
    context.showCommonDialog(
      title: L10n.of(context)!.titleMicrophonePermissionDialog,
      description: L10n.of(context)!.contentMicrophonePermissionDialog,
      buttonCancel: L10n.of(context)!.allow,
      buttonConfirm: L10n.of(context)!.dontAllow,
      iconCloseWidget: SvgImageWidget(assetName: Assets.mic),
      onCancel: () => PermissionUtils.openAppSettings(),
    );
  }

  // This is called each time the users wants to start a new speech
  // recognition session
  Future<void> startListening() async {
    // Hide keyboard
    DeviceUtils.hideKeyboard(context);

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
    _isListening = false;
    await SpeechRecognitionUtils.stopListening();
    soundLevelListener(0.0);
  }

  void soundLevelListener(double level) {
    setState(() {
      soundLevel = level;
    });
  }

  Future<void> handleSpeechStatus(String status) async {
    if (status == 'done' && _isListening) {
      await stopListening();
    }
  }

  Future<void> handleSpeechError() async {
    if (_isListening) {
      await stopListening();
    }
  }

  void onProofread() {
    final message = _textController.text.trim();

    // Validate message is not empty
    if (message.isEmpty) {
      ToastUtils.showToast(message: 'Please enter a message to proofread');
      return;
    }

    context.read<ChatBloc>().add(ProofreadEvent(message: message));
  }

  void onRegenerated() {
    _onAddToneAndPersonaEvent(isRegenerated: true);
  }

  void onNext() {
    // context.read<ChatBloc>().add(AddNextMessageEvent());
  }

  void onBack() {
    // context.read<ChatBloc>().add(AddPreviousMessageEvent());
  }

  @override
  void onDismiss() {
    super.onDismiss();
    DeviceUtils.hideKeyboard(context);
    _toggleMenu(show: false);
    _cancelDeleteChip();
  }

  @override
  void toggleSideMenu({bool? newMessage}) {
    super.toggleSideMenu();
    if (isMenuOpen) {
      DeviceUtils.hideKeyboard(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSideMenuWrapper(
      isMenuOpen: isMenuOpen,
      onToggleMenu: (v) => toggleSideMenu(newMessage: v),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onDismiss,
        child: ChatWidget(
          leading: IconButton(
            icon: createMenuIcon(),
            onPressed: toggleSideMenu,
          ),
          actions: [
            IconButton(
              icon: SvgImageWidget(
                assetName: _isTyping ? Assets.edit : Assets.editInActive,
              ),
              onPressed: _isTyping ? _onShowConversationDialog : null,
            ),
          ],
          body: Stack(
            alignment: Alignment.center,
            children: [_body(), ...overlayWidget()],
          ),
        ),
      ),
    );
  }

  Widget _body() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        renderChat(),
        SizedBox(height: Dimens.verticalPadding.w),
        tonePersonaWidget(),
        SizedBox(height: Dimens.lg.w),
        renderBottom(),
      ],
    );
  }

  Widget renderChat() {
    return Container(
      height: Dimens.chatInputHeight.h,
      decoration: BoxDecoration(
        color: AppColors.inputColor,
        borderRadius: BorderRadius.circular(Dimens.borderRadius14),
      ),
      child: Stack(
        children: [
          renderChatComposer(),
          renderChatActionToolsWidget(),
          if (isCustomPersonaSelected || isCustomToneSelected)
            Positioned(
              bottom: Dimens.xl.w,
              left: 0,
              right: 0,
              child: AddCustomTextFieldWidget(
                textController: _customTonPersonaController,
                hintText: isCustomToneSelected
                    ? L10n.of(context)!.addTone
                    : L10n.of(context)!.addPersona,
                onChanged: _onCustomTextChanged,
                onAddCustom: _isCustomTonePersonaTyping
                    ? _onAddTonePersona
                    : () {},
              ),
            ),
        ],
      ),
    );
  }

  Widget renderChatComposer() {
    return Stack(
      children: [
        ChatComposer(
          textController: _textController,
          focusNode: _focus,
          onTextChanged: _onTextChanged,
        ),
        if (isVoiceToText)
          Positioned(
            left: textFieldOffsetLeft,
            top: textFieldOffsetTop,
            child: SvgImageWidget(assetName: Assets.voice),
          ),
      ],
    );
  }

  Widget renderChatActionToolsWidget() {
    return Positioned(
      bottom: 2,
      left: 0,
      right: 0,
      child: Column(
        children: [
          BlocBuilder<ChatBloc, ChatState>(
            builder: (context, ChatState state) {
              return ActionToolsWidget(
                isVoice: SpeechRecognitionUtils.isListening,
                isActive: _isTyping,
                level: soundLevel,
                onProofread: _isTyping ? onProofread : null,
                onRegenerated: hasTonePersona ? onRegenerated : null,
                onBack: state.previousMessage != null ? onBack : null,
                onNext: state.nextMessage != null ? onNext : null,
                onMic: SpeechRecognitionUtils.isListening
                    ? stopListening
                    : startListening,
              );
            },
          ),
          SizedBox(height: Dimens.xl.w),
        ],
      ),
    );
  }

  List<Widget> overlayWidget() {
    return [
      _buildDeleteOverlay(),
      if (_showMenu)
        Positioned(
          right: 0,
          bottom: Dimens.bottonHeight,
          child: CopyShareMenuWidget(onCopy: _onCopy, onShare: _onShare),
        ),
      if (_isRegenerated) LoadingDots(color: Colors.blue),
    ];
  }

  // Build the delete button overlay
  Widget _buildDeleteOverlay() {
    final RenderBox? renderBox = Utils.getRenderBox(_chipKey);

    if (renderBox != null) {
      // Get the position of the chip relative to the screen
      final offset = renderBox.localToGlobal(Offset.zero);

      return Positioned(
        left: offset.dx + (renderBox.size.width / 2) - Dimens.xxxxll,
        top: (offset.dy / 1.5) + _offsetTop + Dimens.lg,

        child: DeleteChipWidget(
          onTapOutside: (_) => _closeTooltip(),
          onTapInside: (_) => _onShowDeleteDialog(),
          onCancel: _cancelDeleteChip,
        ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget tonePersonaWidget() {
    return BlocConsumer<ChatBloc, ChatState>(
      listener: (BuildContext context, ChatState state) {
        _updateLastTonePersona(state.tones, state.personas);
        if (state.errorMessage != null) {
          ToastUtils.showToast(message: state.errorMessage!);
        }
        if (state.message != null) {
          setState(() {
            _textController.text = state.message!.message;
          });
        }
        if (!state.isLoading) {
          setState(() {
            _loadingToneIndex = null;
            _loadingPersonaIndex = null;
          });
        }
        setState(() {
          _isRegenerated = state.isRegenerated;
        });
      },
      builder: (context, state) {
        return Column(
          children: [
            ToneAndPersonaWidget(
              isVisible: _isTyping,
              choices: [
                ...List<ToneModel>.from(state.tones),
                ToneModel(
                  id: 0,
                  uuid: const Uuid().v4(),
                  title: Strings.customTonePersonaKey,
                  value: Strings.customToneKey,
                ),
              ],
              selectedIndex: _selectedToneIndex,
              loadingIndex: _loadingToneIndex,
              onLongPress: (chipKey, index, id) =>
                  _onLongPressTone(chipKey, index, id, Dimens.lg),
              onSelected: _onSelectedTone,
            ),
            SizedBox(height: Dimens.verticalPadding.w),
            ToneAndPersonaWidget(
              height: Dimens.shapeHeight1,
              isVisible: _isTyping,
              choices: [...List<PersonaModel>.from(state.personas)],
              selectedIndex: _selectedPersonaIndex,
              loadingIndex: _loadingPersonaIndex,
              onLongPress: (chipKey, index, id) =>
                  _onLongPressPersona(chipKey, index, id, Dimens.xxxl),
              onSelected: _onSelectedPersona,
              fontSize: Dimens.textFontSize15,
              padding: Dimens.xxxl,
            ),
          ],
        );
      },
    );
  }

  Widget renderBottom() {
    return BottomWidget(
      key: _bottomWidgetKey,
      text: _textController.text,
      isClose: SpeechRecognitionUtils.isListening,
      onCopyAndShare: _isTyping ? _toggleMenu : null,
      onAnimated: SpeechRecognitionUtils.isListening ? stopListening : null,
    );
  }
}