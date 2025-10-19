import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';

class AssessmentHeader extends StatelessWidget {
  const AssessmentHeader({
    super.key,
    required this.appName,        // e.g., "Sona"
    required this.subtitle,       // e.g., "Personality Discovery"
    this.logoAsset,               // optional: Assets.appName
  });

  final String appName;
  final String subtitle;
  final String? logoAsset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0), // top 16 like Figma
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // App logo or brand text
          if (logoAsset != null)
            SvgImageWidget(
              assetName: logoAsset!,
              height: 28, // compact logo height per mock
              color: const Color(0xFF1A1A1A),
            )
          else
            Text(
              appName, 
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1A1A),
              ),
            ),

          const SizedBox(height: 6), // logo → subtitle

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }
}