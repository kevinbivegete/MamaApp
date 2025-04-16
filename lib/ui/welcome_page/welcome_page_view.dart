import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mama_app/config/assets.dart';
import 'package:mama_app/config/constants/colors.dart';
import 'package:mama_app/data/services/shared_preference_service.dart';
import 'package:mama_app/routing/routes.dart';
import 'package:mama_app/ui/onboarding_questionnaire/onboarding_questionnaire_view.dart';
import 'package:mama_app/utils/load_json_from_assets.dart';

class WelcomePageView extends StatefulWidget {
  const WelcomePageView({super.key});

  @override
  State<WelcomePageView> createState() => _WelcomePageViewState();
}

class _WelcomePageViewState extends State<WelcomePageView>
    with TickerProviderStateMixin {
  late PageController _pageViewController;
  late TabController _tabController;

  List<Map<String, dynamic>> _welcomeInformation = [];
  int _currentPageIndex = 0;
  bool _isLoading = true;
  bool _getStarted = false;

  @override
  void initState() {
    super.initState();
    _pageViewController = PageController();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await loadJsonFromAssets(Assets.welcomeInformation);

    if (mounted) {
      setState(() {
        _welcomeInformation = data;
        _tabController = TabController(length: data.length, vsync: this);
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    _pageViewController.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return !_isLoading && _getStarted
        ? Scaffold(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            body: SafeArea(
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: <Widget>[
                  PageView(
                    controller: _pageViewController,
                    onPageChanged: _handlePageViewChanged,
                    children:
                        List.generate(_welcomeInformation.length, (index) {
                      final item = _welcomeInformation[index];
                      final [title1, title2] =
                          (item['title'] as String).split(' ');
                      return Container(
                        padding: EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: TextButton(
                                onPressed: () async {
                                  await SharedPreferenceService.markWelcomeAsSeen();
                                  if (!context.mounted) return;
                                  context.go(Routes.onboardingQuestionnaire);
                                },
                                child: Text(
                                  'Skip',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: AppColors.primary,
                                      ),
                                ),
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                  text: title1,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                  children: [
                                    TextSpan(
                                        text: ' $title2',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineMedium
                                            ?.copyWith(
                                              color: AppColors.primary,
                                              fontWeight: FontWeight.bold,
                                            ))
                                  ]),
                            ),
                            SizedBox(height: 100),
                            Image.asset(item['illustration'], width: 200.0),
                            SizedBox(height: 90),
                            Text(
                              item['information'],
                              style: Theme.of(context).textTheme.bodyLarge,
                              textAlign: TextAlign.center,
                            ),
                            Spacer(),
                          ],
                        ),
                      );
                    }),
                  ),
                  PageIndicator(
                    tabController: _tabController,
                    currentPageIndex: _currentPageIndex,
                    onUpdateCurrentPageIndex: _updateCurrentPageIndex,
                  ),
                ],
              ),
            ),
          )
        : WelcomeScreen(
            onGetStartedPressed: () {
              setState(() {
                _getStarted = true;
              });
            },
            onLoginPressed: () {
              context.go(Routes.login);
            },
          );
  }

  void _handlePageViewChanged(int currentPageIndex) {
    _tabController.index = currentPageIndex;
    setState(() {
      _currentPageIndex = currentPageIndex;
    });
  }

  void _updateCurrentPageIndex(int index) {
    _tabController.index = index;
    _pageViewController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    super.key,
    required this.tabController,
    required this.currentPageIndex,
    required this.onUpdateCurrentPageIndex,
  });

  final int currentPageIndex;
  final TabController tabController;
  final void Function(int) onUpdateCurrentPageIndex;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
            border: Border(
                top: BorderSide(
                    color: Colors.grey.withValues(alpha: 0.2), width: 2.0))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            TextButton(
              onPressed: tabController.index != 0
                  ? () {
                      if (currentPageIndex == 0) {
                        return;
                      }
                      onUpdateCurrentPageIndex(currentPageIndex - 1);
                    }
                  : null,
              child: Text('Previous', style: TextStyle(fontSize: 16)),
            ),
            TabPageSelector(
              controller: tabController,
              color: Colors.black,
              selectedColor: AppColors.primary,
              borderStyle: BorderStyle.none,
            ),
            TextButton(
              onPressed: () async {
                if (currentPageIndex == 3) {
                  await SharedPreferenceService.markWelcomeAsSeen();

                  if (!context.mounted) return;

                  context.go(Routes.onboardingQuestionnaire);
                  return;
                }
                onUpdateCurrentPageIndex(currentPageIndex + 1);
              },
              child: Text(
                currentPageIndex == 3 ? 'Proceed' : 'Next',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen(
      {required this.onGetStartedPressed,
      required this.onLoginPressed,
      super.key});

  final void Function() onGetStartedPressed;
  final void Function() onLoginPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Spacer(),
          Image.asset(
            Assets.loadingScreenIllustration,
            height: 150,
          ),
          const SizedBox(height: 50),
          Text(
            "Mama Health",
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(fontWeight: FontWeight.bold, color: AppColors.white),
          ),
          const SizedBox(height: 25),
          Text(
            "Welcome to Mama Health, your trusted partner for a safe and healthy pregnancy journey.",
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AppColors.white),
          ),
          Spacer(),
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
                'Get Started',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.white,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextButton(
            onPressed: onLoginPressed,
            child: Text(
              "Already a member? Login",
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
    );
  }
}
