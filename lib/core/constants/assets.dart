/// This file contains all the assets paths used in the app.
/// It is a good practice to keep all the assets paths in a single file to avoid typos and to have a single source of truth.
/// A class that holds the assets paths.
class Assets {
  Assets._();

  // Environment variables
  /// The path to the dev environment file.
  static const String flavorDev = 'assets/env/.env.dev';
  /// The path to the staging environment file.
  static const String flavorStaging = 'assets/env/.env.staging';
  /// The path to the prod environment file.
  static const String flavorProd = 'assets/env/.env.prod';

  // Chat
  /// The path to the menu icon.
  static const String menu = 'assets/images/chat/menu.svg';
  /// The path to the trash icon.
  static const String trash = 'assets/images/chat/trash.svg';
  /// The path to the inactive menu icon.
  static const String menuInActive = 'assets/images/chat/menu_inactive.svg';
  /// The path to the active menu icon.
  static const String menuActive = 'assets/images/chat/menu_active.svg';
  /// The path to the edit icon.
  static const String edit = 'assets/images/chat/edit.svg';
  /// The path to the inactive edit icon.
  static const String editInActive = 'assets/images/chat/edit_inactive.svg';
  /// The path to the add green icon.
  static const String addGreen = 'assets/images/chat/add_green.svg';
  /// The path to the inactive add icon.
  static const String addInActive = 'assets/images/chat/add_inactive.svg';
  /// The path to the back icon.
  static const String back = 'assets/images/chat/back.svg';
  /// The path to the inactive back icon.
  static const String backInActive = 'assets/images/chat/back_inactive.svg';
  /// The path to the selected back icon.
  static const String backSelected = 'assets/images/chat/back_selected.svg';
  /// The path to the next icon.
  static const String next = 'assets/images/chat/next.svg';
  /// The path to the inactive next icon.
  static const String nextInActive = 'assets/images/chat/next_inactive.svg';
  /// The path to the selected next icon.
  static const String nextSelected = 'assets/images/chat/next_selected.svg';
  /// The path to the regenerated icon.
  static const String regenerated = 'assets/images/chat/regenerated.svg';
  /// The path to the generate icon.
  static const String generate = 'assets/images/chat/generate.svg';
  /// The path to the inactive generate icon.
  static const String generateInActive = 'assets/images/chat/generate_inactive.svg';
  /// The path to the selected generate icon.
  static const String generateSelected = 'assets/images/chat/generate_selected.svg';
  /// The path to the inactive regenerated icon.
  static const String regeneratedInActive =
      'assets/images/chat/regenerated_inactive.svg';
  /// The path to the proofread icon.
  static const String proofread = 'assets/images/chat/proofread.svg';
  /// The path to the inactive proofread icon.
  static const String proofreadInActive =
      'assets/images/chat/proofread_inactive.svg';
  /// The path to the copy icon.
  static const String copy = 'assets/images/chat/copy.svg';
  /// The path to the inactive copy icon.
  static const String copyInactive = 'assets/images/chat/copy_inactive.svg';
  /// The path to the selected copy icon.
  static const String copySelected = 'assets/images/chat/copy_selected.svg';
  /// The path to the share icon.
  static const String share = 'assets/images/chat/share.svg';
  /// The path to the inactive share icon.
  static const String shareInactive = 'assets/images/chat/share_inactive.svg';
  /// The path to the selected share icon.
  static const String shareSelected = 'assets/images/chat/share_selected.svg';
  /// The path to the top icon.
  static const String top = 'assets/images/chat/top.svg';
  /// The path to the inactive top icon.
  static const String topInActive = 'assets/images/chat/top_inactive.svg';
  /// The path to the microphone icon.
  static const String microphone = 'assets/images/chat/microphone.svg';
  /// The path to the microphone1 icon.
  static const String microphone1 = 'assets/images/chat/microphone1.svg';
  /// The path to the microphone2 icon.
  static const String microphone2 = 'assets/images/chat/microphone2.gif';
  /// The path to the button rectangle icon.
  static const String buttonRectangle =
      'assets/images/chat/button_rectangle.svg';
  /// The path to the active button rectangle icon.
  static const String buttonRectangleActive =
      'assets/images/chat/button_rectangle_active.svg';
  /// The path to the button icon.
  static const String button = 'assets/images/chat/button.svg';
  /// The path to the active button icon.
  static const String buttonActive = 'assets/images/chat/button_active.svg';
  /// The path to the close icon.
  static const String close = 'assets/images/chat/close.svg';
  /// The path to the cancel icon.
  static const String cancel = 'assets/images/chat/cancel.svg';
  /// The path to the voice icon.
  static const String voice = 'assets/images/chat/voice.svg';
  /// The path to the mic icon.
  static const String mic = 'assets/images/chat/mic.svg';
  /// The path to the translate icon.
  static const String translate = 'assets/images/chat/translate.svg';
  /// The path to the animate button icon.
  static const String animateButton = 'assets/images/chat/animation_button.gif';
  /// The path to the speak icon.
  static const String speak = 'assets/images/chat/speak.svg';
  /// The path to the inactive speak icon.
  static const String speakInactive = 'assets/images/chat/speak_inactive.svg';
  /// The path to the selected speak icon.
  static const String speakSelected = 'assets/images/chat/speak_selected.svg';
  /// The path to the collapse icon.
  static const String collapse = 'assets/images/chat/collapse.svg';
  /// The path to the expand icon.
  static const String expand = 'assets/images/chat/expand.svg';
  /// The path to the selected expand icon.
  static const String expandSelected = 'assets/images/chat/expand_selected.svg';
  /// The path to the like icon.
  static const String like = 'assets/images/chat/like.svg';
  /// The path to the selected like icon.
  static const String likeSelected = 'assets/images/chat/like_selected.svg';
  /// The path to the unlike icon.
  static const String unlike = 'assets/images/chat/unlike.svg';
  /// The path to the selected unlike icon.
  static const String unlikeSelected = 'assets/images/chat/unlike_selected.svg';
  /// The path to the voice to text icon.
  static const String voiceToText = 'assets/images/chat/voice_to_text.svg';
  /// The path to the cancel black icon.
  static const String cancelBlack = 'assets/images/chat/cancel_black.svg';
  /// The path to the delete icon.
  static const String delete = 'assets/images/chat/delete.svg';
  /// The path to the warning icon.
  static const String warning = 'assets/images/chat/warning.svg';

  // Text Scale
  /// The path to the text scale1 icon.
  static const String textScale1 = 'assets/images/chat/text_scale1.svg';
  /// The path to the selected text scale1 icon.
  static const String textScale1Selected = 'assets/images/chat/text_scale1_selected.svg';
  /// The path to the text scale2 icon.
  static const String textScale2 = 'assets/images/chat/text_scale2.svg';
  /// The path to the selected text scale2 icon.
  static const String textScale2Selected = 'assets/images/chat/text_scale2_selected.svg';
  /// The path to the text scale3 icon.
  static const String textScale3 = 'assets/images/chat/text_scale3.svg';
  /// The path to the selected text scale3 icon.
  static const String textScale3Selected = 'assets/images/chat/text_scale3_selected.svg';
  /// The path to the text scale4 icon.
  static const String textScale4 = 'assets/images/chat/text_scale4.svg';
  /// The path to the selected text scale4 icon.
  static const String textScale4Selected = 'assets/images/chat/text_scale4_selected.svg';
  /// The path to the text scale5 icon.
  static const String textScale5 = 'assets/images/chat/text_scale5.svg';
  /// The path to the selected text scale5 icon.
  static const String textScale5Selected = 'assets/images/chat/text_scale5_selected.svg';
 
  // Images
  /// The path to the app name image.
  static const String appName = 'assets/images/appname.svg';
  

  // Category icons
  /// The path to the work icon.
  static const String work = 'assets/images/chat/work.svg';
  /// The path to the personal icon.
  static const String personal = 'assets/images/chat/personal.svg';
  /// The path to the social icon.
  static const String social = 'assets/images/chat/social.svg';
  /// The path to the trending icon.
  static const String trending = 'assets/images/chat/trending.svg';
  /// The path to the contacts icon.
  static const String contacts = 'assets/images/chat/contacts.svg';

  // Login
  /// The path to the google icon.
  static const String google = 'assets/images/login/google.svg';
  /// The path to the apple icon.
  static const String apple = 'assets/images/login/apple.svg';
  /// The path to the linkedin icon.
  static const String linkedin = 'assets/images/login/linkedin.svg';

  // Onboarding
  /// The path to the step1 image.
  static const String step1 = 'assets/images/onboarding/step1.svg';
  /// The path to the step2 image.
  static const String step2 = 'assets/images/onboarding/step2.svg';
  /// The path to the step3 image.
  static const String step3 = 'assets/images/onboarding/step3.svg';
  /// The path to the step4 image.
  static const String step4 = 'assets/images/onboarding/step4.svg';
  /// The path to the step5 image.
  static const String step5 = 'assets/images/onboarding/step5.svg';
  /// The path to the step6 image.
  static const String step6 = 'assets/images/onboarding/step6.svg';
  /// The path to the step7 image.
  static const String step7 = 'assets/images/onboarding/step7.svg';
  /// The path to the step8 image.
  static const String step8 = 'assets/images/onboarding/step8.svg';
  /// The path to the step9 image.
  static const String step9 = 'assets/images/onboarding/step9.svg';
  /// The path to the step10 image.
  static const String step10 = 'assets/images/onboarding/step10.svg';
  /// The path to the step11 image.
  static const String step11 = 'assets/images/onboarding/step11.svg';
  /// The path to the step12 image.
  static const String step12 = 'assets/images/onboarding/step12.svg';
  /// The path to the step13 image.
  static const String step13 = 'assets/images/onboarding/step13.svg';
  /// The path to the step14 image.
  static const String step14 = 'assets/images/onboarding/step14.svg';
  /// The path to the step completed image.
  static const String stepCompleted =
      'assets/images/onboarding/step_completed.svg';
  /// The path to the add icon.
  static const String add = 'assets/images/onboarding/add.svg';
  /// The path to the audio gif.
  static const String audio = 'assets/images/onboarding/audio.gif';
  /// The path to the allow keyboard gif.
  static const String allowKeyboard =
      'assets/images/onboarding/allow_keyboard.gif';
  /// The path to the keyboard icon.
  static const String keyboard = 'assets/images/onboarding/keyboard.svg';
  /// The path to the keyboard setting icon.
  static const String keyboardSetting =
      'assets/images/onboarding/keyboard_setting.svg';
  /// The path to the audio record icon.
  static const String audioRecord = 'assets/images/onboarding/audio_record.svg';
  /// The path to the voice sona icon.
  static const String voiceSona = 'assets/images/onboarding/voice_sona.svg';
  /// The path to the sona icon.
  static const String sona = 'assets/images/onboarding/sona.svg';
  /// The path to the the rock image.
  static const String theRock = 'assets/images/onboarding/the_rock.svg';
  /// The path to the zendaya image.
  static const String zendaya = 'assets/images/onboarding/zendaya.svg';
  /// The path to the brad pitt image.
  static const String bradPitt = 'assets/images/onboarding/brad_pitt.svg';
  /// The path to the emma stone image.
  static const String emmaStone = 'assets/images/onboarding/emma_stone.svg';
  /// The path to the chart image.
  static const String chart = 'assets/images/onboarding/chart.svg';
  /// The path to the chart1 image.
  static const String chart1 = 'assets/images/onboarding/chart1.svg';
  /// The path to the intro sona video.
  static const String introSona = 'assets/images/onboarding/intro_sona.mp4';
  /// The path to the intro sona1 video.
  static const String introSona1 = 'assets/images/onboarding/intro_sona1.mp4';
  /// The path to the disconnect icon.
  static const String disconnect = 'assets/images/onboarding/disconnect.svg';
  /// The path to the new message video.
  static const String newMessage = 'assets/images/onboarding/new_message.mp4';
  /// The path to the persona builder video.
  static const String personaBuilder = 'assets/images/onboarding/persona_builder.mp4';
  /// The path to the voice avatar video.
  static const String voiceAvatar = 'assets/images/onboarding/voice_avatar.mp4';
  /// The path to the subscription video.
  static const String subscription = 'assets/images/onboarding/subcription.mp4';
  /// The path to the connect account video.
  static const String connectAccount = 'assets/images/onboarding/connect_account.mp4';

  // Apps
  /// The path to the gmail icon.
  static const String gmail = 'assets/images/onboarding/gmail.svg';
  /// The path to the outlook icon.
  static const String outlook = 'assets/images/onboarding/outlook.svg';
  /// The path to the apple imessage icon.
  static const String appleiMessage =
      'assets/images/onboarding/apple_imessage.svg';
  /// The path to the slack icon.
  static const String slack = 'assets/images/onboarding/slack.svg';
  /// The path to the microsoft teams icon.
  static const String microsoftTeams =
      'assets/images/onboarding/microsoft_teams.svg';
  /// The path to the linkedIn icon.
  static const String linkedIn = 'assets/images/onboarding/linkedin.svg';
  /// The path to the whatsApp icon.
  static const String whatsApp = 'assets/images/onboarding/whatsapp.svg';
  /// The path to the signal icon.
  static const String signal = 'assets/images/onboarding/signal.svg';
  /// The path to the telegram icon.
  static const String telegram = 'assets/images/onboarding/telegram.svg';
  /// The path to the weChat icon.
  static const String weChat = 'assets/images/onboarding/wechat.svg';
  /// The path to the discord icon.
  static const String discord = 'assets/images/onboarding/discord.svg';
  /// The path to the facebook icon.
  static const String facebook = 'assets/images/onboarding/facebook.svg';
  /// The path to the instagram icon.
  static const String instagram = 'assets/images/onboarding/instagram.svg';
  /// The path to the salesforce icon.
  static const String salesforce = 'assets/images/onboarding/salesforce.svg';
  /// The path to the google chat icon.
  static const String googleChat = 'assets/images/onboarding/googlechat.svg';
  /// The path to the threema icon.
  static const String threema = 'assets/images/onboarding/threema.svg';
}
