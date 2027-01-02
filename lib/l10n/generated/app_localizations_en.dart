// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Self.Tube';

  @override
  String get barHome => 'Home';

  @override
  String get barChannels => 'Channels';

  @override
  String get barPlaylists => 'Playlists';

  @override
  String get barActions => 'Actions';

  @override
  String get tooltipSearch => 'Search';

  @override
  String get tooltipSettings => 'Settings';

  @override
  String get homeLatestVideos => 'Latest Videos';

  @override
  String get homeContinueWatching => 'Continue Watching';

  @override
  String get settingsSheetApp => 'App';

  @override
  String get settingsSheetSettings => 'Settings';

  @override
  String get settingsSheetDownloads => 'Downloads';

  @override
  String get settingsSheetLogout => 'Logout';

  @override
  String get settingsSheetAbout => 'About the App';

  @override
  String get settingsSheetServer => 'Server';

  @override
  String get settingsSheetLibraryStats => 'Library Statistics';

  @override
  String get settingsShowCommentPics => 'Show Commentator Pictures';

  @override
  String get settingsShowCommentPicsDisclaimer =>
      'This will make a connection to Google as the Images are not stored by TubeArchivist';

  @override
  String get settingsPaginationStyle => 'Pagination Style';

  @override
  String get settingsPaginationStylePages => 'Pages (Default)';

  @override
  String get settingsPaginationStyleShowMore => 'Show more';

  @override
  String get settingsSheetComingSoon => 'Coming Soon';

  @override
  String get errorNoDataFound => 'Error: No data found';

  @override
  String get errorFailedToLoadData => 'Error: Failed to load';

  @override
  String get errorConnectionFailed => 'Failed to connect to Server.';

  @override
  String get errorTryAgain => 'Try Again';

  @override
  String get errorNothingHere => 'Nothing here…';

  @override
  String get errorCrickets => '…but crickets';

  @override
  String get numberformatThousand => 'K';

  @override
  String get numberformatMillion => 'M';

  @override
  String get numberformatBillion => 'B';

  @override
  String get numberformatTrillion => 'T';

  @override
  String get sheetLocalActions => 'Local Actions';

  @override
  String get sheetMarkWatched => 'Mark as watched';

  @override
  String get sheetMarkUnwatched => 'Mark as unwatched';

  @override
  String get sheetOpenChannel => 'Open channel';

  @override
  String get sheetShare => 'Share';

  @override
  String get sheetDownloadLocal => 'Download to device';

  @override
  String get sheetServerActions => 'Server actions';

  @override
  String get sheetRedownloadServer => 'Redownload to server';

  @override
  String get sheetDeleteVideoServer => 'Delete video from server';

  @override
  String get sheetComingSoon => 'Coming soon';

  @override
  String sheetSingleItem(Object count) {
    return '$count video selected';
  }

  @override
  String sheetMultiItems(Object count) {
    return '$count videos selected';
  }

  @override
  String get sheetActionExec => 'Executing Action';

  @override
  String get sheetActionInfo => 'Please do not close the App';

  @override
  String get sheetUpdateAvail => 'TA-Update available';

  @override
  String get listShowMore => 'Show more';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAccountSettings => 'Account';

  @override
  String get settingsAccountSettingsDesc => 'Instance, Api-Key, …';

  @override
  String get settingsAppearanceSettings => 'Appearance';

  @override
  String get settingsAppearanceSettingsDesc => '...';

  @override
  String get settingsVideoPlayer => 'Video Player';

  @override
  String get settingsVideoPlayerDesc => 'Gesture Settings, ...';

  @override
  String get settingsSponsorBlockSettings => 'SponsorBlock';

  @override
  String get settingsSponsorBlockSettingsDesc => 'Settings for SponsorBlock';

  @override
  String get settingsM3Colors => 'Enable Dynamic Colors';

  @override
  String get settingsVPGesturesTitle => 'Gestures';

  @override
  String get settingsVPGesturesSwipeCtrl => 'Swipe controls';

  @override
  String get settingsVPGesturesSwipeCtrlDesc =>
      'Swipe the left and right parts of the player to adjust volume and brightness';

  @override
  String get settingsVPGesturesFullscreen => 'Fullscreen gesture';

  @override
  String get settingsVPGesturesFullscreenDesc =>
      'Swipe up/down in the center to enter/exit fullscreen';

  @override
  String get settingsVPGesturesPinch => 'Pinch to zoom';

  @override
  String get settingsVPGesturesPinchDesc => 'Coming Soon';

  @override
  String get settingsVPGesturesDoubleTap => 'Double Tap';

  @override
  String get settingsVPGesturesDoubleTapDesc =>
      'Tap twice quickly on the right and left side of the player to skip/rewind and the center to play/pause';

  @override
  String get settingsVPGesturesFastForward => 'Fast Forward';

  @override
  String get settingsVPGesturesFastForwardDesc =>
      'Tap and hold the screen to play the video in double speed';

  @override
  String get settingsVPAdvanded => 'Advanced';

  @override
  String get settingsVPOverlay => 'Player-Overlay';

  @override
  String get settingsVPOverlayDesc => 'Force Mobile or Desktop Player-Overlay';

  @override
  String get settingsVPOverlayMobile => 'Mobile';

  @override
  String get settingsVPOverlayDesktop => 'Desktop';

  @override
  String get settingsVPPlayerBackend => 'Player-Backend';

  @override
  String get settingsVPPlayerBackendDesc => 'Force a specific player backend';

  @override
  String get settingsVPPlayerBackendDyn => 'Dynamic';

  @override
  String get settingsDistractions => 'Distractions';

  @override
  String get settingsDistractionsHint => 'Hide distracting parts of the App';

  @override
  String get settingsDistractionsRecommendations => 'Disable Recommendations';

  @override
  String get settingsDistractionsComments => 'Disable Comments';

  @override
  String get settingsDistractionsHome => 'Disable Home';

  @override
  String get settingsDistractionsHomeHint => 'Requires App Restart';

  @override
  String get searchLabel => 'Search...';

  @override
  String get searchTitle => 'Search';

  @override
  String get searchTooltip => 'Type to search';

  @override
  String get searchVideos => 'Videos';

  @override
  String get searchChannels => 'Channels';

  @override
  String get searchPlaylists => 'Playlists';

  @override
  String get playlistTitle => 'Playlist';

  @override
  String get playlistVideos => 'Videos';

  @override
  String get playlistAdd => 'Add Playlist';

  @override
  String get playlistLocal => 'Local Playlist';

  @override
  String get playlistDelete => 'Delete Playlist';

  @override
  String get playlistRegular => 'Regular';

  @override
  String get playlistCustom => 'Custom';

  @override
  String get playlistName => 'Playlist Name';

  @override
  String get playlistNameHint => 'Watch Later...';

  @override
  String get playlistUrl => 'Playlist URL';

  @override
  String get playlistUrlHint => 'https://youtube.com/playlist...';

  @override
  String get channelSubscribers => 'Subscribers: ';

  @override
  String get playerTitle => 'Player';

  @override
  String get playerViews => 'Views';

  @override
  String get playerSubscribe => 'Subscribe';

  @override
  String get playerUnsubscribe => 'Unsubscribe';

  @override
  String get playerDescription => 'Description';

  @override
  String get playerComments => 'Comments';

  @override
  String get playerSimilar => 'Similar videos';

  @override
  String get actionsTitle => 'Actions';

  @override
  String get channelTitle => 'Channel';

  @override
  String get channelUrl => 'Channel Url';

  @override
  String get channelVideos => 'Videos';

  @override
  String get channelAdd => 'Add Channel';

  @override
  String get channelDelete => 'Delete Channel';

  @override
  String get onboardingLogin => 'Login';

  @override
  String get onboardingUrlExample => 'https://tubearchivist.example.com';

  @override
  String get onboardingUsername => 'Username';

  @override
  String get onboardingPassword => 'Password';

  @override
  String get onboardingToken => 'Api-Token';

  @override
  String get onboardingInstanceUrl => 'Instance URL';

  @override
  String get onboardingTokenExample =>
      'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';

  @override
  String get onboardingLoginFailure =>
      'Connection failed. Please check your token and URL.';

  @override
  String get onboardingWelcomeText => 'Welcome to Self.Tube';

  @override
  String get onboardingMarketing1 =>
      'Browse and manage your self-hosted TubeArchivist Instance with ease.';

  @override
  String get onboardingMarketing2 =>
      'Access your entire TubeArchivist Instance';

  @override
  String get onboardingMarketing3 => 'Manage your archive';

  @override
  String get onboardingMarketing4 =>
      'View your Videos in a native like experience';

  @override
  String get onboardingPrivacyPolicy => 'Privacy Policy';

  @override
  String get onboardingContinue => 'Agree & Continue';

  @override
  String get onboardingAllowSelfSigned => 'Allow Self-Signed Certificates';

  @override
  String get onboardingAllowSelfSignedDesc =>
      'On Android the Certificate must be in the Device Certificate-Store';

  @override
  String get permissionLocalNetwork => 'Local Network Access';

  @override
  String get permissionLocalNetworkDesc =>
      'Android 17 requires permission for apps to access your local network. If your server is on your local network, allow this app to access it.';

  @override
  String get sponsorblockEnable => 'Enable Sponsorblock';

  @override
  String get sponsorblockSponsor => 'Skip Sponsor';

  @override
  String get sponsorblockSponsorHint =>
      'Part of a video promoting a product or service not directly related to the creator.';

  @override
  String get sponsorblockPromo => 'Skip Self-Promotion';

  @override
  String get sponsorblockPromoHint =>
      'Promoting a product or service that is directly related to the creator themselves.';

  @override
  String get sponsorblockInteraction => 'Skip Interaction-Reminder';

  @override
  String get sponsorblockInteractionHint =>
      'Explicit reminders to like, subscribe or interact with them on any paid or free platforms.';

  @override
  String get sponsorblockIntro => 'Skip Intro';

  @override
  String get sponsorblockIntroHint =>
      'Segments typically found at the start of a video that include an animation, still frame or clip which are also seen in other videos by the same creator.';

  @override
  String get sponsorblockOutro => 'Skip Outro';

  @override
  String get sponsorblockOutroHint =>
      'Typically near or at the end of the video when the credits pop up and/or endcards are shown.';

  @override
  String get sponsorblockPreview => 'Skip Preview';

  @override
  String get sponsorblockPreviewHint =>
      'Collection of clips that show what is coming up in in this video or other videos in a series where all information is repeated later in the video.';

  @override
  String get sponsorblockHook => 'Skip Hook';

  @override
  String get sponsorblockHookHint =>
      'Narrated trailers for the upcoming video, greetings and goodbyes.';

  @override
  String get sponsorblockFiller => 'Skip Filler';

  @override
  String get sponsorblockFillerHint =>
      'Tangents/ Jokes is only for tangential scenes that are not required to understand the main content of the video.';

  @override
  String get expandableTextMore => 'Show more';

  @override
  String get expandableTextLess => 'Show less';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutLicense => 'License';

  @override
  String get aboutDeveloper => 'Developed by WreckingBANG';

  @override
  String get aboutPrivacyPolicy => 'Privacy Policy';

  @override
  String get aboutSourceCode => 'Source Code';

  @override
  String get aboutReleases => 'Releases';

  @override
  String get aboutLog => 'System Logs';

  @override
  String get aboutDependencies => 'Dependencies';

  @override
  String get videoListViews => 'views';

  @override
  String secondsAgo(Object count) {
    return '$count seconds ago';
  }

  @override
  String secondAgo(Object count) {
    return '$count second ago';
  }

  @override
  String minutesAgo(Object count) {
    return '$count minutes ago';
  }

  @override
  String minuteAgo(Object count) {
    return '$count minute ago';
  }

  @override
  String hoursAgo(Object count) {
    return '$count hours ago';
  }

  @override
  String hourAgo(Object count) {
    return '$count hour ago';
  }

  @override
  String daysAgo(Object count) {
    return '$count days ago';
  }

  @override
  String dayAgo(Object count) {
    return '$count day ago';
  }

  @override
  String weekAgo(Object count) {
    return '$count week ago';
  }

  @override
  String weeksAgo(Object count) {
    return '$count weeks ago';
  }

  @override
  String monthAgo(Object count) {
    return '$count month ago';
  }

  @override
  String monthsAgo(Object count) {
    return '$count months ago';
  }

  @override
  String yearsAgo(Object count) {
    return '$count years ago';
  }

  @override
  String yearAgo(Object count) {
    return '$count year ago';
  }

  @override
  String get playerBrightness => 'Brightness';

  @override
  String get playerForward => 'Forward';

  @override
  String get playerRewind => 'Rewind';

  @override
  String get playerSeconds => 'seconds';

  @override
  String get playerMinimize => 'Minimize';

  @override
  String get playerMaximize => 'Maximize';

  @override
  String get playerPaused => 'Paused';

  @override
  String get playerPlay => 'Play';

  @override
  String get playerVolume => 'Volume';

  @override
  String playerSBSkipped(Object category, Object end, Object start) {
    return 'Skipped $category from $start to $end';
  }

  @override
  String get playerSBUndo => 'Undo';

  @override
  String get playerRepeat => 'Repeat';

  @override
  String get playerBorderMode => 'Border Mode';

  @override
  String get playerBorderModeContain => 'Contain (Black Bars)';

  @override
  String get playerBorderModeCover => 'Cover (Crop)';

  @override
  String get playerBorderModeStretch => 'Stretch';

  @override
  String get playerPlaybackSpeed => 'Playback Speed';

  @override
  String get chipsOrderAsc => 'Ascending';

  @override
  String get chipsOrderDes => 'Descending';

  @override
  String get chipsSortPub => 'Published';

  @override
  String get chipsSortDow => 'Downloaded';

  @override
  String get chipsSortVie => 'Views';

  @override
  String get chipsSortLik => 'Likes';

  @override
  String get chipsSortDur => 'Duration';

  @override
  String get chipsSortSiz => 'Media Size';

  @override
  String get chipsSortWid => 'Width';

  @override
  String get chipsSortHei => 'Height';

  @override
  String get chipsTypeAll => 'All';

  @override
  String get chipsTypeVid => 'Videos';

  @override
  String get chipsTypeStr => 'Streams';

  @override
  String get chipsTypeSho => 'Shorts';

  @override
  String get chipsWatchedAll => 'All';

  @override
  String get chipsWatchedWat => 'Watched';

  @override
  String get chipsWatchedUnw => 'Unwatched';

  @override
  String get chipsWatchedCon => 'Continue';

  @override
  String get taskAddVideo => 'Add Video';

  @override
  String get taskAddVideoLabel => 'Video Url';

  @override
  String get taskRescanSubs => 'Rescan Subs';

  @override
  String get taskStartDownloads => 'Start Downloads';

  @override
  String get taskDownloadNow => 'Download Now';

  @override
  String get taskIgnore => 'Ignore';

  @override
  String get taskQueue => 'Queue';

  @override
  String get taskShowIgnored => 'Show only ignored videos';

  @override
  String get taskDeleteFromQueue => 'Delete from Queue';

  @override
  String get taskQueueEmpty => 'Queue Empty';

  @override
  String get statsBackend => 'Backend';

  @override
  String get statsVideo => 'Video';

  @override
  String get statsCodec => 'Codec';

  @override
  String get statsBitrate => 'Bitrate';

  @override
  String get statsSize => 'Size';

  @override
  String get statsAudio => 'Audio';

  @override
  String get statsTitle => 'Playback Stats';

  @override
  String get userStaff => 'Staff';

  @override
  String get userSuperUser => 'Superuser';

  @override
  String get dialogCancel => 'Cancel';

  @override
  String get paginationNext => 'Next';

  @override
  String get paginationPrevious => 'Previous';

  @override
  String get paginationJumpToPage => 'Jump to Page';

  @override
  String get paginationEmptyErr => 'Cannot be empty';

  @override
  String paginationRangeErr(Object lastPage) {
    return 'Value must be between 1 and $lastPage';
  }

  @override
  String paginationRangeInfo(Object lastPage) {
    return 'Enter a value between 1 and $lastPage';
  }

  @override
  String get paginationGo => 'Go';

  @override
  String get dialogConfirmSure => 'Are you sure?';

  @override
  String get dialogConfirmYes => 'Yes';

  @override
  String get dialogPlaylistAddPlaylist => 'Add to Playlist';

  @override
  String get dialogPlaylistSelect => 'Select a playlist';

  @override
  String get dialogPlaylistAdd => 'Add';
}
