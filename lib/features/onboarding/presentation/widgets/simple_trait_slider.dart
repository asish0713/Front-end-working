// lib/features/onboarding/presentation/widgets/simple_trait_slider.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SimpleTraitSlider extends StatefulWidget {
  final String leftLabel;
  final String rightLabel;
  final double initialValue; // Value from 0.0 to 1.0
  final ValueChanged<double>? onChanged;

  const SimpleTraitSlider({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    this.initialValue = 0.5,
    this.onChanged,
  });

  @override
  State<SimpleTraitSlider> createState() => _SimpleTraitSliderState();
}

class _SimpleTraitSliderState extends State<SimpleTraitSlider> {
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = GoogleFonts.inter(
      color: Colors.black,
      fontSize: 13.sp,
      fontWeight: FontWeight.w500,
    );

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.leftLabel, style: labelStyle),
            Text(widget.rightLabel, style: labelStyle),
          ],
        ),
        SizedBox(height: 8.h),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 0.75.h,
            activeTrackColor: const Color(0xFFE1DFDB),
            inactiveTrackColor: const Color(0xFFE1DFDB),
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.5.r),
            thumbColor: const Color(0xFF28C46A),
            overlayShape: SliderComponentShape.noOverlay,
            tickMarkShape: RoundSliderTickMarkShape(tickMarkRadius: 1.5.r),
            activeTickMarkColor: Colors.black,
            inactiveTickMarkColor: Colors.black,
          ),
          child: Slider(
            value: _currentValue,
            min: 0.0,
            max: 1.0,
            divisions: 4, // NEW VALUE FOR 5 POINTS
            onChanged: (value) {
              setState(() {
                _currentValue = value;
              });
              widget.onChanged?.call(value);
            },
          ),
        ),
      ],
    );
  }
}