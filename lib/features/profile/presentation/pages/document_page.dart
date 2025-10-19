import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:intl/intl.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/about_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/about_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/about_state.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_state.dart';

enum DocumentType {
  legal,
  gettingStarted,
}

class DocumentPage extends BasePage {
  final DocumentType documentType;
  final String? legalDocumentEndpoint;

  const DocumentPage.legal({
    super.key,
    required this.legalDocumentEndpoint,
  }) : documentType = DocumentType.legal;

  const DocumentPage.gettingStarted({
    super.key,
  }) : documentType = DocumentType.gettingStarted,
       legalDocumentEndpoint = null;

  @override
  Widget build(BuildContext context) {
    switch (documentType) {
      case DocumentType.legal:
        final type = LegalDocumentType.fromEndpoint(legalDocumentEndpoint!);
        return BlocProvider(
          create: (context) =>
              BaseInjection.get<AboutBloc>()
                ..add(LoadLegalDocumentEvent(type: type)),
          child: _LegalDocumentContent(type: type),
        );
      case DocumentType.gettingStarted:
        return BlocProvider(
          create: (context) =>
              BaseInjection.get<SupportBloc>()
                ..add(const LoadGettingStartedEvent()),
          child: const _GettingStartedContent(),
        );
    }
  }
}

class _LegalDocumentContent extends StatelessWidget {
  final LegalDocumentType type;

  const _LegalDocumentContent({required this.type});

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,

        title: TypographyText.header(
          _getLegalDocumentTitle(type, l10n),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<AboutBloc, AboutState>(
        builder: (context, state) {
          if (state is AboutLoading) {
            return const _DocumentLoadingState();
          }

          if (state is AboutError) {
            return _buildErrorState(
              context,
              state.message ?? 'Unknown error',
              () {
                context.read<AboutBloc>().add(
                  LoadLegalDocumentEvent(type: type),
                );
              },
            );
          }

          if (state is AboutLoaded) {
            return _DocumentContent(
              title: state.document!.title,
              content: state.document!.content,
              lastUpdated: state.document!.lastUpdated,
              version: state.document!.version,
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  String _getLegalDocumentTitle(LegalDocumentType type, L10n l10n) {
    switch (type) {
      case LegalDocumentType.privacyPolicy:
        return l10n.privacyPolicy;
      case LegalDocumentType.termsOfUse:
        return l10n.termsOfUse;
      case LegalDocumentType.licenses:
        return l10n.licenses;
    }
  }
}

class _GettingStartedContent extends StatelessWidget {
  const _GettingStartedContent();

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,

        title: Text(
          l10n.gettingStarted,
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<SupportBloc, SupportState>(
        builder: (context, state) {
          if (state is SupportLoading) {
            return const _DocumentLoadingState();
          }

          if (state is SupportError) {
            return _buildErrorState(context, state.message, () {
              context.read<SupportBloc>().add(const LoadGettingStartedEvent());
            });
          }

          if (state is GettingStartedLoaded) {
            return _DocumentContent(
              title: state.gettingStarted.title,
              content: state.gettingStarted.content,
              lastUpdated: state.gettingStarted.lastUpdated,
              version: state.gettingStarted.version,
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

Widget _buildErrorState(
  BuildContext context,
  String message,
  VoidCallback onRetry,
) {
  final l10n = L10n.of(context)!;

  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.error_outline,
          size: 64,
          color: AppColors.textGreyColor,
        ),
        const SizedBox(height: 16),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textGreyColor),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: onRetry,
          child: Text(l10n.retry),
        ),
      ],
    ),
  );
}

class _DocumentContent extends StatelessWidget {
  final String title;
  final String content;
  final DateTime lastUpdated;
  final String version;

  const _DocumentContent({
    required this.title,
    required this.content,
    required this.lastUpdated,
    required this.version,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with metadata
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.update,
                      size: 16,
                      color: AppColors.textGreyColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${l10n.effectiveDate}: ${DateFormat('MMM dd, yyyy').format(lastUpdated)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGreyColor,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.info_outline,
                      size: 16,
                      color: AppColors.textGreyColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'v$version',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGreyColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Markdown content
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Markdown(
              data: content,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              styleSheet: MarkdownStyleSheet(
                h1: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                h2: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
                h3: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
                p: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  height: 1.5,
                ),
                listBullet: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                ),
                code: TextStyle(
                  backgroundColor: Colors.grey[100],
                  color: AppColors.textColor,
                  fontFamily: 'monospace',
                ),
                codeblockDecoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentLoadingState extends StatelessWidget {
  const _DocumentLoadingState();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header skeleton
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title skeleton
                Container(
                  height: 28,
                  width: double.infinity * 0.7,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 12),
                // Metadata skeleton
                Row(
                  children: [
                    Container(
                      height: 16,
                      width: 16,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      height: 12,
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      height: 16,
                      width: 16,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      height: 12,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Content skeleton
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Content lines skeleton
                  for (int i = 0; i < 8; i++) ...[
                    Container(
                      height: 16,
                      width: double.infinity * (i % 3 == 2 ? 0.6 : 1.0),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
