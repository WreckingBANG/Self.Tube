import 'package:Self.Tube/app/navigation/app_navigation.dart';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/features/onboarding/domain/user_session_provider.dart';
import 'package:Self.Tube/features/onboarding/ui/widgets/login_section.dart';
import 'package:material_ui/material_ui.dart';
import 'package:Self.Tube/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OnBoardingLoginScreen extends ConsumerStatefulWidget {
  const OnBoardingLoginScreen({super.key});

  @override
  ConsumerState<OnBoardingLoginScreen> createState() => _OnBoardingLoginScreenState();
}

class _OnBoardingLoginScreenState extends ConsumerState<OnBoardingLoginScreen> {
  bool loginSuccessful = false;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.onboardingLogin)),
      body: Center(
        child: LoginSectionWidget(
            onLoginSuccess: () {
            setState(() {
              loginSuccessful = true;
            });
          },
        ),
      ),
      floatingActionButton: 
        loginSuccessful
            ? FloatingActionButton.extended(
                icon: Icon(Icons.check),
                onPressed: () async {
                  await SettingsService.load();
                  await ref.read(userSessionProvider.notifier).refresh();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouter.startup,
                    (route) => false,
                  );
                },
                label: Text(localizations.onboardingLogin),
              )
            : SizedBox.shrink(),
    );
  }
}
