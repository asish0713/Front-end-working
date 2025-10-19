import 'package:flutter/material.dart';

class AssessmentQuestionPage extends StatefulWidget {
  final String question;
  final List<String> answers;
  final VoidCallback onContinue;
  final Function(int answerIndex, String answerText)? onAnswerSelected;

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

class _AssessmentQuestionPageState extends State<AssessmentQuestionPage> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final bool isAnswerSelected = _selectedIndex != null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Question Text
          SizedBox(
            width: 345,
            child: Text(
              widget.question,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF1E1E1E),
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 1.40,
                letterSpacing: -0.16,
              ),
            ),
          ),
          const SizedBox(height: 128),

          // Answer Buttons
          ListView.separated(
            itemCount: widget.answers.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final isSelected = _selectedIndex == index;
              return _buildAnswerButton(
                text: widget.answers[index],
                isSelected: isSelected,
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                  widget.onAnswerSelected?.call(index, widget.answers[index]);
                },
              );
            },
          ),
          
          // FIX: Replaced the fixed SizedBox with a Spacer to prevent overflow.
          const Spacer(),

          // Continue Button
          _buildContinueButton(
            isEnabled: isAnswerSelected,
            onTap: isAnswerSelected ? widget.onContinue : null,
          ),
          const SizedBox(height: 6),
        ],
      ),
    );
  }

  // --- Button Builder Methods with Updated Styling ---

  Widget _buildAnswerButton({required String text, required bool isSelected, required VoidCallback onTap}) {
    // UPDATED: Colors now match the new Figma design
    final Color selectedColor = const Color(0xFF28A745); // A standard, accessible green
    final Color unselectedColor = const Color(0xFFE8E8E8); // A light, neutral gray
    
    return Material(
      color: isSelected ? selectedColor : unselectedColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          width: 361,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.black,
                fontFamily: 'Inter',
                fontSize: 15,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton({required bool isEnabled, required VoidCallback? onTap}) {
    // UPDATED: Styles for enabled and disabled states to match Figma
    return SizedBox(
      width: 361,
      height: 48,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled 
              ? Colors.black // Enabled: Solid black background
              : const Color(0xFFE8E8E8), // Disabled: Light gray to match unselected answers
          foregroundColor: isEnabled ? Colors.white : Colors.grey[400], // Text color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
        ),
        child: Text(
          'Continue',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.16,
          ),
        ),
      ),
    );
  }
}