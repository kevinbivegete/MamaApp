import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceService {
  // Keys
  static const String _hasSeenWelcomeKey = 'has_seen_welcome';

  static Future<bool> hasSeenWelcome() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasSeenWelcomeKey) ?? false;
  }

  static Future<void> markWelcomeAsSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasSeenWelcomeKey, true);
  }


  static const String _hasCompletedQuestionnaireKey = 'has_completed_questionnaire';
  static const String _hasSkippedQuestionnaireKey = 'has_skipped_questionnaire';

  // Check if user has completed the questionnaire
  static Future<bool> hasCompletedQuestionnaire() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasCompletedQuestionnaireKey) ?? false;
  }

  // Check if user has skipped the questionnaire
  static Future<bool> hasSkippedQuestionnaire() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_hasSkippedQuestionnaireKey) ?? false;
  }

  // Mark questionnaire as completed
  static Future<void> markQuestionnaireAsCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasCompletedQuestionnaireKey, true);
  }

  // Mark questionnaire as skipped
  static Future<void> markQuestionnaireAsSkipped() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasSkippedQuestionnaireKey, true);
  }
}