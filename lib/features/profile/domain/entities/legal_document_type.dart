enum LegalDocumentType {
  privacyPolicy('privacy-policy', 'Privacy Policy'),
  termsOfUse('terms-of-use', 'Terms of Use'),
  licenses('licenses', 'Licenses');

  const LegalDocumentType(this.endpoint, this.displayName);

  final String endpoint;
  final String displayName;

  static LegalDocumentType fromEndpoint(String endpoint) {
    return LegalDocumentType.values.firstWhere(
      (type) => type.endpoint == endpoint,
      orElse: () => throw ArgumentError('Unknown endpoint: $endpoint'),
    );
  }
}
