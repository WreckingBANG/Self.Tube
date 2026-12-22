import 'package:Self.Tube/common/data/services/settings/settings_service.dart';
import 'package:Self.Tube/common/ui/widgets/containers/list_section_container.dart';
import 'package:Self.Tube/common/ui/widgets/tiles/header_switch_tile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:Self.Tube/l10n/generated/app_localizations.dart';
import 'package:flutter_m3shapes_extended/flutter_m3shapes_extended.dart';

class SponsorblockSettingsScreen extends StatefulWidget {
  const SponsorblockSettingsScreen({super.key});

  @override
  _SponsorblockSettingsScreenState createState() => _SponsorblockSettingsScreenState();
}

class _SponsorblockSettingsScreenState extends State<SponsorblockSettingsScreen> {
  bool _enableSponsorblock = false;
  bool _enableSponsor = false;
  bool _enablePromo = false;
  bool _enableInteraction = false;
  bool _enableIntro = false;
  bool _enableOutro = false;
  bool _enablePreview = false;
  bool _enableHook = false;
  bool _enableFiller = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _enableSponsorblock = SettingsService.sponsorBlockEnabled ?? false;
    _enableSponsor = SettingsService.sbSponsor ?? false;
    _enablePromo = SettingsService.sbSelfpromo ?? false;
    _enableInteraction = SettingsService.sbInteraction ?? false;
    _enableIntro = SettingsService.sbIntro ?? false;
    _enableOutro = SettingsService.sbOutro ?? false;
    _enablePreview = SettingsService.sbPreview ?? false;
    _enableHook = SettingsService.sbHook ?? false;
    _enableFiller = SettingsService.sbFiller ?? false;
  }

  Future<void> _saveSettings() async {
    await SettingsService.setSponsorBlockEnabled(_enableSponsorblock);
    await SettingsService.setSponsorCategory("sbSponsor", _enableSponsor);
    await SettingsService.setSponsorCategory("sbSelfpromo", _enablePromo);
    await SettingsService.setSponsorCategory("sbInteraction", _enableInteraction);
    await SettingsService.setSponsorCategory("sbIntro", _enableIntro);
    await SettingsService.setSponsorCategory("sbOutro", _enableOutro);
    await SettingsService.setSponsorCategory("sbPreview", _enablePreview);
    await SettingsService.setSponsorCategory("sbHook", _enableHook);
    await SettingsService.setSponsorCategory("sbFiller", _enableFiller);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.settingsTitle)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderSwitchTile(
              child: SwitchListTile(
                thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                  (Set<WidgetState> states) {
                    if (states.contains(WidgetState.selected)) {
                      return const Icon(Icons.check);
                    }
                    return const Icon(Icons.close);
                  },
                ),
                title: Text(localizations.sponsorblockEnable),
                value: _enableSponsorblock,
                onChanged: (bool value) {
                  setState(() {
                    _enableSponsorblock = value;
                    _saveSettings();
                  });
                },
              ),
            ),
            SizedBox(height: 20),
            IgnorePointer(
              ignoring: !_enableSponsorblock,
              child: Opacity(
                opacity: _enableSponsorblock ? 1.0 : 0.4,
                child: ListSectionContainer(
                  children: [
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.green,
                      ),
                      title: Text(localizations.sponsorblockSponsor),
                      subtitle: Text(localizations.sponsorblockSponsorHint),
                      value: _enableSponsor,
                      onChanged: (bool value) {
                        setState(() {
                          _enableSponsor = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.yellow,
                      ),
                      title: Text(localizations.sponsorblockPromo),
                      subtitle: Text(localizations.sponsorblockPromoHint),
                      value: _enablePromo,
                      onChanged: (bool value) {
                        setState(() {
                          _enablePromo = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.pink,
                      ),
                      title: Text(localizations.sponsorblockInteraction),
                      subtitle: Text(localizations.sponsorblockInteractionHint),
                      value: _enableInteraction,
                      onChanged: (bool value) {
                        setState(() {
                          _enableInteraction = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.teal,
                      ),
                      title: Text(localizations.sponsorblockIntro),
                      subtitle: Text(localizations.sponsorblockIntroHint),
                      value: _enableIntro,
                      onChanged: (bool value) {
                        setState(() {
                          _enableIntro = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.blue,
                      ),
                      title: Text(localizations.sponsorblockOutro),
                      subtitle: Text(localizations.sponsorblockOutroHint),
                      value: _enableOutro,
                      onChanged: (bool value) {
                        setState(() {
                          _enableOutro = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.lightBlue,
                      ),
                      title: Text(localizations.sponsorblockPreview),
                      subtitle: Text(localizations.sponsorblockPreviewHint),
                      value: _enablePreview,
                      onChanged: (bool value) {
                        setState(() {
                          _enablePreview = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.blueAccent,
                      ),
                      title: Text(localizations.sponsorblockHook),
                      subtitle: Text(localizations.sponsorblockHookHint),
                      value: _enableHook,
                      onChanged: (bool value) {
                        setState(() {
                          _enableHook = value;
                          _saveSettings();
                        });
                      },
                    ),
                    SwitchListTile(
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return const Icon(Icons.check);
                          }
                          return const Icon(Icons.close);
                        },
                      ),
                      secondary: M3EContainer.c4SidedCookie(
                        width: 30,
                        height: 30,
                        child: SizedBox(),
                        color: Colors.purple,
                      ),
                      title: Text(localizations.sponsorblockFiller),
                      subtitle: Text(localizations.sponsorblockFillerHint),
                      value: _enableFiller,
                      onChanged: (bool value) {
                        setState(() {
                          _enableFiller = value;
                          _saveSettings();
                        });
                      },
                    ),
                  ],
                )
              ),
            )
          ]
        )
      ),
    );
  }
}
