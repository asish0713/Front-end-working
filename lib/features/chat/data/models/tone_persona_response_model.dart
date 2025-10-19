import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';

/// A response model that contains lists of tones and personas.
///
/// This class is typically used to deserialize API responses
/// where tones and personas are returned together.
class TonePersonaResponseModel {
  /// Creates a [TonePersonaResponseModel].
  ///
  /// - [tones]: A list of available tone models.
  /// - [personas]: A list of available persona models.
  TonePersonaResponseModel({
    required this.tones,
    required this.personas,
  });

  /// Creates a [TonePersonaResponseModel] instance from a JSON map.
  ///
  /// Expects the following keys in [json]:
  /// - `tones`: A list of tone objects.
  /// - `personas`: A list of persona objects.
  ///
  /// Example input:
  /// ```json
  /// {
  ///   "tones": [
  ///     { "id": 1, "uuid": "abc", "title": "Friendly", "value": "friendly" }
  ///   ],
  ///   "personas": [
  ///     { "id": 1, "uuid": "xyz", "title": "Advisor", "value": "advisor" }
  ///   ]
  /// }
  /// ```
  factory TonePersonaResponseModel.fromJson(Map<String, dynamic> json) {
    return TonePersonaResponseModel(
      tones: (json['tones'] as List<dynamic>)
          .map((e) => ToneModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      personas: (json['personas'] as List<dynamic>)
          .map((e) => PersonaModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// The list of tone models.
  final List<ToneModel> tones;

  /// The list of persona models.
  final List<PersonaModel> personas;

  /// Returns a string representation of the response.
  @override
  String toString() {
    return 'TonePersonaResponseModel(tones: $tones, personas: $personas)';
  }
}
