import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../controller/onboarding_controller.dart';

class OnboardingView extends BaseView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget buildView(BuildContext context, OnboardingController controller) {
    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Onboarding',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: controller.goToHome,
              child: const Text('Devam et'),
            ),
          ],
        ),
      ),
    );
  }
}
