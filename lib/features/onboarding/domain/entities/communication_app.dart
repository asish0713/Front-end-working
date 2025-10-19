/// Domain entity representing a communication app for onboarding.
/// Contains app information like name, icon, label, and selection state.
/// Used in onboarding flow for selecting preferred communication apps.
class CommunicationApp {
  /// Creates a [CommunicationApp] with required fields.
  CommunicationApp({
    required this.name,
    required this.icon,
    this.label,
    this.isSelected = false,
  });

  /// Factory constructor to create a [CommunicationApp] from JSON.
  factory CommunicationApp.fromJson(Map<String, dynamic> json) =>
      CommunicationApp(
        name: json['name'] as String,
        icon: json['icon'] as String?,
        label: json['label'] as String?,
        isSelected: (json['isSelected'] ?? false) as bool,
      );

  /// Name of the communication app.
  final String name;

  /// Icon asset or URL for the app.
  final String? icon;

  /// Optional label for the app.
  String? label;

  /// Whether the app is currently selected.
  bool isSelected;

  /// Converts this communication app entity to JSON.
  Map<String, dynamic> toJson() => {
    'type': 'CommunicationApp',
    'name': name,
    'icon': icon,
    'label': label,
    'isSelected': isSelected,
  };

  /// Returns a string representation of the communication app entity.
  @override
  String toString() {
    return 'CommunicationApp(name: $name, icon: $icon, label: $label, isSelected: $isSelected)';
  }
}