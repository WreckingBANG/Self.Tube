// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Self.Tube';

  @override
  String get barHome => 'Strona główna';

  @override
  String get barChannels => 'Kanały';

  @override
  String get barPlaylists => 'Listy odtwarzania';

  @override
  String get barActions => 'Akcje';

  @override
  String get tooltipSearch => 'poszukiwanie';

  @override
  String get tooltipSettings => 'Ustawienia';

  @override
  String get homeLatestVideos => 'Ostatnie Filmy';

  @override
  String get homeContinueWatching => 'Kontynuować oglądanie';

  @override
  String get settingsSheetApp => 'Aplikacja';

  @override
  String get settingsSheetSettings => 'Ustawienia';

  @override
  String get settingsSheetDownloads => 'Pobieranie';

  @override
  String get settingsSheetLogout => 'Wyloguj się';

  @override
  String get settingsSheetAbout => 'O aplikacji';

  @override
  String get settingsSheetServer => 'Serwer';

  @override
  String get settingsSheetLibraryStats => 'Statystyki Biblioteki';

  @override
  String get settingsShowCommentPics => 'Pokaż Obrazy Komentatorów';

  @override
  String get settingsShowCommentPicsDisclaimer =>
      'Jeśli ta Opcja jest włączona, Obraz będzie pochodził z serwisu Google, ponieważ nie jest udostępniany przez TubeArchivist';

  @override
  String get settingsPaginationStyle => 'Styl strony';

  @override
  String get settingsPaginationStylePages => 'Strony (standardowe)';

  @override
  String get settingsPaginationStyleShowMore => 'Pokaż więcej';

  @override
  String get settingsSheetComingSoon => 'Już wkrótce';

  @override
  String get errorNoDataFound => 'Błąd: Brak danych';

  @override
  String get errorFailedToLoadData => 'Błąd: Ładowanie nie powiodło się';

  @override
  String get errorConnectionFailed => 'Połączenie z serwerem nie powiodło się.';

  @override
  String get errorTryAgain => 'Spróbuj ponownie';

  @override
  String get errorNothingHere => 'Nic tu nie ma…';

  @override
  String get errorCrickets => '…poza cykaniem świerszczy';

  @override
  String get numberformatThousand => 'Tysiące';

  @override
  String get numberformatMillion => 'Milion';

  @override
  String get numberformatBillion => 'Miliard';

  @override
  String get numberformatTrillion => 'Tryliardy';

  @override
  String get sheetLocalActions => 'Lokalne akcje';

  @override
  String get sheetMarkWatched => 'Oznacz jako obejrzane';

  @override
  String get sheetMarkUnwatched => 'Oznacz jako niewidziane';

  @override
  String get sheetOpenChannel => 'Otwórz Kanał';

  @override
  String get sheetShare => 'podzielić';

  @override
  String get sheetDownloadLocal => 'Pobierz na urządzenie';

  @override
  String get sheetServerActions => 'Akcje Serwera';

  @override
  String get sheetRedownloadServer => 'Pobierz ponownie z Serwera';

  @override
  String get sheetDeleteVideoServer => 'Usuń wideo z serwera';

  @override
  String get sheetComingSoon => 'Już wkrótce';

  @override
  String sheetSingleItem(Object count) {
    return 'Wybrano $count film';
  }

  @override
  String sheetMultiItems(Object count) {
    return 'Wybrano $count filmów';
  }

  @override
  String get sheetActionExec => 'Akcja jest wykonywana';

  @override
  String get sheetActionInfo => 'Proszę nie zamykać aplikacji';

  @override
  String get sheetUpdateAvail => 'Dostępna aktualizacja TA';

  @override
  String get listShowMore => 'Pokaż więcej';

  @override
  String get settingsSaved => 'Ustawienia zapisane';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsAccountSettings => 'Konto';

  @override
  String get settingsAccountSettingsDesc => 'Instancja, API-Token, …';

  @override
  String get settingsAppearanceSettings => 'Opis';

  @override
  String get settingsAppearanceSettingsDesc => '...';

  @override
  String get settingsVideoPlayer => 'Odtwarzacz wideo';

  @override
  String get settingsVideoPlayerDesc => 'Ustawienia gestów, ...';

  @override
  String get settingsSponsorBlockSettings => 'Blok sponsora';

  @override
  String get settingsSponsorBlockSettingsDesc => 'Ustawienia SponsorBlock';

  @override
  String get settingsM3Colors => 'Aktywuj dynamiczne kolory';

  @override
  String get settingsVPGesturesTitle => 'Gesty';

  @override
  String get settingsVPGesturesSwipeCtrl => 'Kontrola przesuwania';

  @override
  String get settingsVPGesturesSwipeCtrlDesc =>
      'Przesuwaj palcem po lewej i prawej stronie odtwarzacza, aby dostosować głośność i jasność';

  @override
  String get settingsVPGesturesFullscreen => 'Gest pełnoekranowy';

  @override
  String get settingsVPGesturesFullscreenDesc =>
      'Przesuń palcem w górę/w dół na środku, aby przełączyć tryb pełnoekranowy';

  @override
  String get settingsVPGesturesPinch => 'Uszczypnij, aby powiększyć';

  @override
  String get settingsVPGesturesPinchDesc => 'Dostępne wkrótce';

  @override
  String get settingsVPGesturesDoubleTap => 'Podwójne dotknięcie';

  @override
  String get settingsVPGesturesDoubleTapDesc =>
      'Aby przewinąć do przodu lub do tyłu, dotknij dwukrotnie prawej lub lewej strony odtwarzacza, a aby odtworzyć/wstrzymać odtwarzanie, dotknij środka';

  @override
  String get settingsVPGesturesFastForward => 'Przewiń do przodu';

  @override
  String get settingsVPGesturesFastForwardDesc =>
      'Dotknij i przytrzymaj, aby odtworzyć film z podwójną prędkością';

  @override
  String get settingsVPAdvanded => 'Rozszerzone';

  @override
  String get settingsVPOverlay => 'Nakładka odtwarzacza';

  @override
  String get settingsVPOverlayDesc =>
      'Wymuszanie nakładki odtwarzacza na smartfonie lub komputerze';

  @override
  String get settingsVPOverlayMobile => 'Smartfon';

  @override
  String get settingsVPOverlayDesktop => 'Pulpit';

  @override
  String get settingsVPPlayerBackend => 'Odtwarzacz-Backend';

  @override
  String get settingsVPPlayerBackendDesc =>
      'Wymuś konkretny Backend Odtwarzacza';

  @override
  String get settingsVPPlayerBackendDyn => 'Dynamiczny';

  @override
  String get settingsDistractions => 'Rozproszenia';

  @override
  String get settingsDistractionsHint =>
      'Ukryj rozpraszające elementy aplikacji';

  @override
  String get settingsDistractionsRecommendations => 'Usuń rekomendacje';

  @override
  String get settingsDistractionsComments => 'Usuń komentarze';

  @override
  String get settingsDistractionsHome => 'Usuń stronę główną';

  @override
  String get settingsDistractionsHomeHint =>
      'Wymagane ponowne uruchomienie aplikacji';

  @override
  String get searchLabel => 'Szukać...';

  @override
  String get searchTitle => 'Szukaj';

  @override
  String get searchTooltip => 'Kliknij, aby wyszukać';

  @override
  String get searchVideos => 'Filmy';

  @override
  String get searchChannels => 'Kanały';

  @override
  String get searchPlaylists => 'Listy odtwarzania';

  @override
  String get playlistTitle => 'Lista odtwarzania';

  @override
  String get playlistVideos => 'Filmy';

  @override
  String get playlistAdd => 'Dodaj do listy odtwarzania';

  @override
  String get playlistLocal => 'Lokalna lista odtwarzania';

  @override
  String get playlistDelete => 'Usuń listę odtwarzania';

  @override
  String get playlistRegular => 'normalny';

  @override
  String get playlistCustom => 'Niestandardowy';

  @override
  String get playlistName => 'Nazwa listy odtwarzania';

  @override
  String get playlistNameHint => 'Obejrzyj później...';

  @override
  String get playlistUrl => 'Adres URL listy odtwarzania';

  @override
  String get playlistUrlHint => 'https://youtube.com/playlist...';

  @override
  String get channelSubscribers => 'Subskrybenci ';

  @override
  String get playerTitle => 'Odtwarzacz';

  @override
  String get playerViews => 'Odtworzenia';

  @override
  String get playerSubscribe => 'Subskrybować';

  @override
  String get playerUnsubscribe => 'wypisać się';

  @override
  String get playerDescription => 'Opis';

  @override
  String get playerComments => 'Uwagi';

  @override
  String get playerSimilar => 'Podobne filmy';

  @override
  String get actionsTitle => 'Akcje';

  @override
  String get channelTitle => 'kanał';

  @override
  String get channelUrl => 'Adres kanału';

  @override
  String get channelVideos => 'Filmy';

  @override
  String get channelAdd => 'Dodaj kanał';

  @override
  String get channelDelete => 'Usuń kanał';

  @override
  String get onboardingLogin => 'Zaloguj się';

  @override
  String get onboardingUrlExample => 'https://tubearchivist.example.com';

  @override
  String get onboardingUsername => 'nazwa użytkownika';

  @override
  String get onboardingPassword => 'hasło';

  @override
  String get onboardingToken => 'Token API';

  @override
  String get onboardingInstanceUrl => 'URL Instancji';

  @override
  String get onboardingTokenExample =>
      'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';

  @override
  String get onboardingLoginFailure =>
      'Połączenie nieudane. Sprawdź swój token i adres URL.';

  @override
  String get onboardingWelcomeText => 'Witamy w Self.Tube';

  @override
  String get onboardingMarketing1 =>
      'Łatwe przeglądanie i zarządzanie samodzielnie hostowaną instancją TubeArchivist.';

  @override
  String get onboardingMarketing2 =>
      'Uzyskaj dostęp do całej swojej instancji TubeArchivist';

  @override
  String get onboardingMarketing3 => 'Zarządzaj swoim archiwum';

  @override
  String get onboardingMarketing4 =>
      'Oglądaj filmy w sposób natywny dla użytkownika';

  @override
  String get onboardingPrivacyPolicy => 'Polityka prywatności';

  @override
  String get onboardingContinue => 'Zgadzam się i kontynuuj';

  @override
  String get onboardingAllowSelfSigned =>
      'Zezwalaj na certyfikaty podpisane samodzielnie';

  @override
  String get onboardingAllowSelfSignedDesc =>
      'W systemie Android certyfikat musi znajdować się w magazynie certyfikatów';

  @override
  String get permissionLocalNetwork => 'Dostęp do sieci lokalnej';

  @override
  String get permissionLocalNetworkDesc =>
      'Począwszy od Androida 17, aplikacje wymagają pozwolenia na dostęp do sieci lokalnej. Jeśli serwer znajduje się w sieci lokalnej, ta aplikacja wymaga pozwolenia.';

  @override
  String get sponsorblockEnable => 'Aktywuj SponsorBlock';

  @override
  String get sponsorblockSponsor => 'Pomiń sponsora';

  @override
  String get sponsorblockSponsorHint =>
      'Część filmu promująca produkt lub usługę która nie jest bezpośrednio związana z twórcą.';

  @override
  String get sponsorblockPromo => 'Pomiń autopromocję';

  @override
  String get sponsorblockPromoHint =>
      'Reklama produktu lub usługi która jest ściśle powiązana z samym twórcą.';

  @override
  String get sponsorblockInteraction => 'Pomiń interaktywną przypomnienie';

  @override
  String get sponsorblockInteractionHint =>
      'Wskazówki dotyczące wspierania twórczości lub interakcji na bezpłatnych lub płatnych platformach.';

  @override
  String get sponsorblockIntro => 'Pomiń wstęp';

  @override
  String get sponsorblockIntroHint =>
      'Fragmenty na początku filmu zawierające animację, nieruchomy obraz lub klip, pojawiające się również w innych filmach tego samego twórcy.';

  @override
  String get sponsorblockOutro => 'Pomiń zakończenie';

  @override
  String get sponsorblockOutroHint =>
      'Zwykle pod koniec filmu, gdy pojawiają się napisy końcowe i/lub wyświetlane są plansze końcowe.';

  @override
  String get sponsorblockPreview => 'Pomiń podgląd';

  @override
  String get sponsorblockPreviewHint =>
      'Zbiór klipów pokazujących, co dzieje się w tym filmie lub w innych filmach z serii, przy czym wszystkie informacje powracają później w filmie.';

  @override
  String get sponsorblockHook => 'Pomiń otwieranie zwiastuna i powitań';

  @override
  String get sponsorblockHookHint =>
      'Mówione zwiastuny nadchodzącego filmu, a także powitania i pożegnania.';

  @override
  String get sponsorblockFiller => 'Pomiń dygresje/żarty';

  @override
  String get sponsorblockFillerHint =>
      'Dygresje lub żarty odnoszące się jedynie do scen niekoniecznych do zrozumienia właściwej treści.';

  @override
  String get expandableTextMore => 'Więcej';

  @override
  String get expandableTextLess => 'Mniej';

  @override
  String get aboutTitle => 'Za pośrednictwem aplikacji';

  @override
  String get aboutVersion => 'wersja';

  @override
  String get aboutLicense => 'Licencja';

  @override
  String get aboutDeveloper => 'Opracowane przez WreckingBANG';

  @override
  String get aboutPrivacyPolicy => 'Polityka prywatności';

  @override
  String get aboutSourceCode => 'Kod źródłowy';

  @override
  String get aboutReleases => 'Archiwum wersji';

  @override
  String get aboutLog => 'Dzienniki Systemowe';

  @override
  String get aboutDependencies => 'Zależności';

  @override
  String get videoListViews => 'Kliknięcia';

  @override
  String secondsAgo(Object count) {
    return '$count sekund temu';
  }

  @override
  String secondAgo(Object count) {
    return '$count sekund temu';
  }

  @override
  String minutesAgo(Object count) {
    return '$count minut temu';
  }

  @override
  String minuteAgo(Object count) {
    return '$count minut temu';
  }

  @override
  String hoursAgo(Object count) {
    return '$count godzin temu';
  }

  @override
  String hourAgo(Object count) {
    return '$count godzinę temu';
  }

  @override
  String daysAgo(Object count) {
    return '$count dni temu';
  }

  @override
  String dayAgo(Object count) {
    return '$count dni temu';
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
    return '$count lat temu';
  }

  @override
  String yearAgo(Object count) {
    return '$count lat temu';
  }

  @override
  String get playerBrightness => 'Jasność';

  @override
  String get playerForward => 'Do przodu';

  @override
  String get playerRewind => 'Cofnij';

  @override
  String get playerSeconds => 'Sekundy';

  @override
  String get playerMinimize => 'Zminimalizować';

  @override
  String get playerMaximize => 'Maksymalizuj';

  @override
  String get playerPaused => 'Wstrzymano';

  @override
  String get playerPlay => 'ograć';

  @override
  String get playerVolume => 'głośność';

  @override
  String playerSBSkipped(Object category, Object end, Object start) {
    return '$category pominięto od $start do $end';
  }

  @override
  String get playerSBUndo => 'Anulować';

  @override
  String get playerRepeat => 'Powtarzać';

  @override
  String get playerBorderMode => 'Tryb wyświetlania';

  @override
  String get playerBorderModeContain => 'adaptować';

  @override
  String get playerBorderModeCover => 'Powiększać';

  @override
  String get playerBorderModeStretch => 'Nadąć';

  @override
  String get playerPlaybackSpeed => 'Prędkość odtwarzania';

  @override
  String get chipsOrderAsc => 'Rosnąco';

  @override
  String get chipsOrderDes => 'Zstępujący';

  @override
  String get chipsSortPub => 'Opublikowany';

  @override
  String get chipsSortDow => 'Pobrano';

  @override
  String get chipsSortVie => 'Kliknięcia';

  @override
  String get chipsSortLik => 'Polubienia';

  @override
  String get chipsSortDur => 'długość';

  @override
  String get chipsSortSiz => 'Rozmiar nośnika';

  @override
  String get chipsSortWid => 'Szerokość';

  @override
  String get chipsSortHei => 'Wysokość';

  @override
  String get chipsTypeAll => 'wszyscy';

  @override
  String get chipsTypeVid => 'Filmy';

  @override
  String get chipsTypeStr => 'Streamingi';

  @override
  String get chipsTypeSho => 'Shorts';

  @override
  String get chipsWatchedAll => 'Wszystko';

  @override
  String get chipsWatchedWat => 'Obejrzałem';

  @override
  String get chipsWatchedUnw => 'Nieobejrzany';

  @override
  String get chipsWatchedCon => 'Kontynuować';

  @override
  String get taskAddVideo => 'Dodaj wideo';

  @override
  String get taskAddVideoLabel => 'Adres URL filmu';

  @override
  String get taskRescanSubs => 'Skanuj subskrypcje';

  @override
  String get taskStartDownloads => 'Rozpocznij pobieranie';

  @override
  String get taskDownloadNow => 'Nadaj priorytet pobieraniu';

  @override
  String get taskIgnore => 'Ignorować';

  @override
  String get taskQueue => 'Kolejka';

  @override
  String get taskShowIgnored => 'Pokaż tylko zignorowane filmy';

  @override
  String get taskDeleteFromQueue => 'Usuń z kolejki';

  @override
  String get taskQueueEmpty => 'Pusta kolejka';

  @override
  String get statsBackend => 'Backend';

  @override
  String get statsVideo => 'Wideo';

  @override
  String get statsCodec => 'Codec';

  @override
  String get statsBitrate => 'Bitrate';

  @override
  String get statsSize => 'Rozmiar';

  @override
  String get statsAudio => 'Audio';

  @override
  String get statsTitle => 'Statystyki odtwarzania';

  @override
  String get userStaff => 'Pracownicy';

  @override
  String get userSuperUser => 'Superuser';

  @override
  String get dialogCancel => 'odłamać';

  @override
  String get paginationNext => 'Następny';

  @override
  String get paginationPrevious => 'Poprzedni';

  @override
  String get paginationJumpToPage => 'Przejdź do strony';

  @override
  String get paginationEmptyErr => 'Pole nie może być puste';

  @override
  String paginationRangeErr(Object lastPage) {
    return 'Numer strony musi zawierać się pomiędzy 1 a $lastPage';
  }

  @override
  String paginationRangeInfo(Object lastPage) {
    return 'Wprowadź numer strony od 1 do $lastPage';
  }

  @override
  String get paginationGo => 'start';

  @override
  String get dialogConfirmSure => 'Jesteś pewien?';

  @override
  String get dialogConfirmYes => 'Tak';

  @override
  String get dialogPlaylistAddPlaylist => 'Dodaj do Playlist';

  @override
  String get dialogPlaylistSelect => 'Wibierz Playlist';

  @override
  String get dialogPlaylistAdd => 'Dodać';
}
