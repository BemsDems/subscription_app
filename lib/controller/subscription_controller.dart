import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';
import '../models/subscription_plan.dart';

class SubscriptionController {
  Future<bool> isSubscribed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConstants.subKeyIsActive) ?? false;
  }

  Future<String?> getActivePlanId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.subKeyPlanId);
  }

  Future<void> purchase(SubscriptionPlan plan) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.subKeyIsActive, true);
    await prefs.setString(AppConstants.subKeyPlanId, plan.id);
  }
}
