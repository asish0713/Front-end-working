import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/document_page.dart';

class LegalDocumentPage extends BasePage {
  final String typeEndpoint;

  const LegalDocumentPage({
    super.key,
    required this.typeEndpoint,
  });

  @override
  Widget build(BuildContext context) {
    return DocumentPage.legal(legalDocumentEndpoint: typeEndpoint);
  }
}
