import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AssessmentQuestionPage extends StatefulWidget {
  final String question;
  final List<String> answers;
  final VoidCallback onContinue;
  final Function(String)? onAnswerSelected;

  const AssessmentQuestionPage({
    super.key,
    required this.question,
    required this.answers,
    required this.onContinue,
    this.onAnswerSelected,
  });

  @override
  State<AssessmentQuestionPage> createState() => _AssessmentQuestionPageState();
}

class _AssessmentQuestionPageState extends State<AssessmentQuestionPage>
    with SingleTickerProviderStateMixin {
  int? _selectedIndex;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onSelectOption(int index) {
    // Add haptic feedback for better UX
    HapticFeedback.selectionClick();

    setState(() {
      _selectedIndex = index;
    });

    // Call the callback if provided
    if (widget.onAnswerSelected != null) {
      widget.onAnswerSelected!(widget.answers[index]);
    }

    // Add a small animation when option is selected
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 12.h), // Subtitle to question gap
          
          // Question text
          Center(
            child: Text(
              widget.question,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          
          SizedBox(height: 16.h), // Question to options gap
          
          // Options
          ...widget.answers.asMap().entries.map((entry) {
            final index = entry.key;
            final answer = entry.value;
            
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h), // Between options
              child: _OptionTile(
                label: answer,
                isSelected: _selectedIndex == index,
                onTap: () => _onSelectOption(index),
              ),
            );
          }),
          
          SizedBox(height: 20.h), // Footer margin
          
          // Continue button
          SizedBox(
            width: double.infinity,
            height: 56.h,
            child: ElevatedButton(
              onPressed: _selectedIndex != null ? widget.onContinue : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                disabledBackgroundColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'Continue',
                style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: _selectedIndex != null ? Colors.white : Colors.grey.shade600,
                ),
              ),
            ),
          ),
          
          SizedBox(height: 20.h), // Final bottom margin
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isSelected 
        ? const Color(0xFF42B36B)  // your green from Figma
        : const Color(0xFFEDEDED);  // light grey from Figma
    final textColor = isSelected ? Colors.white : Colors.black87;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(20), // pill shape
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

