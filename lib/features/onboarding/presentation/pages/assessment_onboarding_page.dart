import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/assessment_question_page.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// New clean assessment onboarding page for the 8-question flow.
class AssessmentOnboardingPage extends StatefulWidget {
  const AssessmentOnboardingPage({super.key});

  @override
  State<AssessmentOnboardingPage> createState() => _AssessmentOnboardingPageState();
}

class _AssessmentOnboardingPageState extends State<AssessmentOnboardingPage> {
  final PageController _pageController = PageController();
  final List<AssessmentQuestion> _questions = discAssessmentQuestions;
  final List<AssessmentResult> _results = [];

  void _saveAnswer(int questionIndex, String question, int answerIndex, String answerText) {
    // Remove existing answer for this question if any
    _results.removeWhere((result) => result.questionIndex == questionIndex);
    
    // Add new answer
    _results.add(AssessmentResult(
      questionIndex: questionIndex,
      question: question,
      selectedAnswerIndex: answerIndex,
      selectedAnswerText: answerText,
      timestamp: DateTime.now(),
    ));

    print('Saved answer for Q${questionIndex + 1}: $answerText');
  }

  void _nextPage() {
    final currentPage = _pageController.page?.toInt() ?? 0;
    if (currentPage < _questions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Completed all questions, go to assessment results page
      print('Assessment completed! Collected ${_results.length} answers.');
      context.go('/assessment-results?type=work'); // Default to work persona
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
            // Custom header with progress indicator
            _buildCustomHeader(),
            
            // ADDED: New SizedBox for spacing
            const SizedBox(height: 18),
            
            // Questions PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _questions.length,
                itemBuilder: (context, index) {
                  final item = _questions[index];
                  return AssessmentQuestionPage(
                    question: item.question,
                    answers: item.answers,
                    onContinue: _nextPage,
                    onAnswerSelected: (answerIndex, answerText) {
                      _saveAnswer(index, item.question, answerIndex, answerText);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHeader() {
    final currentPage = (_pageController.hasClients && _pageController.page != null) 
        ? _pageController.page!.toInt() + 1 
        : 1;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          
          // Header layout with centered logo and right-aligned progress
          Stack(
            children: [
              // Centered Sona Logo
              Center(
                child: SizedBox(
                  width: 60,
                  height: 19.765,
                  child: SvgPicture.string(
                    _logoSvg,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              
              // Progress indicator in right corner
              Positioned(
                right: 0,
                child: Text(
                  '$currentPage of ${_questions.length}',
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.32,
                    letterSpacing: 0.28,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 41.94),
          
          // "Personality Discovery" title
          SizedBox(
            width: 361, // CHANGED: Width from Figma
            child: Text(
              'Personality Discovery',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF000000), // CHANGED: Exact black color
                fontFamily: 'Inter',
                fontSize: 17, // CHANGED: Font size from Figma
                fontWeight: FontWeight.w500, // CHANGED: Font weight from Figma
                height: 1.32, // CHANGED: Line height from Figma
                letterSpacing: -0.17, // CHANGED: Letter spacing from Figma
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const String _logoSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" width="60" height="21" viewBox="0 0 60 21" fill="none">
  <g clip-path="url(#clip0_35_9670)">
    <path d="M8.09889 8.57062V8.56207L7.95207 8.5129L6.74296 8.10675C5.60941 7.72625 4.77599 7.31368 4.25132 6.89684C3.99439 6.69376 3.81086 6.46931 3.68779 6.21921C3.56472 5.9691 3.50426 5.68907 3.50426 5.36842C3.50426 5.0093 3.57767 4.68865 3.72665 4.39793C3.87348 4.10721 4.09802 3.84214 4.40462 3.60058C5.02645 3.11534 5.76271 2.87378 6.65659 2.87165C7.60877 2.87165 8.33639 3.11106 8.88913 3.57066C9.46562 4.05163 9.81755 4.56894 9.97301 5.13542L9.99028 5.19741L10.0572 5.42828L12.6331 4.3509L12.5467 4.11362C12.3437 3.53646 11.9961 2.96143 11.5103 2.3864C11.0094 1.79641 10.3465 1.30261 9.53255 0.900734C8.69481 0.492443 7.72536 0.291504 6.62852 0.291504C5.52953 0.291504 4.51905 0.518095 3.62302 0.979827C2.72914 1.43942 2.01878 2.0572 1.51355 2.83317C1.00615 3.607 0.749217 4.46206 0.751376 5.3727C0.751376 6.05888 0.859333 6.6788 1.07956 7.23031C1.29979 7.78183 1.6323 8.26066 2.07492 8.65826C2.92994 9.42995 4.02893 10.0456 5.3568 10.5095L6.51625 10.9156C7.92184 11.3816 8.91936 11.8861 9.498 12.3949C9.78517 12.6471 9.9946 12.9271 10.1349 13.2371C10.2753 13.5492 10.3465 13.8955 10.3465 14.2846C10.3465 14.742 10.2623 15.1396 10.0961 15.4859C9.92983 15.8322 9.68369 16.1315 9.3447 16.3923C8.65594 16.9181 7.82468 17.1832 6.80557 17.1832C5.79942 17.1832 4.95088 16.8647 4.20598 16.2106C3.45676 15.5522 2.94721 14.7185 2.66652 13.6796L2.65357 13.6262L2.59311 13.3889L0 14.4299L0.0647738 14.6608C0.522509 16.264 1.384 17.5316 2.6363 18.4273C3.87779 19.3187 5.26179 19.7698 6.75807 19.7698C7.7707 19.7698 8.75958 19.5774 9.71607 19.1926C10.6855 18.8035 11.4974 18.19 12.1321 17.3585C12.782 16.5141 13.1016 15.471 13.1016 14.261C13.1016 12.7754 12.6417 11.5505 11.7068 10.6634C10.8237 9.81901 9.61891 9.12641 8.09889 8.57062Z" fill="black"/>
    <path d="M42.1485 5.23542L42.1549 5.22473L41.9563 5.11785C41.1725 4.69887 40.2679 4.49365 39.2552 4.49365H39.2379C38.1066 4.49365 37.1501 4.72238 36.3922 5.20763C35.8999 5.52186 35.4897 5.90878 35.1615 6.36196V4.67749H32.3741V19.5277H35.2371V10.6586C35.2371 9.87198 35.3904 9.22641 35.6776 8.70268C35.9734 8.17041 36.362 7.78136 36.8608 7.50774C37.366 7.23412 37.936 7.09517 38.5988 7.09517C39.0803 7.09517 39.497 7.16785 39.8576 7.3068C40.2182 7.44788 40.5248 7.6531 40.7882 7.93313C41.0495 8.21102 41.2459 8.5445 41.3798 8.93996C41.5137 9.33543 41.5828 9.79716 41.5828 10.3294V19.532H44.4458V10.1819C44.4458 8.93783 44.2385 7.8861 43.8002 7.03532C43.4051 6.26149 42.848 5.65653 42.1485 5.23542Z" fill="black"/>
    <path d="M28.8802 8.15545C28.2735 7.00112 27.4142 6.09689 26.3238 5.45559C25.227 4.81216 23.951 4.49365 22.5195 4.49365C21.088 4.49365 19.8119 4.81002 18.7151 5.45559C17.6204 6.09475 16.7632 7.00325 16.1565 8.15545C15.5476 9.31191 15.2454 10.6586 15.2454 12.1806C15.2454 13.692 15.2454 15.028 16.1565 16.178C16.7632 17.326 17.6204 18.2281 18.7151 18.8672C19.8098 19.5106 21.0858 19.8292 22.5195 19.8292C23.951 19.8292 25.227 19.5106 26.3238 18.8672C27.4142 18.2281 28.2735 17.3238 28.8802 16.178C29.4913 15.028 29.7914 13.6898 29.7914 12.1806C29.7914 10.6608 29.4913 9.31405 28.8802 8.15545ZM25.0823 16.535L25.0608 16.55C24.4217 16.9925 23.6033 17.2234 22.5691 17.2234C21.5219 17.2234 20.6972 16.9861 20.0537 16.5329C19.3952 16.0669 18.9137 15.4641 18.5942 14.6988C18.2725 13.925 18.1084 13.087 18.1084 12.1742C18.1084 11.2615 18.2703 10.4214 18.5942 9.63897C18.9137 8.86942 19.3952 8.26019 20.0537 7.78777C20.695 7.33031 21.5219 7.0909 22.567 7.0909C23.612 7.0909 24.4389 7.33031 25.078 7.78777C25.7366 8.26019 26.218 8.86942 26.5376 9.63897C26.8593 10.4214 27.0234 11.2615 27.0234 12.1742C27.0234 13.087 26.8615 13.9271 26.5376 14.6967C26.218 15.4598 25.7387 16.0626 25.0802 16.5308L25.0823 16.535Z" fill="black"/>
    <path d="M59.5592 7.96574C59.2656 7.24108 58.8208 6.60834 58.2314 6.07606L58.0219 5.88581L58.0155 5.89864C56.8539 4.95593 55.3122 4.49634 53.4381 4.49634C52.2009 4.49634 51.0631 4.74431 50.0353 5.24665C49.0097 5.74473 48.1914 6.44801 47.5998 7.33941L47.5458 7.42064L47.4336 7.58952L49.746 9.29536L49.9338 9.00464C50.2966 8.44458 50.7781 8.01491 51.4021 7.69854C52.026 7.38216 52.7083 7.22398 53.4662 7.22398C54.5436 7.22398 55.3964 7.51684 56.0809 8.09828C56.4004 8.3719 56.6401 8.67972 56.8042 9.03029C56.9402 9.32101 57.0244 9.64594 57.059 10.0029H52.8336V10.0222C51.2639 10.0948 49.9144 10.516 48.8262 11.3154C48.2195 11.7579 47.7574 12.2988 47.4487 12.9251C47.1399 13.5514 46.9866 14.2633 46.9866 15.0456V15.0563C46.9866 16.0076 47.2263 16.8755 47.7078 17.6343C48.1871 18.3932 48.8716 18.9896 49.7395 19.4171C50.6096 19.8468 51.5942 20.0563 52.6824 20.0563C53.7577 20.0563 54.7444 19.8019 55.6145 19.2974C56.2018 18.9575 56.6919 18.5599 57.087 18.1089V19.6138H59.9997V10.4005C59.9997 9.50485 59.855 8.68827 59.5592 7.9636V7.96574ZM57.0849 13.2094C57.0849 13.9661 56.8949 14.648 56.5149 15.2786C56.1305 15.9135 55.6231 16.4137 54.9776 16.7921C54.3341 17.1683 53.6519 17.3522 52.9048 17.3522C52.0455 17.3522 51.374 17.1341 50.8428 16.7087C50.5773 16.495 50.3873 16.2598 50.2599 15.9948C50.1325 15.7297 50.0677 15.4283 50.0677 15.0841C50.0677 14.7036 50.1411 14.3701 50.2836 14.073C50.4283 13.7737 50.6442 13.5087 50.9422 13.2671C51.5014 12.8161 52.3737 12.5574 53.5806 12.5424H53.8894H57.087V13.2137L57.0849 13.2094Z" fill="black"/>
  </g>
  <defs>
    <clipPath id="clip0_35_9670">
      <rect width="60" height="19.7647" fill="white" transform="translate(0 0.291504)"/>
    </clipPath>
  </defs>
</svg>
''';

class PageViewBuilder extends StatelessWidget {
  final PageController controller;
  final int itemCount;
  final Widget Function(BuildContext context, int index) builder;

  const PageViewBuilder({
    super.key,
    required this.controller,
    required this.itemCount,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final currentPage = controller.hasClients 
          ? (controller.page?.round() ?? 0) 
          : 0;
        return builder(context, currentPage);
      },
    );
  }
}