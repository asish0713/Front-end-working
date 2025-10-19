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
          // Question Text with exact Figma styling
          SizedBox(
            width: 345, // CHANGED: Set width from Figma
            child: Text(
              widget.question,
              textAlign: TextAlign.center,
              // CHANGED: Updated TextStyle to match Figma specs
              style: const TextStyle(
                color: Color(0xFF1E1E1E), // This is closer to #000
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 1.40, // 140% line height
                letterSpacing: -0.16,
              ),
            ),
          ),
          const SizedBox(height: 128), // CHANGED: Spacing from Figma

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
                  // Notify parent about the selected answer
                  widget.onAnswerSelected?.call(index, widget.answers[index]);
                },
              );
            },
          ),
          
          const SizedBox(height: 190), // CHANGED: Replaced Spacer with exact spacing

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

  // --- We will now build these two button methods ---
  Widget _buildAnswerButton({required String text, required bool isSelected, required VoidCallback onTap}) {
    return Material(
      color: isSelected 
          ? const Color(0xFF28C46A) // Selected green background
          : const Color.fromRGBO(236, 236, 235, 0.80), // Unselected: rgba(236,236,235,0.80)
      borderRadius: BorderRadius.circular(18), // 18px border radius
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          width: 361, // Exact width from Figma
          height: 48, // 48px height from Figma
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Center(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black, // Black for unselected, white for selected
                fontFamily: 'Inter',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                height: 1.32,
                letterSpacing: 0.07,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton({required bool isEnabled, required VoidCallback? onTap}) {
    return SizedBox(
      width: 361, // Exact width from Figma
      height: 52, // Height from Figma
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled 
              ? const Color(0xFF000000) // Enabled: black background
              : const Color.fromRGBO(203, 201, 195, 0.90), // Disabled: rgba(203,201,195,0.90)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isEnabled ? 18 : 20), // 18px enabled, 20px disabled
          ),
          elevation: 0,
        ),
        child: Text(
          'Continue',
          style: TextStyle(
            color: isEnabled 
                ? Colors.white // Enabled: white text
                : const Color(0xFF6D6D72), // Disabled: #6D6D72
            fontFamily: 'Inter',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 1.32,
            letterSpacing: -0.16,
          ),
        ),
      ),
    );
  }
}