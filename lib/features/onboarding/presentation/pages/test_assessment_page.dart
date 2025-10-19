import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Simple working assessment page to verify routing and bypass login
class TestAssessmentPage extends StatefulWidget {
  const TestAssessmentPage({super.key});

  @override
  State<TestAssessmentPage> createState() => _TestAssessmentPageState();
}

class _TestAssessmentPageState extends State<TestAssessmentPage> {
  int currentQuestion = 1;
  final int totalQuestions = 8;
  int? selectedAnswer;

  final List<String> questions = [
    "When working on a team project, you prefer to:",
    "In a meeting, you're most likely to:",
    "When facing a deadline, you:",
    "Your ideal work environment is:",
    "When making decisions, you:",
    "In social situations, you:",
    "Your approach to problems is:",
    "You are motivated by:",
  ];

  final List<List<String>> answers = [
    ["Take charge and direct the team", "Inspire and motivate others", "Support and collaborate with everyone", "Analyze and perfect the details"],
    ["Present your ideas confidently", "Get everyone excited about possibilities", "Listen carefully to all viewpoints", "Ask detailed questions about the plan"],
    ["Push through with determination", "Rally the team with enthusiasm", "Work steadily and help others", "Double-check everything is correct"],
    ["Fast-paced and challenging", "Dynamic and people-focused", "Stable and collaborative", "Organized and detail-oriented"],
    ["Decide quickly and move forward", "Consider how it affects relationships", "Seek input from trusted colleagues", "Gather all the facts first"],
    ["Lead conversations", "Make everyone feel welcome", "Listen and support", "Observe and analyze"],
    ["Direct and results-focused", "Creative and innovative", "Steady and methodical", "Detailed and systematic"],
    ["Achievement and results", "Recognition and relationships", "Stability and harmony", "Accuracy and quality"],
  ];

  void nextQuestion() {
    if (selectedAnswer != null) {
      if (currentQuestion < totalQuestions) {
        setState(() {
          currentQuestion++;
          selectedAnswer = null;
        });
      } else {
        // Assessment complete
        context.go('/dashboard');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Custom header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Stack(
                    children: [
                      Center(
                        child: Container(
                          width: 60,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Center(
                            child: Text(
                              'SONA',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        child: Text(
                          '$currentQuestion of $totalQuestions',
                          style: const TextStyle(
                            color: Colors.black,
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Personality Discovery',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: 'Inter',
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      height: 1.32,
                      letterSpacing: -0.17,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            // Question content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Text(
                      questions[currentQuestion - 1],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1E1E1E),
                        fontFamily: 'Inter',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        height: 1.32,
                      ),
                    ),
                    const SizedBox(height: 40),
                    
                    // Answer options
                    Expanded(
                      child: ListView.builder(
                        itemCount: answers[currentQuestion - 1].length,
                        itemBuilder: (context, index) {
                          final isSelected = selectedAnswer == index;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedAnswer = index;
                                });
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isSelected ? const Color(0xFF7C3AED) : Colors.white,
                                  border: Border.all(
                                    color: isSelected ? const Color(0xFF7C3AED) : const Color(0xFFE5E5E5),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  answers[currentQuestion - 1][index],
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : const Color(0xFF1E1E1E),
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    
                    // Continue button
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: selectedAnswer != null ? nextQuestion : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7C3AED),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            currentQuestion < totalQuestions ? 'Continue' : 'Complete Assessment',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}