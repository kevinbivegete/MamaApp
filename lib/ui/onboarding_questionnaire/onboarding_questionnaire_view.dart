import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mama_app/config/assets.dart';
import 'package:mama_app/config/constants/colors.dart';
import 'package:mama_app/data/services/shared_preference_service.dart';
import 'package:mama_app/routing/routes.dart';
import 'package:mama_app/utils/load_json_from_assets.dart';

class OnboardingQuestionnaireView extends StatefulWidget {
  const OnboardingQuestionnaireView({super.key});

  @override
  State<OnboardingQuestionnaireView> createState() =>
      _OnboardingQuestionnaireViewState();
}

class _OnboardingQuestionnaireViewState
    extends State<OnboardingQuestionnaireView> {
  List<Map<String, dynamic>> _onboardingQuestions = [];
  int _currentPageIndex = 0;
  bool _isLoading = true;
  bool _getStarted = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await loadJsonFromAssets(Assets.onboardingQuestions);

    if (mounted) {
      setState(() {
        _onboardingQuestions = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return !_isLoading && _getStarted
        ? Scaffold(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            body: SafeArea(
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: IndexedStack(
                      index: _currentPageIndex,
                      children:
                          List.generate(_onboardingQuestions.length, (index) {
                        final item = _onboardingQuestions[index];
                        return Container(
                          padding: EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              RichText(
                                text: TextSpan(
                                    text: 'Mama ',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                    children: [
                                      TextSpan(
                                          text: 'Health',
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineMedium
                                              ?.copyWith(
                                                color: AppColors.primary,
                                                fontWeight: FontWeight.bold,
                                              ))
                                    ]),
                              ),
                             const SizedBox(height: 100),
                              const Spacer(),
                              Image.asset(item['illustration'], width: 200.0),
                              const Spacer(),
                              Text(
                                item['question'],
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.w600),
                                textAlign: TextAlign.center,
                              ),
                              const Spacer(),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: List.generate(item['options'].length,
                                    (index) {
                                  return Container(
                                    margin: EdgeInsets.only(bottom: 12),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 12.0,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.0),
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                    child: GestureDetector(
                                      onTap: _onOptionSelected,
                                      child: Text(
                                        item['options'][index],
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                                color: AppColors.white,
                                                fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              const Spacer(),
                            ],
                          ),
                        );
                      }),
                    ),
                  ),
                  ContinueLater(
                    currentPageIndex: _currentPageIndex,
                    onContinueLaterPressed: _onContinueLaterPressed,
                  ),
                ],
              ),
            ),
          )
        : QuestionnaireInfoScreen(
      onContinueLaterPressed: _onContinueLaterPressed,
            onGetStartedPressed: () {
              setState(() {
                _getStarted = true;
              });
            },
          );
  }

  void _onOptionSelected() {
    setState(() {
      if (_currentPageIndex == _onboardingQuestions.length - 1) {
        return;
      }
      _currentPageIndex++;
    });
  }

  void _onContinueLaterPressed() async{
    SharedPreferenceService.markQuestionnaireAsCompleted();
    context.go(Routes.dashboardPage);
  }
}

class ContinueLater extends StatelessWidget {
  const ContinueLater({
    super.key,
    required this.currentPageIndex,
    required this.onContinueLaterPressed,
  });

  final int currentPageIndex;
  final void Function() onContinueLaterPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            border: Border(
                top: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.2), width: 2.0))),
        child: Center(
          child: TextButton(
            onPressed: onContinueLaterPressed,
            child: Text('continue later',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.primary, fontWeight: FontWeight.bold)),
          ),
        ));
  }
}

class QuestionnaireInfoScreen extends StatelessWidget {
  const QuestionnaireInfoScreen(
      {required this.onGetStartedPressed,
        required this.onContinueLaterPressed,
      super.key});

  final void Function() onGetStartedPressed;
  final void Function() onContinueLaterPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 20.0,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 50),
              Text(
                "We want to serve you better",
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold, color: AppColors.white),
              ),
              const SizedBox(height: 50),
              Image.asset(
                Assets.getStartedScreenIllustration,
                height: 200,
              ),
              const SizedBox(height: 50),

              Text(
                "Let's get personalized your experience!",
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(
                        fontWeight: FontWeight.w600, color: AppColors.white),
              ),
              const SizedBox(height: 50),
              Center(
                child: OutlinedButton(
                  onPressed: onGetStartedPressed,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: AppColors.white,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: Text(
                    'Proceed',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                        ),
                  ),
                ),
              ),
              Spacer(),
              TextButton(
                onPressed: onContinueLaterPressed,
                child: Text(
                  "continue later",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.white,
                      ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}



