import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart' deferred as app_localizations_en;
import 'app_localizations_vi.dart' deferred as app_localizations_vi;

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n? of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n);
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @emailCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Email cannot be empty'**
  String get emailCannotBeEmpty;

  /// No description provided for @passwordCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Password cannot be empty'**
  String get passwordCannotBeEmpty;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @anErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get anErrorOccurred;

  /// No description provided for @hinText.
  ///
  /// In en, this message translates to:
  /// **'Type, speak, or paste'**
  String get hinText;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Tap '**
  String get hint;

  /// No description provided for @hint1.
  ///
  /// In en, this message translates to:
  /// **'to '**
  String get hint1;

  /// No description provided for @hint2.
  ///
  /// In en, this message translates to:
  /// **'type, speak, '**
  String get hint2;

  /// No description provided for @hint3.
  ///
  /// In en, this message translates to:
  /// **'or '**
  String get hint3;

  /// No description provided for @hint4.
  ///
  /// In en, this message translates to:
  /// **'paste. '**
  String get hint4;

  /// No description provided for @hint5.
  ///
  /// In en, this message translates to:
  /// **'Give\nSona context, or objective, to help land\nyour intent.'**
  String get hint5;

  /// No description provided for @hint6.
  ///
  /// In en, this message translates to:
  /// **'Give Sona context, or objective, to help land your intent.'**
  String get hint6;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @titleDeleteDialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Tone?'**
  String get titleDeleteDialog;

  /// No description provided for @contentDeleteDialog.
  ///
  /// In en, this message translates to:
  /// **'Tone will be removed'**
  String get contentDeleteDialog;

  /// No description provided for @titleDeletePersonaDialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Persona?'**
  String get titleDeletePersonaDialog;

  /// No description provided for @contentDeletePersonaDialog.
  ///
  /// In en, this message translates to:
  /// **'Persona will be removed'**
  String get contentDeletePersonaDialog;

  /// No description provided for @titleDeleteItemDialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Item'**
  String get titleDeleteItemDialog;

  /// No description provided for @contentDeleteItemDialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{itemTitle}\"?'**
  String contentDeleteItemDialog(Object itemTitle);

  /// No description provided for @titleDeleteTraitDialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Trait'**
  String get titleDeleteTraitDialog;

  /// No description provided for @contentDeleteTraitDialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this trait \"{traitName}\"?'**
  String contentDeleteTraitDialog(Object traitName);

  /// No description provided for @noItemsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No items available'**
  String get noItemsAvailable;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @createPersona.
  ///
  /// In en, this message translates to:
  /// **'Create Persona'**
  String get createPersona;

  /// No description provided for @namePersona.
  ///
  /// In en, this message translates to:
  /// **'Name Persona'**
  String get namePersona;

  /// No description provided for @namePersonaTitle.
  ///
  /// In en, this message translates to:
  /// **'Name your persona'**
  String get namePersonaTitle;

  /// No description provided for @namePersonaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This will be the name displayed in your dashboard'**
  String get namePersonaSubtitle;

  /// No description provided for @selectCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get selectCategoryTitle;

  /// No description provided for @selectCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the best category for your persona'**
  String get selectCategorySubtitle;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @createPersonaButton.
  ///
  /// In en, this message translates to:
  /// **'Create Persona'**
  String get createPersonaButton;

  /// No description provided for @personaNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a persona name'**
  String get personaNameRequired;

  /// No description provided for @personaNameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Persona name must be at least {minLength} character'**
  String personaNameTooShort(int minLength);

  /// No description provided for @personaNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Persona name must be less than {maxLength} characters'**
  String personaNameTooLong(int maxLength);

  /// No description provided for @toneCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of 8 tones added'**
  String toneCount(Object count);

  /// No description provided for @personaCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of 8 personas added'**
  String personaCount(Object count);

  /// No description provided for @titleAddToneErrorDialog.
  ///
  /// In en, this message translates to:
  /// **'8 of 8 Tones Added'**
  String get titleAddToneErrorDialog;

  /// No description provided for @contentAddToneErrorDialog.
  ///
  /// In en, this message translates to:
  /// **'Delete current tones before adding new ones'**
  String get contentAddToneErrorDialog;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @closeDrafting.
  ///
  /// In en, this message translates to:
  /// **'Close Drafting'**
  String get closeDrafting;

  /// No description provided for @addTone.
  ///
  /// In en, this message translates to:
  /// **'Add custom tone...'**
  String get addTone;

  /// No description provided for @addPersona.
  ///
  /// In en, this message translates to:
  /// **'Add custom persona'**
  String get addPersona;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy/Paste'**
  String get copy;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied to Clipboard'**
  String get copied;

  /// No description provided for @shared.
  ///
  /// In en, this message translates to:
  /// **'Message Shared'**
  String get shared;

  /// No description provided for @titleNewConversationDialog.
  ///
  /// In en, this message translates to:
  /// **'New Conversation'**
  String get titleNewConversationDialog;

  /// No description provided for @contentConversationDialog.
  ///
  /// In en, this message translates to:
  /// **'This will delete your current session'**
  String get contentConversationDialog;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @newConversation.
  ///
  /// In en, this message translates to:
  /// **'New Conversation'**
  String get newConversation;

  /// No description provided for @messageSelected.
  ///
  /// In en, this message translates to:
  /// **'1 Message Selected'**
  String get messageSelected;

  /// No description provided for @titleMicrophonePermissionDialog.
  ///
  /// In en, this message translates to:
  /// **'Allow Sona\n To Record Audio'**
  String get titleMicrophonePermissionDialog;

  /// No description provided for @contentMicrophonePermissionDialog.
  ///
  /// In en, this message translates to:
  /// **'Sona needs the microphone to hear\n your voice commands.'**
  String get contentMicrophonePermissionDialog;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @dontAllow.
  ///
  /// In en, this message translates to:
  /// **'Don’t Allow'**
  String get dontAllow;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @talkSone.
  ///
  /// In en, this message translates to:
  /// **'Talk with Sona.'**
  String get talkSone;

  /// No description provided for @talkSoneHelp.
  ///
  /// In en, this message translates to:
  /// **'Sona helps your voice adapt, without\nlosing what makes it yours.'**
  String get talkSoneHelp;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get google;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get apple;

  /// No description provided for @linkedin.
  ///
  /// In en, this message translates to:
  /// **'Continue with LinkedIn'**
  String get linkedin;

  /// No description provided for @policyAgree.
  ///
  /// In en, this message translates to:
  /// **'By signing up for and using Sona, you agree to our'**
  String get policyAgree;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get terms;

  /// No description provided for @policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get policy;

  /// No description provided for @trialAllPlans.
  ///
  /// In en, this message translates to:
  /// **'View All Plans'**
  String get trialAllPlans;

  /// No description provided for @trialPayment.
  ///
  /// In en, this message translates to:
  /// **'Free for 14 Days\nof Pro'**
  String get trialPayment;

  /// No description provided for @trialPaymentContent.
  ///
  /// In en, this message translates to:
  /// **'Enjoy unlimited messages, custom\npersona builder, and xxx. Cancel anytime.'**
  String get trialPaymentContent;

  /// No description provided for @trialPolicy.
  ///
  /// In en, this message translates to:
  /// **'Premium individual only. For 14 days, then \$20 per month\nafter. Offer only available if you haven’t previously tried Sona.'**
  String get trialPolicy;

  /// No description provided for @trialLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more →'**
  String get trialLearnMore;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @personalityTraitsChartContent.
  ///
  /// In en, this message translates to:
  /// **'is likely to be peaceful and cooperative when working closely with others. They may tend to enjoy checking in regularly with their friends and colleagues, often asking mindful, personal questions.'**
  String get personalityTraitsChartContent;

  /// No description provided for @personalityTraitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Personality Traits'**
  String get personalityTraitsTitle;

  /// No description provided for @personalityTraitsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet, consectetur adipiscing elit,\nsed do eiusmod tempor incididunt ut labore et dolore\nmagna aliqua.'**
  String get personalityTraitsSubtitle;

  /// No description provided for @personalityTraitsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Traits'**
  String get personalityTraitsAdd;

  /// No description provided for @personalityTraitsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Traits'**
  String get personalityTraitsEdit;

  /// No description provided for @personalityTraitAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Trait'**
  String get personalityTraitAdd;

  /// No description provided for @personalityTraitHintText.
  ///
  /// In en, this message translates to:
  /// **'Custom trait...'**
  String get personalityTraitHintText;

  /// No description provided for @personalityTraitText.
  ///
  /// In en, this message translates to:
  /// **'Sona will add the opposite of this trait to your slide selector in order to determine the strength of this trait in your personality.'**
  String get personalityTraitText;

  /// No description provided for @personalityTraitsThisMe.
  ///
  /// In en, this message translates to:
  /// **'This Is me'**
  String get personalityTraitsThisMe;

  /// No description provided for @roleListTitle.
  ///
  /// In en, this message translates to:
  /// **'What roles do you play?'**
  String get roleListTitle;

  /// No description provided for @roleListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select all that apply'**
  String get roleListSubtitle;

  /// No description provided for @traitListTitle.
  ///
  /// In en, this message translates to:
  /// **'Do these traits define how you would like to come across to others?'**
  String get traitListTitle;

  /// No description provided for @traitListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to unselect traits that don’t apply'**
  String get traitListSubtitle;

  /// No description provided for @isThis.
  ///
  /// In en, this message translates to:
  /// **'Is this  '**
  String get isThis;

  /// No description provided for @addRole.
  ///
  /// In en, this message translates to:
  /// **'Add custom role...'**
  String get addRole;

  /// No description provided for @addTrait.
  ///
  /// In en, this message translates to:
  /// **'Add custom trait...'**
  String get addTrait;

  /// No description provided for @communicate.
  ///
  /// In en, this message translates to:
  /// **'Where do you most communicate?'**
  String get communicate;

  /// No description provided for @communicateSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up to three channels'**
  String get communicateSubTitle;

  /// No description provided for @heySona.
  ///
  /// In en, this message translates to:
  /// **'Standard, “Hey Sona”'**
  String get heySona;

  /// No description provided for @createCustom.
  ///
  /// In en, this message translates to:
  /// **'Create Custom'**
  String get createCustom;

  /// No description provided for @voiceSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Setup &\nWakeup Call'**
  String get voiceSetupTitle;

  /// No description provided for @voiceSetupSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis convallis. '**
  String get voiceSetupSubTitle;

  /// No description provided for @voiceAvatar.
  ///
  /// In en, this message translates to:
  /// **'Your Voice Avatar'**
  String get voiceAvatar;

  /// No description provided for @voiceAvatarTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the voice you want to hear from Sona. Pick from the Sona personas or try a familiar voice, from The Rockto David Attenborough.'**
  String get voiceAvatarTitle;

  /// No description provided for @voiceAvatarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You’ll hear this voice when Sona speaks to you., and switch it at anytime.'**
  String get voiceAvatarSubtitle;

  /// No description provided for @voiceAvatarAction.
  ///
  /// In en, this message translates to:
  /// **'Select Sona’s Voice'**
  String get voiceAvatarAction;

  /// No description provided for @sonaReady.
  ///
  /// In en, this message translates to:
  /// **'Sona is Ready.'**
  String get sonaReady;

  /// No description provided for @sonaReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Sona will listen for “Hey The Rock” at the beginning of your request.'**
  String get sonaReadyTitle;

  /// No description provided for @sonaReadySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Once you are talking to The Rock, you can continue to talk without saying its name again.'**
  String get sonaReadySubtitle;

  /// No description provided for @sonaCompleted.
  ///
  /// In en, this message translates to:
  /// **'You’re In.'**
  String get sonaCompleted;

  /// No description provided for @sonaCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'From here on out, every message is an opportunity — to lead, to land your point, to get the outcome you’re after.'**
  String get sonaCompletedTitle;

  /// No description provided for @sonaCompletedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sona’s here to make sure your wordsmeet the moment.'**
  String get sonaCompletedSubtitle;

  /// No description provided for @customCallTitle.
  ///
  /// In en, this message translates to:
  /// **'Create custom wakeup call'**
  String get customCallTitle;

  /// No description provided for @customCallHint.
  ///
  /// In en, this message translates to:
  /// **'Type custom call...'**
  String get customCallHint;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @say.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get say;

  /// No description provided for @hey.
  ///
  /// In en, this message translates to:
  /// **'Hey'**
  String get hey;

  /// No description provided for @voiceAvatarList.
  ///
  /// In en, this message translates to:
  /// **'Select your voice avatar'**
  String get voiceAvatarList;

  /// No description provided for @voiceAvatarReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your voice avatar'**
  String get voiceAvatarReviewTitle;

  /// No description provided for @voiceAvatarChooseTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a voice'**
  String get voiceAvatarChooseTitle;

  /// No description provided for @voiceAvatarReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change Sona’s voice at anytime'**
  String get voiceAvatarReviewSubtitle;

  /// No description provided for @voiceAvatarReviewCommand.
  ///
  /// In en, this message translates to:
  /// **'Commanding and charismatic'**
  String get voiceAvatarReviewCommand;

  /// No description provided for @defaultValue.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultValue;

  /// No description provided for @allowFullAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow Full Access'**
  String get allowFullAccess;

  /// No description provided for @allowFullAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Access allows the keyboard to connect to the\ninternet in order to provide tone and persona rewrites.'**
  String get allowFullAccessTitle;

  /// No description provided for @allowFullAccessLearnMore.
  ///
  /// In en, this message translates to:
  /// **'What’s Full Access?'**
  String get allowFullAccessLearnMore;

  /// No description provided for @switchKeyBoard.
  ///
  /// In en, this message translates to:
  /// **'Switch to Sona Keyboard'**
  String get switchKeyBoard;

  /// No description provided for @switchKeyBoardTap.
  ///
  /// In en, this message translates to:
  /// **'Tap and hold'**
  String get switchKeyBoardTap;

  /// No description provided for @switchKeyBoardThen.
  ///
  /// In en, this message translates to:
  /// **'key below. Select Sona.'**
  String get switchKeyBoardThen;

  /// No description provided for @writeNewMessage.
  ///
  /// In en, this message translates to:
  /// **'Write New Message'**
  String get writeNewMessage;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Persona Dashboard'**
  String get dashboard;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @customPersonal.
  ///
  /// In en, this message translates to:
  /// **'Custom Persona'**
  String get customPersonal;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraft;

  /// No description provided for @saveDraftMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to save your progress as a draft?'**
  String get saveDraftMessage;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved successfully'**
  String get draftSaved;

  /// No description provided for @failedToSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Failed to save draft'**
  String get failedToSaveDraft;

  /// No description provided for @personBuilderDesc.
  ///
  /// In en, this message translates to:
  /// **'Emotionally attuned and quietly supportive. Knows when to check in and how to say just enough. They bring warmth without pressure, offering steady presence in moments that feel tender, uncertain, or a little messy. Not loud, but always there.'**
  String get personBuilderDesc;

  /// No description provided for @accountAndSubscription.
  ///
  /// In en, this message translates to:
  /// **'Account & Subscription'**
  String get accountAndSubscription;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @proTrial.
  ///
  /// In en, this message translates to:
  /// **'Pro Trial'**
  String get proTrial;

  /// No description provided for @personas.
  ///
  /// In en, this message translates to:
  /// **'Personas'**
  String get personas;

  /// No description provided for @personalityTraits.
  ///
  /// In en, this message translates to:
  /// **'Personality Traits'**
  String get personalityTraits;

  /// No description provided for @incompletePersonas.
  ///
  /// In en, this message translates to:
  /// **'Incomplete Personas'**
  String get incompletePersonas;

  /// No description provided for @deletedPersonas.
  ///
  /// In en, this message translates to:
  /// **'Deleted Personas'**
  String get deletedPersonas;

  /// No description provided for @deactivatedPersonas.
  ///
  /// In en, this message translates to:
  /// **'Deactivated Personas'**
  String get deactivatedPersonas;

  /// No description provided for @sonaVoice.
  ///
  /// In en, this message translates to:
  /// **'Sona Voice'**
  String get sonaVoice;

  /// No description provided for @keyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get keyboard;

  /// No description provided for @keyboardSettings.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Settings'**
  String get keyboardSettings;

  /// No description provided for @keyboardInstall.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Install'**
  String get keyboardInstall;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @inviteContact.
  ///
  /// In en, this message translates to:
  /// **'Invite Contact'**
  String get inviteContact;

  /// No description provided for @connectedContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get connectedContacts;

  /// No description provided for @referrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get referrals;

  /// No description provided for @invitedReferrals.
  ///
  /// In en, this message translates to:
  /// **'Invited Referrals'**
  String get invitedReferrals;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @provideFeedback.
  ///
  /// In en, this message translates to:
  /// **'Provide Feedback'**
  String get provideFeedback;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUse;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get licenses;

  /// No description provided for @effectiveDate.
  ///
  /// In en, this message translates to:
  /// **'Effective Date'**
  String get effectiveDate;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @personalityType.
  ///
  /// In en, this message translates to:
  /// **'Personality Type'**
  String get personalityType;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday;

  /// No description provided for @shareQRCode.
  ///
  /// In en, this message translates to:
  /// **'Share QR Code'**
  String get shareQRCode;

  /// No description provided for @qrCode.
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get qrCode;

  /// No description provided for @qrCodeDescription.
  ///
  /// In en, this message translates to:
  /// **'You QR code is private. If you share it with someone, they can scan it with their Sona camera to add you as a contact.'**
  String get qrCodeDescription;

  /// No description provided for @learnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more.'**
  String get learnMore;

  /// No description provided for @scanContact.
  ///
  /// In en, this message translates to:
  /// **'Scan Contact'**
  String get scanContact;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? This action cannot be undone.'**
  String get deleteAccountMessage;

  /// No description provided for @deletingAccount.
  ///
  /// In en, this message translates to:
  /// **'Deleting account...'**
  String get deletingAccount;

  /// No description provided for @manualInput.
  ///
  /// In en, this message translates to:
  /// **'Manual Input'**
  String get manualInput;

  /// No description provided for @enterInvitationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter invitation code or link'**
  String get enterInvitationCode;

  /// No description provided for @invitationCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Invitation code...'**
  String get invitationCodeHint;

  /// No description provided for @shareTitle.
  ///
  /// In en, this message translates to:
  /// **'Try Sona Pro free for a month. The easiest way to write with clarity and tone that actually sounds like you.'**
  String get shareTitle;

  /// No description provided for @helpImproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Help us improve'**
  String get helpImproveTitle;

  /// No description provided for @helpImproveSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Provide additional feedback on this answer'**
  String get helpImproveSubTitle;

  /// No description provided for @helpImproveHintText.
  ///
  /// In en, this message translates to:
  /// **'Write a better answer'**
  String get helpImproveHintText;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noIncompletePersonasFound.
  ///
  /// In en, this message translates to:
  /// **'No incomplete personas found'**
  String get noIncompletePersonasFound;

  /// No description provided for @persona.
  ///
  /// In en, this message translates to:
  /// **'Persona'**
  String get persona;

  /// No description provided for @defaultPersonaTitle.
  ///
  /// In en, this message translates to:
  /// **'Everyday Gen Z'**
  String get defaultPersonaTitle;

  /// No description provided for @deleteDraft.
  ///
  /// In en, this message translates to:
  /// **'Delete Draft'**
  String get deleteDraft;

  /// No description provided for @noDeletedPersonasFound.
  ///
  /// In en, this message translates to:
  /// **'No deleted personas found'**
  String get noDeletedPersonasFound;

  /// No description provided for @reactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get reactivate;

  /// No description provided for @deletedPersonasSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deleted Personas will be archived for 30 days. After that, they\'ll be permanently removed from your account.'**
  String get deletedPersonasSubtitle;

  /// No description provided for @personaRestoredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Persona restored successfully'**
  String get personaRestoredSuccessfully;

  /// No description provided for @noDeactivatedPersonasFound.
  ///
  /// In en, this message translates to:
  /// **'No deactivated personas found'**
  String get noDeactivatedPersonasFound;

  /// No description provided for @deactivatedPersonasSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Deleted Personas will be archived for 90 days. After that, they\'ll be permanently removed from your account.'**
  String get deactivatedPersonasSubtitle;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @connectYourAccounts.
  ///
  /// In en, this message translates to:
  /// **'Connect Your Accounts'**
  String get connectYourAccounts;

  /// No description provided for @connectYourAccountsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use the bottons below to link your Phone and/or LinkedIn contacts to Sona so that you can share invite links directly.'**
  String get connectYourAccountsSubtitle;

  /// No description provided for @syncPhoneContacts.
  ///
  /// In en, this message translates to:
  /// **'Sync Phone Contacts'**
  String get syncPhoneContacts;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @resendReferral.
  ///
  /// In en, this message translates to:
  /// **'Resend Referral'**
  String get resendReferral;

  /// No description provided for @searchNameOrNumber.
  ///
  /// In en, this message translates to:
  /// **'Search name or number'**
  String get searchNameOrNumber;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'CONTACTS'**
  String get contacts;

  /// No description provided for @noContactsFound.
  ///
  /// In en, this message translates to:
  /// **'No contacts found'**
  String get noContactsFound;

  /// No description provided for @contactsPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Contacts Permission Required'**
  String get contactsPermissionRequired;

  /// No description provided for @contactsPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'To sync your contacts and send invites, Sona needs access to your contacts. Please enable contacts permission in Settings.'**
  String get contactsPermissionMessage;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @shareInviteWith.
  ///
  /// In en, this message translates to:
  /// **'Share invite with {name}'**
  String shareInviteWith(Object name);

  /// No description provided for @chooseHowToSend.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to send the invite'**
  String get chooseHowToSend;

  /// No description provided for @sharingFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to share invite. Please try again.'**
  String get sharingFailed;

  /// No description provided for @sharingSuccess.
  ///
  /// In en, this message translates to:
  /// **'Invite shared successfully!'**
  String get sharingSuccess;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeReview;

  /// No description provided for @writeReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeReviewTitle;

  /// No description provided for @tapToRate.
  ///
  /// In en, this message translates to:
  /// **'Tap to Rate:'**
  String get tapToRate;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get reviewTitle;

  /// No description provided for @reviewComment.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewComment;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @nickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname: {nickname}'**
  String nickname(String nickname);

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get reviewSubmitted;

  /// No description provided for @reviewSubmittedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your review has been submitted successfully.'**
  String get reviewSubmittedMessage;

  /// No description provided for @reviewError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get reviewError;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @sonaAppName.
  ///
  /// In en, this message translates to:
  /// **'Sona'**
  String get sonaAppName;

  /// No description provided for @sonaAppDescription.
  ///
  /// In en, this message translates to:
  /// **'Write how you mean to be heard'**
  String get sonaAppDescription;

  /// No description provided for @topFaq.
  ///
  /// In en, this message translates to:
  /// **'Top FAQ'**
  String get topFaq;

  /// No description provided for @topFaqDescription.
  ///
  /// In en, this message translates to:
  /// **'Get answers to frequently asked questions about our product and policies.'**
  String get topFaqDescription;

  /// No description provided for @gettingStarted.
  ///
  /// In en, this message translates to:
  /// **'Getting Started'**
  String get gettingStarted;

  /// No description provided for @gettingStartedDescription.
  ///
  /// In en, this message translates to:
  /// **'A new member or just need a refresher? Find out how to use our product.'**
  String get gettingStartedDescription;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @frequentlyAskedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get frequentlyAskedQuestions;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @keyboardStatus.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Status'**
  String get keyboardStatus;

  /// No description provided for @upAndRunning.
  ///
  /// In en, this message translates to:
  /// **'Up and Running'**
  String get upAndRunning;

  /// No description provided for @keyboardStatusDescription.
  ///
  /// In en, this message translates to:
  /// **'You can now write directly in your favorite apps using the Sona Keyboard, rephrasing and adjusting tone in real conversations, right where they happen.'**
  String get keyboardStatusDescription;

  /// No description provided for @keyboardLayout.
  ///
  /// In en, this message translates to:
  /// **'KEYBOARD LAYOUT'**
  String get keyboardLayout;

  /// No description provided for @americanEnglish.
  ///
  /// In en, this message translates to:
  /// **'American English'**
  String get americanEnglish;

  /// No description provided for @numbersRow.
  ///
  /// In en, this message translates to:
  /// **'Numbers row'**
  String get numbersRow;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @emojiKey.
  ///
  /// In en, this message translates to:
  /// **'Emoji Key'**
  String get emojiKey;

  /// No description provided for @periodKey.
  ///
  /// In en, this message translates to:
  /// **'Period Key'**
  String get periodKey;

  /// No description provided for @autoCapitalization.
  ///
  /// In en, this message translates to:
  /// **'Auto-Capitalization'**
  String get autoCapitalization;

  /// No description provided for @space.
  ///
  /// In en, this message translates to:
  /// **'space'**
  String get space;

  /// No description provided for @doubleTapSpace.
  ///
  /// In en, this message translates to:
  /// **'Double tapping the space bar will insert a period followed by a space.'**
  String get doubleTapSpace;

  /// No description provided for @install.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get install;

  /// No description provided for @installDescription.
  ///
  /// In en, this message translates to:
  /// **'Follow the step-by-step guide to install the Sona keyboard and begin using in everyday conversations.'**
  String get installDescription;

  /// No description provided for @closeCustomPersona.
  ///
  /// In en, this message translates to:
  /// **'Close Custom Persona'**
  String get closeCustomPersona;

  /// No description provided for @closeCustomPersonaMessage.
  ///
  /// In en, this message translates to:
  /// **'Your ongoing Custom Persona is saved. Resume editing in the Settings '**
  String get closeCustomPersonaMessage;

  /// No description provided for @viewSettings.
  ///
  /// In en, this message translates to:
  /// **'View Settings'**
  String get viewSettings;

  /// No description provided for @contactHeader.
  ///
  /// In en, this message translates to:
  /// **'Sona Contact'**
  String get contactHeader;

  /// No description provided for @contactTitle.
  ///
  /// In en, this message translates to:
  /// **'How you and {name} Communicate'**
  String contactTitle(Object name);

  /// No description provided for @contactSave.
  ///
  /// In en, this message translates to:
  /// **'Save Contact'**
  String get contactSave;

  /// No description provided for @contactSavePersona.
  ///
  /// In en, this message translates to:
  /// **'Save Persona to Dashboard'**
  String get contactSavePersona;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @together.
  ///
  /// In en, this message translates to:
  /// **'Together, you'**
  String get together;

  /// No description provided for @sipersonality.
  ///
  /// In en, this message translates to:
  /// **'Si Personality'**
  String get sipersonality;

  /// No description provided for @qrContact.
  ///
  /// In en, this message translates to:
  /// **'QR Contact'**
  String get qrContact;

  /// No description provided for @qrContactNamePersonaTitle.
  ///
  /// In en, this message translates to:
  /// **'Name persona'**
  String get qrContactNamePersonaTitle;

  /// No description provided for @qrContactNamePersonaSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Select the name you would like to save this user profile persona with. Note: This name will be displayed in your Contacts dashboard and persona menu.'**
  String get qrContactNamePersonaSubTitle;

  /// No description provided for @connectedContactsHeader.
  ///
  /// In en, this message translates to:
  /// **'Connected Contacts'**
  String get connectedContactsHeader;

  /// No description provided for @connectedContactsSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Use the bottons below to link your Phone and/or LinkedIn contacts to Sona.'**
  String get connectedContactsSubTitle;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @disconnectConnection.
  ///
  /// In en, this message translates to:
  /// **'Disconnect Connection'**
  String get disconnectConnection;

  /// No description provided for @titleDisconnectConnectionDialog.
  ///
  /// In en, this message translates to:
  /// **'This will delete your connection'**
  String get titleDisconnectConnectionDialog;

  /// No description provided for @createMessage.
  ///
  /// In en, this message translates to:
  /// **'Create Message'**
  String get createMessage;

  /// No description provided for @setupVoiceAvatar.
  ///
  /// In en, this message translates to:
  /// **'Set up Voice Avatar'**
  String get setupVoiceAvatar;

  /// No description provided for @connectWithOthers.
  ///
  /// In en, this message translates to:
  /// **'Connect With Others'**
  String get connectWithOthers;

  /// No description provided for @buildCustomPersona.
  ///
  /// In en, this message translates to:
  /// **'Build Custom Persona'**
  String get buildCustomPersona;

  /// No description provided for @manageYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Manage Your Account'**
  String get manageYourAccount;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return lookupL10n(locale);
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

Future<L10n> lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return app_localizations_en.loadLibrary().then(
        (dynamic _) => app_localizations_en.L10nEn(),
      );
    case 'vi':
      return app_localizations_vi.loadLibrary().then(
        (dynamic _) => app_localizations_vi.L10nVi(),
      );
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
