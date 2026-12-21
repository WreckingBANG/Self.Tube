import 'package:Self.Tube/app/navigation/app_navigation.dart';
import 'package:Self.Tube/common/constants/urls.dart';
import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/common/ui/widgets/containers/list_section_container.dart';
import 'package:Self.Tube/common/ui/widgets/dialogs/confirmation_dialog.dart';
import 'package:Self.Tube/features/onboarding/domain/user_session.dart';
import 'package:Self.Tube/features/onboarding/domain/user_session_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:Self.Tube/common/ui/widgets/sheets/bottomsheet_template.dart';
import 'package:Self.Tube/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showAppSettingsBottomSheet({
  required BuildContext context,

  String? title,
}) {
  final localizations = AppLocalizations.of(context)!;
  return showBottomSheetTemplate(
    context: context, 
    children: [ 
      Consumer(
        builder: (context, ref, child) {
          return Column(
            children: [
              ListSectionContainer(
                title: localizations.settingsSheetApp,
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      child: Icon(Icons.person),
                    ),
                    title: Text(UserSession.user!.userName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(SettingsService.instanceUrl ?? ""),
                        Row(
                          children: [
                            if (UserSession.user!.isStaff)
                              Chip(
                                padding: EdgeInsets.zero,
                                label: Row(
                                  children: [
                                    Icon(Icons.shield_outlined, size: 15),
                                    SizedBox(width: 2),
                                    Text(localizations.userStaff),  
                                  ]
                                )
                              ),
                            SizedBox(width: 5),
                            if (UserSession.user!.isSuperUser)
                              Chip(
                                padding: EdgeInsets.zero,
                                label: Row(
                                  children: [
                                    Icon(Icons.workspace_premium_outlined, size: 17),
                                    SizedBox(width: 2),
                                    Text(localizations.userSuperUser),
                                  ],
                                )

                              )
                          ],
                        )
                      ],
                    )
                  ),
                  ListTile(
                    leading: Icon(Icons.settings),
                    title: Text(localizations.settingsSheetSettings),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(
                        context,
                        AppRouter.settingsOverview,
                      );
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.download),
                    title: Text(localizations.settingsSheetDownloads),
                    subtitle: Text(localizations.settingsSheetComingSoon),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.logout),
                    title: Text(localizations.settingsSheetLogout),
                    onTap: () async {
                      ConfirmationDialog(
                        context: context, 
                        onSure: () {
                          _handleLogout(context, ref);
                        }
                      );
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.info),
                    title: Text(localizations.settingsSheetAbout),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(
                        context,
                        AppRouter.about,
                      );
                    },
                  ),
                ],
              ),
              if (UserSession.isPrivileged)
                ListSectionContainer(
                  title: localizations.settingsSheetServer,
                  children: [
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text(localizations.settingsSheetSettings),
                      subtitle: Text(localizations.settingsSheetComingSoon),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                    ListTile(
                      leading: Icon(Icons.bar_chart_rounded),
                      title: Text(localizations.settingsSheetLibraryStats),
                      subtitle: Text(localizations.settingsSheetComingSoon),
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                    if (UserSession.ping!.hasUpdate)
                      ListTile(
                        title: Text(
                          "${localizations.sheetUpdateAvail}: ${UserSession.ping!.version} -> ${UserSession.ping!.updateVersion}",
                          style: TextStyle(color: Theme.of(context).colorScheme.onError),   
                        ),
                        leading: Icon(Icons.error, color: Theme.of(context).colorScheme.onError),
                        tileColor: Theme.of(context).colorScheme.error,
                        onTap: () {
                          launchUrl(Uri.parse("$taReleases/${UserSession.ping!.updateVersion}")); 
                        },
                        trailing: Icon(
                          Symbols.open_in_browser_rounded,
                          color: Theme.of(context).colorScheme.onError
                        ),
                      ),
                  ],
                )
            ],
          );
        }
      )
    ]
  );
}

Future<void> _handleLogout(BuildContext context, WidgetRef ref) async {
  Navigator.pop(context);

  try {
    await ref.read(userSessionProvider.notifier).logout();

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRouter.onboarding,
      (route) => false,
    );

  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Logout failed")),
    );
  } 
}

