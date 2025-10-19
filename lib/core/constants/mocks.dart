import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/feedback_bottom_sheet.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/chip_entity.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/communication_app.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/onboarding_step.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:uuid/uuid.dart';

// Assessment question model
class AssessmentQuestion {
  final String question;
  final List<String> answers;
  
  AssessmentQuestion({required this.question, required this.answers});
}

// Persona types enum
enum PersonaType { work, family, personal }

// Persona traits data for different persona types
final Map<PersonaType, List<Map<String, String>>> personaTraits = {
  PersonaType.work: [
    {'left': 'Trusting', 'right': 'Skeptical'},
    {'left': 'Optimistic', 'right': 'Pragmatic'},
    {'left': 'Supporting', 'right': 'Dominant'},
    {'left': 'Matter of fact', 'right': 'Expressive'},
    {'left': 'Deliberate', 'right': 'Fast Paced'},
    {'left': 'Autonomous', 'right': 'Collaborative'},
    {'left': 'Risk Tolerant', 'right': 'Risk averse'},
  ],
  PersonaType.family: [
    {'left': 'Protective', 'right': 'Easygoing'},
    {'left': 'Emotionally Reserved', 'right': 'Emotionally Open'},
    {'left': 'Passive', 'right': 'Assertive'},
    {'left': 'Reassuring', 'right': 'Direct'},
    {'left': 'Stable', 'right': 'Reactive'},
    {'left': 'Listener', 'right': 'Fixer'},
    {'left': 'Peacemaker', 'right': 'Challenger'},
  ],
  PersonaType.personal: [
    {'left': 'Private', 'right': 'Open'},
    {'left': 'Humorous', 'right': 'Sincere'},
    {'left': 'Guarded', 'right': 'Affectionate'},
    {'left': 'Reflective', 'right': 'Reactive'},
    {'left': 'Low-key', 'right': 'High-key'},
    {'left': 'Casual', 'right': 'Composed'},
    {'left': 'Empathetic', 'right': 'Straightforward'},
  ],
};

// DISC Assessment Questions
final List<AssessmentQuestion> discAssessmentQuestions = [
  AssessmentQuestion(
    question: "When working on a team project, you prefer to:",
    answers: [
      "Take charge and direct the team",
      "Inspire and motivate others",
      "Support and collaborate with everyone",
      "Analyze and perfect the details"
    ],
  ),
  AssessmentQuestion(
    question: "In a meeting, you're most likely to:",
    answers: [
      "Present your ideas confidently",
      "Get everyone excited about possibilities",
      "Listen carefully to all viewpoints", 
      "Ask detailed questions about the plan"
    ],
  ),
  AssessmentQuestion(
    question: "When facing a deadline, you:",
    answers: [
      "Push through with determination",
      "Rally the team with enthusiasm",
      "Work steadily and help others",
      "Double-check everything is correct"
    ],
  ),
  AssessmentQuestion(
    question: "Your ideal work environment is:",
    answers: [
      "Fast-paced and challenging",
      "Dynamic and people-focused",
      "Stable and collaborative",
      "Organized and detail-oriented"
    ],
  ),
  AssessmentQuestion(
    question: "When making decisions, you:",
    answers: [
      "Decide quickly and move forward",
      "Consider how it affects relationships",
      "Seek input from trusted colleagues",
      "Gather all the facts first"
    ],
  ),
  AssessmentQuestion(
    question: "In conflicts, you tend to:",
    answers: [
      "Address issues directly and firmly",
      "Try to find a win-win solution",
      "Avoid confrontation when possible",
      "Focus on facts and procedures"
    ],
  ),
  AssessmentQuestion(
    question: "Your communication style is usually:",
    answers: [
      "Direct and to-the-point",
      "Enthusiastic and expressive",
      "Calm and supportive",
      "Precise and factual"
    ],
  ),
  AssessmentQuestion(
    question: "When starting new projects, you:",
    answers: [
      "Jump in and learn as you go",
      "Brainstorm creative possibilities",
      "Plan carefully with the team",
      "Research thoroughly before beginning"
    ],
  ),
];

/// This file contains mock data used for testing and development.
/// A class that holds mock data for the app.
class Mocks {
  Mocks._();

  /// A list of mock tones.
  static List<ToneModel> tones = [
    ToneModel(
      id: 1,
      uuid: const Uuid().v4(),
      title: 'Warm',
      value: 'Warm',
    ),
    ToneModel(
      id: 2,
      uuid: const Uuid().v4(),
      title: 'Crisp',
      value: 'Crisp',
    ),
    ToneModel(
      id: 3,
      uuid: const Uuid().v4(),
      title: 'Playful',
      value: 'Playful',
    ),
    ToneModel(
      id: 4,
      uuid: const Uuid().v4(),
      title: 'Encouraging',
      value: 'Encouraging',
    ),
    ToneModel(
      id: 5,
      uuid: const Uuid().v4(),
      title: 'Neutral',
      value: 'Neutral',
    ),
    ToneModel(
      id: 6,
      uuid: const Uuid().v4(),
      title: 'Confident',
      value: 'Confident',
    ),
    ToneModel(
      id: 7,
      uuid: const Uuid().v4(),
      title: 'Reflective',
      value: 'Reflective',
    ),
  ];

  /// A list of mock personas.
  static List<PersonaModel> personas = [
    PersonaModel(
      id: 1,
      uuid: const Uuid().v4(),
      title: 'Son',
      value: 'Son',
    ),
    PersonaModel(
      id: 2,
      uuid: const Uuid().v4(),
      title: 'Family Member',
      value: 'Family Member',
    ),
    PersonaModel(
      id: 3,
      uuid: const Uuid().v4(),
      title: 'Work Colleague',
      value: 'Work Colleague',
    ),
    PersonaModel(
      id: 4,
      uuid: const Uuid().v4(),
      title: 'Mentor',
      value: 'Mentor',
    ),
    PersonaModel(
      id: 5,
      uuid: const Uuid().v4(),
      title: 'Close Friend',
      value: 'Close Friend',
    ),
    PersonaModel(
      id: 6,
      uuid: const Uuid().v4(),
      title: 'Clear Leader',
      value: 'Clear Leader',
    ),
    PersonaModel(
      id: 7,
      uuid: const Uuid().v4(),
      title: 'Husband',
      value: 'Husband',
    ),
  ];

  /// A list of mock roles.
  static const List<ChipEntity> roles = [
    ChipEntity(
      id: 1,
      title: 'Leader',
      value: 'Leader',
    ),
    ChipEntity(
      id: 2,
      title: 'Colleague',
      value: 'Colleague',
    ),
    ChipEntity(
      id: 3,
      title: 'Husband / Wife / Partner',
      value: 'Husband-Wife-Partner',
    ),
    ChipEntity(
      id: 4,
      title: 'Parent',
      value: 'Parent',
    ),
    ChipEntity(
      id: 5,
      title: 'Sibling / Child / Family Member',
      value: 'Sibling-Child-Family Member',
    ),
    ChipEntity(
      id: 6,
      title: 'Close Friend',
      value: 'Close Friend',
    ),
    ChipEntity(
      id: 7,
      title: 'Acquaintance',
      value: 'Acquaintance',
    ),
  ];

  /// A list of mock traits.
  static const List<ChipEntity> traits = [
    ChipEntity(
      id: 1,
      title: 'Supportive',
      value: 'Supportive',
      selected: true,
    ),
    ChipEntity(
      id: 2,
      title: 'Grounded',
      value: 'Grounded',
      selected: true,
    ),
    ChipEntity(
      id: 3,
      title: 'Empathetic',
      value: 'Empathetic',
      selected: true,
    ),
    ChipEntity(
      id: 4,
      title: 'Intentional',
      value: 'Intentional',
      selected: true,
    ),
    ChipEntity(
      id: 5,
      title: 'Clear',
      value: 'Clear',
      selected: true,
    ),
    ChipEntity(
      id: 6,
      title: 'Warm',
      value: 'Warm',
      selected: true,
    ),
    ChipEntity(
      id: 7,
      title: 'Leader',
      value: 'Leader',
      selected: true,
    ),
    ChipEntity(
      id: 8,
      title: 'Tactful',
      value: 'Tactful',
      selected: true,
    ),
  ];

  /// A list of default trait models.
  static final List<TraitModel> defaultTraitList = [
    TraitModel(
      left: 'Analytical',
      keyLeft: 'analytical-impulsive',
      right: 'Impulsive',
      keyRight: 'analytical-impulsive',
      value: 0.5,
      leftDescription:
          'thinking carefully and logically about things, often breaking them down into smaller parts to understand or solve problems',
      rightDescription:
          'acting suddenly without careful thought or planning, often driven by emotion or instinct.',
    ),
    TraitModel(
      left: 'Impulsive',
      keyLeft: 'analytical-impulsive',
      right: 'Analytical',
      keyRight: 'analytical-impulsive',
      value: 0.5,
      leftDescription:
          'acting suddenly without careful thought or planning, often driven by emotion or instinct.',
      rightDescription:
          'thinking carefully and logically about things, often breaking them down into smaller parts to understand or solve problems',
    ),
    TraitModel(
      left: 'Empathetic',
      keyLeft: 'empathetic-apathetic',
      right: 'Apathetic',
      keyRight: 'empathetic-apathetic',
      value: 0.5,
      leftDescription:
          'showing an ability to understand and share the feelings of others, responding with care or sensitivity.',
      rightDescription:
          'showing little or no emotion, interest, or concern for others or for what is happening.',
    ),
    TraitModel(
      left: 'Apathetic',
      keyLeft: 'empathetic-apathetic',
      right: 'Empathetic',
      keyRight: 'empathetic-apathetic',
      value: 0.5,
      leftDescription:
          'showing little or no emotion, interest, or concern for others or for what is happening.',
      rightDescription:
          'showing an ability to understand and share the feelings of others, responding with care or sensitivity.',
    ),
    TraitModel(
      left: 'Cautious',
      keyLeft: 'cautious-reckless',
      right: 'Reckless',
      keyRight: 'cautious-reckless',
      value: 0.5,
      leftDescription:
          'acting carefully to avoid risk or danger, often thinking before doing or deciding.',
      rightDescription:
          'acting without thinking about the dangers or consequences; careless and irresponsible.',
    ),
    TraitModel(
      left: 'Reckless',
      keyLeft: 'cautious-reckless',
      right: 'Cautious',
      keyRight: 'cautious-reckless',
      value: 0.5,
      leftDescription:
          'acting without thinking about the dangers or consequences; careless and irresponsible.',
      rightDescription:
          'acting carefully to avoid risk or danger, often thinking before doing or deciding.',
    ),
    TraitModel(
      left: 'Bold',
      keyLeft: 'bold-timid',
      right: 'Timid',
      keyRight: 'bold-timid',
      value: 0.5,
      leftDescription:
          'showing confidence and willingness to take risks or face danger; not easily intimidated.',
      rightDescription:
          'lacking confidence or courage; easily frightened or hesitant to take risks.',
    ),
    TraitModel(
      left: 'Timid',
      keyLeft: 'bold-timid',
      right: 'Bold',
      keyRight: 'bold-timid',
      value: 0.5,
      leftDescription:
          'lacking confidence or courage; easily frightened or hesitant to take risks.',
      rightDescription:
          'showing confidence and willingness to take risks or face danger; not easily intimidated.',
    ),
    TraitModel(
      left: 'Idealistic',
      keyLeft: 'idealistic-cynical',
      right: 'Cynical',
      keyRight: 'idealistic-cynical',
      value: 0.5,
      leftDescription:
          'believing in high principles or ideals, often seeing things as they could be rather than as they are.',
      rightDescription:
          'believing that people are motivated by selfishness; distrustful of sincerity or idealism.',
    ),
    TraitModel(
      left: 'Cynical',
      keyLeft: 'idealistic-cynical',
      right: 'Idealistic',
      keyRight: 'idealistic-cynical',
      value: 0.5,
      leftDescription:
          'believing that people are motivated by selfishness; distrustful of sincerity or idealism.',
      rightDescription:
          'believing in high principles or ideals, often seeing things as they could be rather than as they are.',
    ),
    TraitModel(
      left: 'Realistic',
      keyLeft: 'realistic-naive',
      right: 'Naive',
      keyRight: 'realistic-naive',
      value: 0.5,
      leftDescription:
          'seeing and accepting things as they are, not as one wishes them to be; practical and sensible.',
      rightDescription:
          'lacking experience or judgment; too ready to believe or trust, especially without enough evidence.',
    ),
    TraitModel(
      left: 'Naive',
      keyLeft: 'realistic-naive',
      right: 'Realistic',
      keyRight: 'realistic-naive',
      value: 0.5,
      leftDescription:
          'lacking experience or judgment; too ready to believe or trust, especially without enough evidence.',
      rightDescription:
          'seeing and accepting things as they are, not as one wishes them to be; practical and sensible.',
    ),
  ];

  /// A list of trait models.
  static List<TraitModel> traitList = [
    TraitModel(
      left: 'Trusting',
      keyLeft: 'trusting-skeptical',
      right: 'Skeptical',
      keyRight: 'trust_level',
      value: 0.5,
      leftDescription:
          'Willing to rely on others, believing they are honest, sincere, or capable.',
      rightDescription:
          'Tending to doubt or question information, motives, or intentions.',
    ),
    TraitModel(
      left: 'Optimistic',
      keyLeft: 'optimistic-pragmatic',
      right: 'Pragmatic',
      keyRight: 'optimism',
      value: 0.5,
      leftDescription:
          'Expecting good outcomes, confident that things will turn out well.',
      rightDescription:
          'Focused on practical results, dealing with matters realistically and efficiently.',
    ),
    TraitModel(
      left: 'Supporting',
      keyLeft: 'supporting-dominant',
      right: 'Dominant',
      keyRight: 'supportiveness',
      value: 0.5,
      leftDescription:
          'Helpful and encouraging, willing to assist or stand by others.',
      rightDescription:
          'Preferring to lead or control situations, often taking charge.',
    ),
    TraitModel(
      left: 'Matter of Fact',
      keyLeft: 'matterOfFact-expressive',
      right: 'Expressive',
      keyRight: 'expressiveness',
      value: 0.5,
      leftDescription:
          'Expressing things plainly and objectively, focused only on facts without emotion or exaggeration.',
      rightDescription:
          'Openly showing thoughts or feelings, often through words or behavior.',
    ),
    TraitModel(
      left: 'Deliberate',
      keyLeft: 'deliberate-fastPaced',
      right: 'Fast Paced',
      keyRight: 'deliberation',
      value: 0.5,
      leftDescription:
          'Careful and thoughtful, acting with intention rather than impulse.',
      rightDescription:
          'Quick in action or decision-making, thriving in dynamic environments.',
    ),
    TraitModel(
      left: 'Autonomous',
      keyLeft: 'autonomous-collaborative',
      right: 'Collaborative',
      keyRight: 'autonomy',
      value: 0.5,
      leftDescription:
          'Independent and self-directed, preferring to act without external control.',
      rightDescription:
          'Team-oriented, valuing cooperation and shared responsibility.',
    ),
    TraitModel(
      left: 'Risk tolerant',
      keyLeft: 'riskTolerant-riskAverse',
      right: 'Risk averse',
      keyRight: 'risk_tolerance',
      value: 0.5,
      leftDescription:
          'Comfortable with uncertainty or loss, open to taking chances.',
      rightDescription:
          'Cautious and safety-minded, preferring to avoid uncertainty or loss.',
    ),
  ];

  /// A list of mock confident questions.
  static const List<String> confidentQuestions = [
    'Let’s get aligned before this moves forward, I’d rather catch it now than backtrack later.',
    'Let’s get aligned before this moves forward, I’d rather catch it now than backtrack later.',
    'Let’s get aligned before this moves forward, I’d rather catch it now than backtrack later.',
  ];

  /// A list of mock clear questions.
  static const List<String> clearQuestions = [
    'I’m always in your corner, even if I don’t have all the answers.',
    'I’m always in your corner, even if I don’t have all the answers.',
    'I’m always in your corner, even if I don’t have all the answers.',
  ];

  /// A list of mock grounded questions.
  static const List<String> groundedQuestions = [
    'Can we talk about this tonight when things are quieter? I want to make sure we’re on the same page.',
    'Can we talk about this tonight when things are quieter? I want to make sure we’re on the same page.',
    'Can we talk about this tonight when things are quieter? I want to make sure we’re on the same page.',
  ];

  /// A list of mock empathetic questions.
  static const List<String> empatheticQuestions = [
    'Can we talk about this tonight when things are quieter? I want to make sure we’re on the same page.',
    'Can we talk about this tonight when things are quieter? I want to make sure we’re on the same page.',
    'Can we talk about this tonight when things are quieter? I want to make sure we’re on the same page.',
  ];

  /// A list of mock warm questions.
  static const List<String> warmQuestions = [
    'Take the time you need. I trust your judgment.',
    'Take the time you need. I trust your judgment.',
    'Take the time you need. I trust your judgment.',
  ];

  /// A list of mock train questions.
  static const List<String> trainQuestions = [
    'write a message',
    'let’s go mobile',
    'send a message',
  ];

  /// A list of mock communication apps.
  static final List<CommunicationApp> apps = [
    CommunicationApp(name: 'Gmail', icon: Assets.gmail),
    CommunicationApp(name: 'Outlook', icon: Assets.outlook),
    CommunicationApp(name: 'Apple iMessage', icon: Assets.appleiMessage),
    CommunicationApp(name: 'Slack', icon: Assets.slack),
    CommunicationApp(name: 'Microsoft Teams', icon: Assets.microsoftTeams),
    CommunicationApp(name: 'LinkedIn', icon: Assets.linkedIn),
    CommunicationApp(name: 'WhatsApp', icon: Assets.whatsApp),
    CommunicationApp(name: 'Signal', icon: Assets.signal),
    CommunicationApp(name: 'Telegram', icon: Assets.telegram),
    CommunicationApp(name: 'WeChat', icon: Assets.weChat),
    CommunicationApp(name: 'Discord', icon: Assets.discord),
    CommunicationApp(name: 'Facebook Messenger', icon: Assets.facebook),
    CommunicationApp(name: 'Instagram DMs', icon: Assets.instagram),
    CommunicationApp(name: 'Salesforce Inbox', icon: Assets.salesforce),
    CommunicationApp(
      name: 'Google Chat',
      label: 'Google\nChat',
      icon: Assets.googleChat,
    ),
    CommunicationApp(name: 'Threema', icon: Assets.threema),
  ];

  /// A list of mock avatars.
  static final List<CommunicationApp> avatars = [
    CommunicationApp(name: 'Sona', icon: Assets.sona),
    CommunicationApp(name: 'The Rock', icon: Assets.sona),
    CommunicationApp(name: 'Zendaya', icon: Assets.sona),
    CommunicationApp(name: 'Brad Pitt', icon: Assets.sona),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'App Name', icon: null),
    CommunicationApp(name: 'Custom', icon: null),
  ];

  /// A list of mock voice list.
  static const List<ChipEntity> voiceList = [
    ChipEntity(
      id: 1,
      title: 'Jasper',
      value: 'Savy and relaxed',
      selected: true,
    ),
    ChipEntity(id: 2, title: 'Emily', value: 'Friendly and caring'),
    ChipEntity(id: 3, title: 'Luna', value: 'Calm and warm'),
    ChipEntity(id: 4, title: 'Milo', value: 'Energetic and fun'),
    ChipEntity(id: 5, title: 'Sora', value: 'Bright and cheerful'),
  ];

  /// A list of mock onboarding steps.
  static final List<OnboardingStep> onboardingSteps = [
    OnboardingStep(
      type: OnboardingStepType.personalityTraitsChart,
      image: Assets.step1,
    ),
    OnboardingStep(
      type: OnboardingStepType.personalityTraitsSetting,
      image: Assets.step1,
    ),
    OnboardingStep(
      type: OnboardingStepType.personalityTraitsEdit,
      image: Assets.step1,
    ),
    OnboardingStep(type: OnboardingStepType.roles, image: Assets.step1),
    OnboardingStep(type: OnboardingStepType.traits, image: Assets.step1),
    OnboardingStep(
      title: 'confident',
      type: OnboardingStepType.confident,
      image: Assets.step1,
    ),
    OnboardingStep(
      title: 'clear',
      type: OnboardingStepType.clear,
      image: Assets.step1,
    ),
    OnboardingStep(
      title: 'grounded',
      type: OnboardingStepType.grounded,
      image: Assets.step1,
    ),
    OnboardingStep(
      title: 'empathetic',
      type: OnboardingStepType.empathetic,
      image: Assets.step1,
    ),
    OnboardingStep(
      title: 'warm',
      type: OnboardingStepType.warm,
      image: Assets.step1,
    ),
    OnboardingStep(
      title: 'Where do you most communicate',
      type: OnboardingStepType.communicatePlatforms,
      image: Assets.step1,
    ),
    // OnboardingStep(type: OnboardingStepType.voiceWakeup, image: Assets.step6),
    // OnboardingStep(
    //   type: OnboardingStepType.voiceCustomWakeup,
    //   image: Assets.step6,
    // ),
    // OnboardingStep(
    //   type: OnboardingStepType.voiceTrainSona,
    //   image: Assets.step7,
    // ),
    // OnboardingStep(type: OnboardingStepType.voiceAvatar, image: Assets.step8),
    // OnboardingStep(
    //   type: OnboardingStepType.voiceAvatarList,
    //   image: Assets.step9,
    // ),
    // OnboardingStep(
    //   type: OnboardingStepType.voiceAvatarReview,
    //   image: Assets.step10,
    // ),
    // OnboardingStep(
    //   type: OnboardingStepType.voiceAvatarChoose,
    //   image: Assets.step11,
    // ),
    OnboardingStep(type: OnboardingStepType.sonaReady, image: Assets.step2),


    OnboardingStep(
      type: OnboardingStepType.sonaCompleted,
      image: Assets.stepCompleted,
    ),
  ];

  /// A list of mock feedback options.
  static List<FeedbackOption> feedbackOptions = [
    FeedbackOption(title: 'Inaccurate', value: 'inaccurate'),
    FeedbackOption(title: 'Not Clear', value: 'not_clear'),
    FeedbackOption(title: 'Tone Off', value: 'tone_off'),
    FeedbackOption(title: 'Too Short', value: 'too_short'),
    FeedbackOption(title: 'Not Helpful', value: 'not_helpful'),
  ];
}
