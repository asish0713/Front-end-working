import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sona_mobile/app.dart';
import 'package:sona_mobile/core/di/service_locator.dart' as di;

import 'package:sona_mobile/features/auth/data/models/subscription_model.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';
import 'package:sona_mobile/features/auth/data/models/user_preference_model.dart';
import 'package:sona_mobile/features/chat/data/models/chat_message/chat_message_model.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/tone_model.dart';


Future<void> init() async {
  // Ensure Flutter engine is ready.
  WidgetsFlutterBinding.ensureInitialized();

  // Force portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // remove if you don't want upside-down
  ]);
}

void main() async {
  // Initialize Hive for local storage.
  await Hive.initFlutter();

  // Register Hive adapters for custom objects.
  Hive
    ..registerAdapter(ToneModelAdapter())
    ..registerAdapter(PersonaModelAdapter())
    ..registerAdapter(ChatMessageModelAdapter())
    ..registerAdapter(DashboardToneModelAdapter())
    ..registerAdapter(DashboardPersonaModelAdapter())
    // Profile adapters
    ..registerAdapter(UserModelAdapter())
    ..registerAdapter(UserPreferenceModelAdapter())
    ..registerAdapter(PersonalityTraitsSettingModelAdapter())
    ..registerAdapter(SubscriptionModelAdapter());

  // Initialize Dependency Injection
  await di.init();



  runApp(const MyApp());
}
