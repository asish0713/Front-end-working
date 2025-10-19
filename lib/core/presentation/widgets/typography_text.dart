import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/typography.dart';

/// A convenient widget that provides access to all typography styles
/// defined in the AppTypography system.
class TypographyText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final TextDirection? textDirection;
  final Locale? locale;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;
  final String? semanticsLabel;

  const TypographyText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.textDirection,
    this.locale,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.semanticsLabel,
  });

  // Heading styles
  static Widget heading1(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.heading1.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Heading styles
  static Widget heading1Inverse(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.heading1Inverse.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Heading styles
  static Widget heading3Inverse(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.heading3Inverse.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget heading2(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.heading2.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget heading3(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.heading3.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Subtitle style
  static Widget subtitle(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.subtitle.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Subtitle style
  static Widget subtitleSmall(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.subtitleSmall.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Body styles
  static Widget bodyLargeX(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.bodyLargeX.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Body styles
  static Widget bodyLarge(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.bodyLarge.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget bodyMedium(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.bodyMedium.copyWith(
        color: color,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget bodyMediumInverse(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.bodyMediumInverse.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget bodySmall(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.bodySmall.copyWith(
        color: color,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
      textAlign: textAlign,

      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Caption style
  static Widget caption(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    FontWeight? fontWeight,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.caption.copyWith(
        color: color,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
      maxLines: maxLines,

      overflow: overflow,
    );
  }

  // Section style
  static Widget section(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.section.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Button text style
  static Widget buttonText(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.buttonText.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Link text style
  static Widget linkText(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    Color? decorationColor,
    double? fontSize,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: TypographyText(
        text,
        key: key,
        style: AppTypography.linkText.copyWith(
          color: color,
          decorationColor: decorationColor,
          fontSize: fontSize,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }

  // Link text style
  static Widget linkTextMedium(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: TypographyText(
        text,
        key: key,
        style: AppTypography.linkTextMedium.copyWith(
          color: color,
          decorationColor: color,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }

  // Link text style
  static Widget linkTextRegular(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    Color? decorationColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: TypographyText(
        text,
        key: key,
        style: AppTypography.linkTextRegular.copyWith(
          color: color,
          decorationColor: decorationColor,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }

  // Placeholder text style
  static Widget placeholderText(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.placeholderText.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Profile-specific text styles

  /// Profile Page Title - "Settings" title
  static Widget profileTitle(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileTitle.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile Section Title - Section headers like "ACCOUNT & SUBSCRIPTION"
  static Widget profileSectionTitle(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileSectionTitle.copyWith(
        color: color,
        fontSize: fontSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile Item Text - Individual item titles in sections
  static Widget profileItemText(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileItemText.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile User Name - User's display name
  static Widget profileUserName(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileUserName.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile User Email - User's email address
  static Widget profileUserEmail(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileUserEmail.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile Subscription Label - "Subscription" label
  static Widget profileSubscriptionLabel(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileSubscriptionLabel.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile Subscription Value - Subscription status value
  static Widget profileSubscriptionValue(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileSubscriptionValue.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  /// Profile Subscription Value - Subscription status value
  static Widget profileRole(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.profileRole.copyWith(
        color: color,
        fontSize: fontSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Analytical, Autonomous...
  static Widget traitHighligh(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.traitHighlight.copyWith(
        color: color,
        fontSize: fontSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget header(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.header.copyWith(
        color: color,
        fontSize: fontSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget contactTitle(
    String text, {
    Key? key,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    Color? color,
    double? fontSize,
  }) {
    return TypographyText(
      text,
      key: key,
      style: AppTypography.contactTitle.copyWith(
        color: color,
        fontSize: fontSize,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      textDirection: textDirection,
      locale: locale,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
      semanticsLabel: semanticsLabel,
    );
  }
}
