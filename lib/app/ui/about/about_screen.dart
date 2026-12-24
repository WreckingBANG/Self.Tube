import 'package:material_ui/material_ui.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:Self.Tube/l10n/generated/app_localizations.dart';
import 'package:Self.Tube/common/constants/urls.dart';
import 'package:Self.Tube/common/ui/widgets/containers/list_section_container.dart';
import 'package:Self.Tube/app/logging/talker.dart';
import 'package:talker_flutter/talker_flutter.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.aboutTitle)),
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/branding/selftube_icon_filled.png',
                          width: 100,
                          height: 100,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          localizations.appTitle,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text("${localizations.aboutVersion}: 0.3.0"),
                        Text("${localizations.aboutLicense}: AGPL-v3-or-Later"),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () => launchUrl(codebergAccountUrl),
                          child: Text(
                            localizations.aboutDeveloper,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListSectionContainer(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.article),
                      title: Text(localizations.aboutLicense),
                      trailing: Icon(Symbols.open_in_browser_rounded),
                      onTap: () => launchUrl(licenseUrl),
                    ),
                    ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined),
                      title: Text(localizations.aboutPrivacyPolicy),
                      onTap: () => launchUrl(privacypolicyUrl),
                      trailing: Icon(Symbols.open_in_browser_rounded),
                    ),
                    ListTile(
                      leading: const Icon(Icons.code),
                      title: Text(localizations.aboutSourceCode),
                      onTap: () => launchUrl(sourceCodeUrl),
                      trailing: Icon(Symbols.open_in_browser_rounded),
                    ),
                    ListTile(
                      leading: const Icon(Icons.update),
                      title: Text(localizations.aboutReleases),
                      onTap: () => launchUrl(changelogUrl),
                      trailing: Icon(Symbols.open_in_browser_rounded),
                    ),
                    ListTile(
                      leading: const Icon(Icons.bug_report),
                      title: Text(localizations.aboutLog),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => TalkerScreen(
                            talker: talker,
                            theme: getTalkerTheme(context),
                            appBarTitle: localizations.aboutLog,
                          ),
                       )
                      )
                    ),
                    ListTile(
                      leading: const Icon(Icons.copyright_rounded),
                      title: Text(localizations.aboutDependencies),
                      onTap: () => showLicensePage(
                        context: context,
                        applicationName: localizations.appTitle,
                        applicationLegalese: "AGPL-v3-or-Later"
                      )
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
