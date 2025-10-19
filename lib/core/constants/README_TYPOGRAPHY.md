# Typography System Documentation

## Overview

The Sona app uses a comprehensive typography system built with the Inter font family to ensure design consistency across the entire application. This system provides predefined text styles for different use cases, making it easy to maintain consistent typography throughout the app.

## Font Family

- **Primary Font**: Inter (via Google Fonts)
- **Font Weights**: Regular (400), Medium (500), Semi-Bold (600), Bold (700)

## Text Styles

### Headings

#### Heading 1
- **Usage**: Main title on introductory screens
- **Example**: "Talk with Sona."
- **Font Size**: 36px
- **Font Weight**: Bold
- **Line Height**: 1.2
- **Default Color**: Black (#000000)

#### Heading 2
- **Usage**: Primary questions or prompts on onboarding screens
- **Example**: "What's your name?", "Are you an introvert or an extrovert?"
- **Font Size**: 28px
- **Font Weight**: Semi-Bold
- **Line Height**: 1.25
- **Default Color**: Black (#000000)

#### Heading 3
- **Usage**: Screen titles, secondary questions
- **Example**: "Sona" in top header, "Which is Confident?", "Would you say this"
- **Font Size**: 22px
- **Font Weight**: Medium
- **Line Height**: 1.27
- **Default Color**: Black (#000000)

### Subtitle
- **Usage**: Key introductory phrases or section titles
- **Example**: "Our commitment to you"
- **Font Size**: 18px
- **Font Weight**: Medium
- **Line Height**: 1.18
- **Default Color**: Black (#000000)

### Body Text

#### Body Large
- **Usage**: Longer paragraphs of content
- **Example**: Lorem Ipsum text blocks
- **Font Size**: 20px
- **Font Weight**: Regular
- **Line Height**: 1.4
- **Default Color**: Black (#000000)

#### Body Medium
- **Usage**: General descriptive text, list items, interactive button labels
- **Example**: "Sona helps your voice adapt...", checklist items
- **Font Size**: 16px
- **Font Weight**: Regular
- **Line Height**: 1.5
- **Default Color**: Black (#000000)

#### Body Small
- **Usage**: Secondary descriptive text, sub-descriptions
- **Example**: "Your messages are personal and private"
- **Font Size**: 14px
- **Font Weight**: Regular
- **Line Height**: 1.43
- **Default Color**: Black (#000000)

### Caption/Label
- **Usage**: Input field hints, legal disclaimers, small explanatory notes
- **Example**: "First Name" placeholder, "By using this app, you agree to our Privacy Policy"
- **Font Size**: 12px
- **Font Weight**: Regular
- **Line Height**: 1.33
- **Default Color**: Black (#000000)

### Special Text Styles

#### Button Text
- **Usage**: Interactive button labels
- **Example**: "Continue", "Yes", "No", "Introvert"
- **Font Size**: 16px
- **Font Weight**: Semi-Bold
- **Line Height**: 1.25
- **Default Color**: White (#FFFFFF)

#### Link Text
- **Usage**: Clickable links
- **Example**: "Privacy Policy", "What is an Introvert or extrovert"
- **Font Size**: 14px
- **Font Weight**: Regular
- **Line Height**: 1.43
- **Default Color**: Blue (#1B6EF3)
- **Decoration**: Underlined

#### Placeholder Text
- **Usage**: Input field placeholders
- **Example**: "First Name" placeholder
- **Font Size**: 16px
- **Font Weight**: Regular
- **Line Height**: 1.5
- **Default Color**: Light Gray (#ACAAA3)

## Implementation

### Method 1: Using TypographyText Widget (Recommended)

```dart
import 'package:your_app/core/presentation/widgets/typography_text.dart';

// Headings
TypographyText.heading1('Talk with Sona.');
TypographyText.heading2('What\'s your name?');
TypographyText.heading3('Which is Confident?');

// Subtitle
TypographyText.subtitle('Our commitment to you');

// Body text
TypographyText.bodyLarge('Long paragraph text...');
TypographyText.bodyMedium('Regular body text');
TypographyText.bodySmall('Small descriptive text');

// Special styles
TypographyText.buttonText('Continue');
TypographyText.linkText('Privacy Policy', onTap: () {});
TypographyText.placeholderText('First Name');
TypographyText.caption('Legal disclaimer text');
```

### Method 2: Using TextStyle Directly

```dart
import 'package:your_app/core/constants/typography.dart';

Text('Talk with Sona.', style: AppTypography.heading1);
Text('What\'s your name?', style: AppTypography.heading2);
Text('Continue', style: AppTypography.buttonText);
```

### Custom Colors

You can override the default colors for any text style:

```dart
// Using TypographyText widget
TypographyText.heading1(
  'Custom colored heading',
  color: Colors.blue,
);

// Using TextStyle directly
Text(
  'Custom colored text',
  style: AppTypography.heading1.copyWith(color: Colors.blue),
);
```

### Inverse Text Styles

For white text on dark backgrounds, use the inverse variants:

```dart
// Using TypographyText widget
TypographyText.heading1(
  'White text on dark background',
  color: AppColors.textInverse,
);

// Using predefined inverse styles
Text('White heading', style: AppTypography.heading1Inverse);
Text('White body text', style: AppTypography.bodyMediumInverse);
```

## Color System

The typography system uses these predefined colors:

- **Primary Text**: Black (#000000)
- **Inverse Text**: White (#FFFFFF)
- **Link Text**: Blue (#1B6EF3)
- **Placeholder Text**: Light Gray (#ACAAA3)

## Best Practices

1. **Consistency**: Always use the predefined typography styles instead of creating custom ones
2. **Hierarchy**: Use heading styles to establish clear visual hierarchy
3. **Readability**: Choose appropriate body text sizes for different content types
4. **Accessibility**: Ensure sufficient contrast between text and background colors
5. **Responsive**: The typography system works well across different screen sizes

## Migration Guide

If you're updating existing text in your app:

1. Replace hardcoded `TextStyle` with `AppTypography` styles
2. Use `TypographyText` widget for new text elements
3. Update color references to use `AppColors` constants
4. Test text rendering across different devices and screen sizes

## Example Usage in Components

```dart
class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TypographyText.heading1('Talk with Sona.'),
            const SizedBox(height: 16),
            TypographyText.subtitle('Our commitment to you'),
            const SizedBox(height: 24),
            TypographyText.bodyMedium(
              'Sona helps your voice adapt to different situations.',
            ),
            const SizedBox(height: 32),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: TypographyText.buttonText('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Dependencies

The typography system requires:
- `google_fonts: ^6.1.0` (for Inter font)
- Flutter Material Design

Make sure these dependencies are included in your `pubspec.yaml` file.
