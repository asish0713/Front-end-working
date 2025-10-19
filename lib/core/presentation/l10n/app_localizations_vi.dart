// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class L10nVi extends L10n {
  L10nVi([String locale = 'vi']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get login => 'Login';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get emailCannotBeEmpty => 'Email cannot be empty';

  @override
  String get passwordCannotBeEmpty => 'Password cannot be empty';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get logout => 'Logout';

  @override
  String get anErrorOccurred => 'An error occurred';

  @override
  String get hinText => 'Type, speak, or paste';

  @override
  String get hint => 'Tap ';

  @override
  String get hint1 => 'to ';

  @override
  String get hint2 => 'type, speak, ';

  @override
  String get hint3 => 'or ';

  @override
  String get hint4 => 'paste. ';

  @override
  String get hint5 =>
      'Give\nSona context, or objective, to help land\nyour intent.';

  @override
  String get hint6 =>
      'Give Sona context, or objective, to help land your intent.';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get titleDeleteDialog => 'Delete Tone?';

  @override
  String get contentDeleteDialog => 'Tone will be removed';

  @override
  String get titleDeletePersonaDialog => 'Delete Persona?';

  @override
  String get contentDeletePersonaDialog => 'Persona will be removed';

  @override
  String get titleDeleteItemDialog => 'Delete Item';

  @override
  String contentDeleteItemDialog(Object itemTitle) {
    return 'Are you sure you want to delete \"$itemTitle\"?';
  }

  @override
  String get titleDeleteTraitDialog => 'Delete Trait';

  @override
  String contentDeleteTraitDialog(Object traitName) {
    return 'Are you sure you want to delete this trait \"$traitName\"?';
  }

  @override
  String get noItemsAvailable => 'No items available';

  @override
  String get add => 'Add';

  @override
  String get createPersona => 'Create Persona';

  @override
  String get namePersona => 'Name Persona';

  @override
  String get namePersonaTitle => 'Name your persona';

  @override
  String get namePersonaSubtitle =>
      'This will be the name displayed in your dashboard';

  @override
  String get selectCategoryTitle => 'Select a category';

  @override
  String get selectCategorySubtitle =>
      'Choose the best category for your persona';

  @override
  String get continueButton => 'Continue';

  @override
  String get createPersonaButton => 'Create Persona';

  @override
  String get personaNameRequired => 'Please enter a persona name';

  @override
  String personaNameTooShort(int minLength) {
    return 'Persona name must be at least $minLength character';
  }

  @override
  String personaNameTooLong(int maxLength) {
    return 'Persona name must be less than $maxLength characters';
  }

  @override
  String toneCount(Object count) {
    return '$count of 8 tones added';
  }

  @override
  String personaCount(Object count) {
    return '$count of 8 personas added';
  }

  @override
  String get titleAddToneErrorDialog => '8 of 8 Tones Added';

  @override
  String get contentAddToneErrorDialog =>
      'Delete current tones before adding new ones';

  @override
  String get close => 'Close';

  @override
  String get closeDrafting => 'Close Drafting';

  @override
  String get addTone => 'Add custom tone...';

  @override
  String get addPersona => 'Add custom persona';

  @override
  String get copy => 'Copy/Paste';

  @override
  String get share => 'Share';

  @override
  String get copied => 'Copied to Clipboard';

  @override
  String get shared => 'Message Shared';

  @override
  String get titleNewConversationDialog => 'New Conversation';

  @override
  String get contentConversationDialog =>
      'This will delete your current session';

  @override
  String get resume => 'Resume';

  @override
  String get newConversation => 'New Conversation';

  @override
  String get messageSelected => '1 Message Selected';

  @override
  String get titleMicrophonePermissionDialog => 'Allow Sona\n To Record Audio';

  @override
  String get contentMicrophonePermissionDialog =>
      'Sona needs the microphone to hear\n your voice commands.';

  @override
  String get allow => 'Allow';

  @override
  String get dontAllow => 'Don’t Allow';

  @override
  String get getStarted => 'Get Started';

  @override
  String get talkSone => 'Talk with Sona.';

  @override
  String get talkSoneHelp =>
      'Sona helps your voice adapt, without\nlosing what makes it yours.';

  @override
  String get google => 'Continue with Google';

  @override
  String get apple => 'Continue with Apple';

  @override
  String get linkedin => 'Continue with LinkedIn';

  @override
  String get policyAgree =>
      'By signing up for and using Sona, you agree to our';

  @override
  String get and => 'and';

  @override
  String get terms => 'Terms of Service';

  @override
  String get policy => 'Privacy Policy';

  @override
  String get trialAllPlans => 'View All Plans';

  @override
  String get trialPayment => 'Free for 14 Days\nof Pro';

  @override
  String get trialPaymentContent =>
      'Enjoy unlimited messages, custom\npersona builder, and xxx. Cancel anytime.';

  @override
  String get trialPolicy =>
      'Premium individual only. For 14 days, then \$20 per month\nafter. Offer only available if you haven’t previously tried Sona.';

  @override
  String get trialLearnMore => 'Learn more →';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get personalityTraitsChartContent =>
      'is likely to be peaceful and cooperative when working closely with others. They may tend to enjoy checking in regularly with their friends and colleagues, often asking mindful, personal questions.';

  @override
  String get personalityTraitsTitle => 'Personality Traits';

  @override
  String get personalityTraitsSubtitle =>
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit,\nsed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua.';

  @override
  String get personalityTraitsAdd => 'Add Traits';

  @override
  String get personalityTraitsEdit => 'Edit Traits';

  @override
  String get personalityTraitAdd => 'Add Trait';

  @override
  String get personalityTraitHintText => 'Custom trait...';

  @override
  String get personalityTraitText =>
      'Sona will add the opposite of this trait to your slide selector in order to determine the strength of this trait in your personality.';

  @override
  String get personalityTraitsThisMe => 'This Is me';

  @override
  String get roleListTitle => 'What roles do you play?';

  @override
  String get roleListSubtitle => 'Select all that apply';

  @override
  String get traitListTitle =>
      'Do these traits define how you would like to come across to others?';

  @override
  String get traitListSubtitle => 'Tap to unselect traits that don’t apply';

  @override
  String get isThis => 'Is this  ';

  @override
  String get addRole => 'Add custom role...';

  @override
  String get addTrait => 'Add custom trait...';

  @override
  String get communicate => 'Where do you most communicate?';

  @override
  String get communicateSubTitle => 'Pick up to three channels';

  @override
  String get heySona => 'Standard, “Hey Sona”';

  @override
  String get createCustom => 'Create Custom';

  @override
  String get voiceSetupTitle => 'Voice Setup &\nWakeup Call';

  @override
  String get voiceSetupSubTitle =>
      'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. ';

  @override
  String get voiceAvatar => 'Your Voice Avatar';

  @override
  String get voiceAvatarTitle =>
      'Choose the voice you want to hear from Sona. Pick from the Sona personas or try a familiar voice, from The Rockto David Attenborough.';

  @override
  String get voiceAvatarSubtitle =>
      'You’ll hear this voice when Sona speaks to you., and switch it at anytime.';

  @override
  String get voiceAvatarAction => 'Select Sona’s Voice';

  @override
  String get sonaReady => 'Sona is Ready.';

  @override
  String get sonaReadyTitle =>
      'Sona will listen for “Hey The Rock” at the beginning of your request.';

  @override
  String get sonaReadySubtitle =>
      'Once you are talking to The Rock, you can continue to talk without saying its name again.';

  @override
  String get sonaCompleted => 'You’re In.';

  @override
  String get sonaCompletedTitle =>
      'From here on out, every message is an opportunity — to lead, to land your point, to get the outcome you’re after.';

  @override
  String get sonaCompletedSubtitle =>
      'Sona’s here to make sure your wordsmeet the moment.';

  @override
  String get customCallTitle => 'Create custom wakeup call';

  @override
  String get customCallHint => 'Type custom call...';

  @override
  String get skip => 'Skip';

  @override
  String get say => 'Say';

  @override
  String get hey => 'Hey';

  @override
  String get voiceAvatarList => 'Select your voice avatar';

  @override
  String get voiceAvatarReviewTitle => 'Review your voice avatar';

  @override
  String get voiceAvatarChooseTitle => 'Choose a voice';

  @override
  String get voiceAvatarReviewSubtitle =>
      'You can change Sona’s voice at anytime';

  @override
  String get voiceAvatarReviewCommand => 'Commanding and charismatic';

  @override
  String get defaultValue => 'Default';

  @override
  String get allowFullAccess => 'Allow Full Access';

  @override
  String get allowFullAccessTitle =>
      'Full Access allows the keyboard to connect to the\ninternet in order to provide tone and persona rewrites.';

  @override
  String get allowFullAccessLearnMore => 'What’s Full Access?';

  @override
  String get switchKeyBoard => 'Switch to Sona Keyboard';

  @override
  String get switchKeyBoardTap => 'Tap and hold';

  @override
  String get switchKeyBoardThen => 'key below. Select Sona.';

  @override
  String get writeNewMessage => 'Write New Message';

  @override
  String get dashboard => 'Persona Dashboard';

  @override
  String get settings => 'Settings';

  @override
  String get category => 'Category';

  @override
  String get customPersonal => 'Custom Persona';

  @override
  String get saveDraft => 'Save Draft';

  @override
  String get saveDraftMessage =>
      'Do you want to save your progress as a draft?';

  @override
  String get save => 'Save';

  @override
  String get discard => 'Discard';

  @override
  String get draftSaved => 'Draft saved successfully';

  @override
  String get failedToSaveDraft => 'Failed to save draft';

  @override
  String get personBuilderDesc =>
      'Emotionally attuned and quietly supportive. Knows when to check in and how to say just enough. They bring warmth without pressure, offering steady presence in moments that feel tender, uncertain, or a little messy. Not loud, but always there.';

  @override
  String get accountAndSubscription => 'Account & Subscription';

  @override
  String get subscription => 'Subscription';

  @override
  String get proTrial => 'Pro Trial';

  @override
  String get personas => 'Personas';

  @override
  String get personalityTraits => 'Personality Traits';

  @override
  String get incompletePersonas => 'Incomplete Personas';

  @override
  String get deletedPersonas => 'Deleted Personas';

  @override
  String get deactivatedPersonas => 'Deactivated Personas';

  @override
  String get sonaVoice => 'Sona Voice';

  @override
  String get keyboard => 'Keyboard';

  @override
  String get keyboardSettings => 'Keyboard Settings';

  @override
  String get keyboardInstall => 'Keyboard Install';

  @override
  String get connect => 'Connect';

  @override
  String get inviteContact => 'Invite Contact';

  @override
  String get connectedContacts => 'Contacts';

  @override
  String get referrals => 'Referrals';

  @override
  String get invitedReferrals => 'Invited Referrals';

  @override
  String get help => 'Help';

  @override
  String get provideFeedback => 'Provide Feedback';

  @override
  String get support => 'Support';

  @override
  String get about => 'About';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfUse => 'Terms of Use';

  @override
  String get licenses => 'Licenses';

  @override
  String get effectiveDate => 'Effective Date';

  @override
  String get profile => 'Profile';

  @override
  String get name => 'Name';

  @override
  String get personalityType => 'Personality Type';

  @override
  String get notSet => 'Not set';

  @override
  String get birthday => 'Birthday';

  @override
  String get shareQRCode => 'Share QR Code';

  @override
  String get qrCode => 'QR Code';

  @override
  String get qrCodeDescription =>
      'You QR code is private. If you share it with someone, they can scan it with their Sona camera to add you as a contact.';

  @override
  String get learnMore => 'Learn more.';

  @override
  String get scanContact => 'Scan Contact';

  @override
  String get logOut => 'Log Out';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountTitle => 'Delete Account';

  @override
  String get deleteAccountMessage =>
      'Are you sure you want to delete your account? This action cannot be undone.';

  @override
  String get deletingAccount => 'Deleting account...';

  @override
  String get manualInput => 'Manual Input';

  @override
  String get enterInvitationCode => 'Enter invitation code or link';

  @override
  String get invitationCodeHint => 'Invitation code...';

  @override
  String get shareTitle =>
      'Try Sona Pro free for a month. The easiest way to write with clarity and tone that actually sounds like you.';

  @override
  String get helpImproveTitle => 'Help us improve';

  @override
  String get helpImproveSubTitle =>
      'Provide additional feedback on this answer';

  @override
  String get helpImproveHintText => 'Write a better answer';

  @override
  String get retry => 'Retry';

  @override
  String get noIncompletePersonasFound => 'No incomplete personas found';

  @override
  String get persona => 'Persona';

  @override
  String get defaultPersonaTitle => 'Everyday Gen Z';

  @override
  String get deleteDraft => 'Delete Draft';

  @override
  String get noDeletedPersonasFound => 'No deleted personas found';

  @override
  String get reactivate => 'Reactivate';

  @override
  String get deletedPersonasSubtitle =>
      'Deleted Personas will be archived for 30 days. After that, they\'ll be permanently removed from your account.';

  @override
  String get personaRestoredSuccessfully => 'Persona restored successfully';

  @override
  String get noDeactivatedPersonasFound => 'No deactivated personas found';

  @override
  String get deactivatedPersonasSubtitle =>
      'Deleted Personas will be archived for 90 days. After that, they\'ll be permanently removed from your account.';

  @override
  String get activate => 'Activate';

  @override
  String get connectYourAccounts => 'Connect Your Accounts';

  @override
  String get connectYourAccountsSubtitle =>
      'Use the bottons below to link your Phone and/or LinkedIn contacts to Sona so that you can share invite links directly.';

  @override
  String get syncPhoneContacts => 'Sync Phone Contacts';

  @override
  String get invite => 'Invite';

  @override
  String get resendReferral => 'Resend Referral';

  @override
  String get searchNameOrNumber => 'Search name or number';

  @override
  String get contacts => 'CONTACTS';

  @override
  String get noContactsFound => 'No contacts found';

  @override
  String get contactsPermissionRequired => 'Contacts Permission Required';

  @override
  String get contactsPermissionMessage =>
      'To sync your contacts and send invites, Sona needs access to your contacts. Please enable contacts permission in Settings.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String shareInviteWith(Object name) {
    return 'Share invite with $name';
  }

  @override
  String get chooseHowToSend => 'Choose how you want to send the invite';

  @override
  String get sharingFailed => 'Failed to share invite. Please try again.';

  @override
  String get sharingSuccess => 'Invite shared successfully!';

  @override
  String get writeReview => 'Write a Review';

  @override
  String get writeReviewTitle => 'Write a Review';

  @override
  String get tapToRate => 'Tap to Rate:';

  @override
  String get reviewTitle => 'Title';

  @override
  String get reviewComment => 'Review';

  @override
  String get optional => 'Optional';

  @override
  String nickname(String nickname) {
    return 'Nickname: $nickname';
  }

  @override
  String get reviewSubmitted => 'Thank You!';

  @override
  String get reviewSubmittedMessage =>
      'Your review has been submitted successfully.';

  @override
  String get reviewError => 'Error';

  @override
  String get ok => 'OK';

  @override
  String get sonaAppName => 'Sona';

  @override
  String get sonaAppDescription => 'Write how you mean to be heard';

  @override
  String get topFaq => 'Top FAQ';

  @override
  String get topFaqDescription =>
      'Get answers to frequently asked questions about our product and policies.';

  @override
  String get gettingStarted => 'Getting Started';

  @override
  String get gettingStartedDescription =>
      'A new member or just need a refresher? Find out how to use our product.';

  @override
  String get faq => 'FAQ';

  @override
  String get frequentlyAskedQuestions => 'Frequently Asked Questions';

  @override
  String get submit => 'Submit';

  @override
  String get keyboardStatus => 'Keyboard Status';

  @override
  String get upAndRunning => 'Up and Running';

  @override
  String get keyboardStatusDescription =>
      'You can now write directly in your favorite apps using the Sona Keyboard, rephrasing and adjusting tone in real conversations, right where they happen.';

  @override
  String get keyboardLayout => 'KEYBOARD LAYOUT';

  @override
  String get americanEnglish => 'American English';

  @override
  String get numbersRow => 'Numbers row';

  @override
  String get none => 'None';

  @override
  String get emojiKey => 'Emoji Key';

  @override
  String get periodKey => 'Period Key';

  @override
  String get autoCapitalization => 'Auto-Capitalization';

  @override
  String get space => 'space';

  @override
  String get doubleTapSpace =>
      'Double tapping the space bar will insert a period followed by a space.';

  @override
  String get install => 'Install';

  @override
  String get installDescription =>
      'Follow the step-by-step guide to install the Sona keyboard and begin using in everyday conversations.';

  @override
  String get closeCustomPersona => 'Close Custom Persona';

  @override
  String get closeCustomPersonaMessage =>
      'Your ongoing Custom Persona is saved. Resume editing in the Settings ';

  @override
  String get viewSettings => 'View Settings';

  @override
  String get contactHeader => 'Sona Contact';

  @override
  String contactTitle(Object name) {
    return 'How you and $name Communicate';
  }

  @override
  String get contactSave => 'Save Contact';

  @override
  String get contactSavePersona => 'Save Persona to Dashboard';

  @override
  String get you => 'You';

  @override
  String get together => 'Together, you';

  @override
  String get sipersonality => 'Si Personality';

  @override
  String get qrContact => 'QR Contact';

  @override
  String get qrContactNamePersonaTitle => 'Name persona';

  @override
  String get qrContactNamePersonaSubTitle =>
      'Select the name you would like to save this user profile persona with. Note: This name will be displayed in your Contacts dashboard and persona menu.';

  @override
  String get connectedContactsHeader => 'Connected Contacts';

  @override
  String get connectedContactsSubTitle =>
      'Use the bottons below to link your Phone and/or LinkedIn contacts to Sona.';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get disconnectConnection => 'Disconnect Connection';

  @override
  String get titleDisconnectConnectionDialog =>
      'This will delete your connection';

  @override
  String get createMessage => 'Create Message';

  @override
  String get setupVoiceAvatar => 'Set up Voice Avatar';

  @override
  String get connectWithOthers => 'Connect With Others';

  @override
  String get buildCustomPersona => 'Build Custom Persona';

  @override
  String get manageYourAccount => 'Manage Your Account';
}
