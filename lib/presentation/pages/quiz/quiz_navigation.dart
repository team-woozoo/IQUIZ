import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:iquiz/presentation/pages/home/home_navigation.dart';

void onQuizUploadBackTapped(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    goToHome(context);
  }
}
