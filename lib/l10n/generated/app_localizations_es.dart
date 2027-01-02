// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Self.Tube';

  @override
  String get barHome => 'Inicio';

  @override
  String get barChannels => 'Canales';

  @override
  String get barPlaylists => 'Listas de reproducción';

  @override
  String get barActions => 'Acciones';

  @override
  String get tooltipSearch => 'Buscar';

  @override
  String get tooltipSettings => 'Ajustes';

  @override
  String get homeLatestVideos => 'Últimos vídeos';

  @override
  String get homeContinueWatching => 'Seguir viendo';

  @override
  String get settingsSheetApp => 'Aplicación';

  @override
  String get settingsSheetSettings => 'Ajustes';

  @override
  String get settingsSheetDownloads => 'Descargas';

  @override
  String get settingsSheetLogout => 'Cerrar sesión';

  @override
  String get settingsSheetAbout => 'Acerca de la aplicación';

  @override
  String get settingsSheetServer => 'Servidor';

  @override
  String get settingsSheetLibraryStats => 'Estadísticas de la biblioteca';

  @override
  String get settingsShowCommentPics =>
      'Mostrar las fotos de los comentaristas';

  @override
  String get settingsShowCommentPicsDisclaimer =>
      'Esto establecerá una conexión con Google, ya que TubeArchivist no almacena las imágenes';

  @override
  String get settingsPaginationStyle => 'Estilo de paginación';

  @override
  String get settingsPaginationStylePages => 'Páginas (predeterminado)';

  @override
  String get settingsPaginationStyleShowMore => 'Mostrar más';

  @override
  String get settingsSheetComingSoon => 'Próximamente';

  @override
  String get errorNoDataFound => 'Error: Sin datos';

  @override
  String get errorFailedToLoadData => 'Error: Falló al cargar';

  @override
  String get errorConnectionFailed => 'Error al conectar al servidor.';

  @override
  String get errorTryAgain => 'Intentar otra vez';

  @override
  String get errorNothingHere => 'Aquí no hay nada…';

  @override
  String get errorCrickets => '…pero solo se oye el canto de los grillos';

  @override
  String get numberformatThousand => 'K';

  @override
  String get numberformatMillion => 'M';

  @override
  String get numberformatBillion => 'B';

  @override
  String get numberformatTrillion => 'T';

  @override
  String get sheetLocalActions => 'Acciones locales';

  @override
  String get sheetMarkWatched => 'Marcar como visto';

  @override
  String get sheetMarkUnwatched => 'Marcar como no visto';

  @override
  String get sheetOpenChannel => 'Canal abierto';

  @override
  String get sheetShare => 'Compartir';

  @override
  String get sheetDownloadLocal => 'Descargar al dispositivo';

  @override
  String get sheetServerActions => 'Acciones del servidor';

  @override
  String get sheetRedownloadServer => 'Volver a descargar al servidor';

  @override
  String get sheetDeleteVideoServer => 'Eliminar vídeo del servidor';

  @override
  String get sheetComingSoon => 'Próximamente';

  @override
  String sheetSingleItem(Object count) {
    return '$count video seleccionado';
  }

  @override
  String sheetMultiItems(Object count) {
    return '$count videos seleccionados';
  }

  @override
  String get sheetActionExec => 'Ejecutando';

  @override
  String get sheetActionInfo => 'Por favor, mantén abierta la aplicación';

  @override
  String get sheetUpdateAvail => 'Actualización de TA disponible';

  @override
  String get listShowMore => 'Ver más';

  @override
  String get settingsSaved => 'Ajustes guardados';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAccountSettings => 'Cuenta';

  @override
  String get settingsAccountSettingsDesc => 'Instancia, Clave de la api, …';

  @override
  String get settingsAppearanceSettings => 'Aspecto';

  @override
  String get settingsAppearanceSettingsDesc => '…';

  @override
  String get settingsVideoPlayer => 'Reproductor de vídeo';

  @override
  String get settingsVideoPlayerDesc => 'Ajustes de los gestos, ...';

  @override
  String get settingsSponsorBlockSettings => 'SponsorBlock';

  @override
  String get settingsSponsorBlockSettingsDesc => 'Ajustes para SponsorBlock';

  @override
  String get settingsM3Colors => 'Activar colores dinámicos';

  @override
  String get settingsVPGesturesTitle => 'Gestos';

  @override
  String get settingsVPGesturesSwipeCtrl => 'Controles de deslizamiento';

  @override
  String get settingsVPGesturesSwipeCtrlDesc =>
      'Desliza el dedo por las partes izquierda y derecha del reproductor para ajustar el volumen y el brillo';

  @override
  String get settingsVPGesturesFullscreen => 'Gesto de pantalla completa';

  @override
  String get settingsVPGesturesFullscreenDesc =>
      'Desliza el dedo hacia arriba o hacia abajo en el centro para activar o desactivar la pantalla completa';

  @override
  String get settingsVPGesturesPinch => 'Junta los dedos para ampliar';

  @override
  String get settingsVPGesturesPinchDesc => 'Próximamente';

  @override
  String get settingsVPGesturesDoubleTap => 'Toca dos veces';

  @override
  String get settingsVPGesturesDoubleTapDesc =>
      'Toca dos veces rápidamente a la derecha y a la izquierda del reproductor para saltar o rebobinar, y en el centro para reproducir o pausar';

  @override
  String get settingsVPGesturesFastForward => 'Avance rápido';

  @override
  String get settingsVPGesturesFastForwardDesc =>
      'Mantén pulsado para reproducir a doble velocidad';

  @override
  String get settingsVPAdvanded => 'Avanzado';

  @override
  String get settingsVPOverlay => 'Player-Overlay';

  @override
  String get settingsVPOverlayDesc => 'Force Mobile or Desktop Player-Overlay';

  @override
  String get settingsVPOverlayMobile => 'Mobile';

  @override
  String get settingsVPOverlayDesktop => 'Desktop';

  @override
  String get settingsVPPlayerBackend => 'Backend del reproductor';

  @override
  String get settingsVPPlayerBackendDesc =>
      'Forzar un backend para un reproductor específico';

  @override
  String get settingsVPPlayerBackendDyn => 'Dinámico';

  @override
  String get settingsDistractions => 'Interrupciones';

  @override
  String get settingsDistractionsHint => 'Evita las interrupciones';

  @override
  String get settingsDistractionsRecommendations =>
      'Desactivar las recomendaciones';

  @override
  String get settingsDistractionsComments => 'Desactivar comentarios';

  @override
  String get settingsDistractionsHome => 'Desactivar la página de inicio';

  @override
  String get settingsDistractionsHomeHint =>
      'Es necesario reiniciar la aplicación';

  @override
  String get searchLabel => 'Buscando…';

  @override
  String get searchTitle => 'Buscar';

  @override
  String get searchTooltip => 'Escribe para buscar';

  @override
  String get searchVideos => 'Vídeos';

  @override
  String get searchChannels => 'Canales';

  @override
  String get searchPlaylists => 'Listas de reproducción';

  @override
  String get playlistTitle => 'Lista de reproducción';

  @override
  String get playlistVideos => 'Vídeos';

  @override
  String get playlistAdd => 'Añadir a la lista de reproducción';

  @override
  String get playlistLocal => 'Lista de reproducción local';

  @override
  String get playlistDelete => 'Eliminar lista de reproducción';

  @override
  String get playlistRegular => 'Habitual';

  @override
  String get playlistCustom => 'Personalizado';

  @override
  String get playlistName => 'Nombre de la lista de reproducción';

  @override
  String get playlistNameHint => 'Ver más tarde...';

  @override
  String get playlistUrl => 'URL de la lista de reproducción';

  @override
  String get playlistUrlHint => 'https://youtube.com/playlist...';

  @override
  String get channelSubscribers => 'Suscriptores: ';

  @override
  String get playerTitle => 'Reproductor';

  @override
  String get playerViews => 'Visualizaciones';

  @override
  String get playerSubscribe => 'Suscribirse';

  @override
  String get playerUnsubscribe => 'Cancelar suscripción';

  @override
  String get playerDescription => 'Descripción';

  @override
  String get playerComments => 'Comentarios';

  @override
  String get playerSimilar => 'Vídeos similares';

  @override
  String get actionsTitle => 'Acciones';

  @override
  String get channelTitle => 'Canal';

  @override
  String get channelUrl => 'Url del canal';

  @override
  String get channelVideos => 'Vídeos';

  @override
  String get channelAdd => 'Añadir canal';

  @override
  String get channelDelete => 'Borrar canal';

  @override
  String get onboardingLogin => 'Iniciar sesión';

  @override
  String get onboardingUrlExample => 'https://tubearchivist.example.com';

  @override
  String get onboardingUsername => 'Nombre de usuario';

  @override
  String get onboardingPassword => 'Contraseña';

  @override
  String get onboardingToken => 'Token de la Api';

  @override
  String get onboardingInstanceUrl => 'Url de la instancia';

  @override
  String get onboardingTokenExample =>
      'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx';

  @override
  String get onboardingLoginFailure =>
      'Conexión fallida. Por favor, verifique su token y url.';

  @override
  String get onboardingWelcomeText => 'Bienvenido a Self.Tube';

  @override
  String get onboardingMarketing1 =>
      'Navegue y gestione su instancia de TubeArchivist autoalojada con facilidad.';

  @override
  String get onboardingMarketing2 =>
      'Accede a toda tu instancia de TubeArchivist';

  @override
  String get onboardingMarketing3 => 'Gestiona tu archivo';

  @override
  String get onboardingMarketing4 =>
      'Ve tus videos en una experiencia similar a la nativa';

  @override
  String get onboardingPrivacyPolicy => 'Política de privacidad';

  @override
  String get onboardingContinue => 'Aceptar y continuar';

  @override
  String get onboardingAllowSelfSigned => 'Permitir certificados autofirmados';

  @override
  String get onboardingAllowSelfSignedDesc =>
      'En Android, el certificado debe estar en el almacén de certificados del dispositivo';

  @override
  String get permissionLocalNetwork => 'Acceso a la red local';

  @override
  String get permissionLocalNetworkDesc =>
      'Android 17 requiere permiso para que las aplicaciones accedan a tu red local. Si tu servidor está en tu red local, permite que esta aplicación acceda a él.';

  @override
  String get sponsorblockEnable => 'Activar Sponsorblock';

  @override
  String get sponsorblockSponsor => 'Saltar patrocinador';

  @override
  String get sponsorblockSponsorHint =>
      'Parte de un video que promociona un producto o servicio no directamente relacionado con el creador.';

  @override
  String get sponsorblockPromo => 'Evita la autopromoción';

  @override
  String get sponsorblockPromoHint =>
      'Promocionar un producto o servicio que esté directamente relacionado con el propio creador.';

  @override
  String get sponsorblockInteraction => 'Omitir recordatorio de interacción';

  @override
  String get sponsorblockInteractionHint =>
      'Recordatorios explícitos para dar me gusta, suscribirse o interactuar con ellos en cualquier plataforma de pago o gratuita.';

  @override
  String get sponsorblockIntro => 'Saltar introducción';

  @override
  String get sponsorblockIntroHint =>
      'Segmentos que suelen encontrarse al inicio de un video y que incluyen una animación, imagen fija o clip que también se ven en otros videos del mismo creador.';

  @override
  String get sponsorblockOutro => 'Omitir el final';

  @override
  String get sponsorblockOutroHint =>
      'Típicamente cerca o al final del video, cuando aparecen los créditos y/o se muestran las tarjetas finales.';

  @override
  String get sponsorblockPreview => 'Saltar vista previa';

  @override
  String get sponsorblockPreviewHint =>
      'Recopilación de fragmentos que muestran lo que se va a tratar en este vídeo o en otros vídeos de una serie, en los que toda la información se repite más adelante en el vídeo.';

  @override
  String get sponsorblockHook => 'Saltar la presentación';

  @override
  String get sponsorblockHookHint =>
      'Tráilers narrados del próximo vídeo, saludos y despedidas.';

  @override
  String get sponsorblockFiller => 'Evita los rellenos innecesarios';

  @override
  String get sponsorblockFillerHint =>
      '«Digresiones/Bromas» es solo para escenas secundarias que no son necesarias para comprender el contenido principal del vídeo.';

  @override
  String get expandableTextMore => 'Mostrar más';

  @override
  String get expandableTextLess => 'Mostrar menos';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get aboutVersion => 'Versión';

  @override
  String get aboutLicense => 'Licencia';

  @override
  String get aboutDeveloper => 'Desarrollado por WreckingBANG';

  @override
  String get aboutPrivacyPolicy => 'Política de privacidad';

  @override
  String get aboutSourceCode => 'Código fuente';

  @override
  String get aboutReleases => 'Lanzamientos';

  @override
  String get aboutLog => 'Registros del sistema';

  @override
  String get aboutDependencies => 'Dependencias';

  @override
  String get videoListViews => 'visualizaciones';

  @override
  String secondsAgo(Object count) {
    return 'Hace $count segundos';
  }

  @override
  String secondAgo(Object count) {
    return 'Hace $count segundo';
  }

  @override
  String minutesAgo(Object count) {
    return 'Hace $count minutos';
  }

  @override
  String minuteAgo(Object count) {
    return 'Hace $count minuto';
  }

  @override
  String hoursAgo(Object count) {
    return 'Hace $count hora';
  }

  @override
  String hourAgo(Object count) {
    return 'Hace $count horas';
  }

  @override
  String daysAgo(Object count) {
    return 'Hace $count días';
  }

  @override
  String dayAgo(Object count) {
    return 'Hace $count día';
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
    return 'Hace $count año';
  }

  @override
  String yearAgo(Object count) {
    return 'Hace $count años';
  }

  @override
  String get playerBrightness => 'Brillo';

  @override
  String get playerForward => 'Avanzar';

  @override
  String get playerRewind => 'Retroceder';

  @override
  String get playerSeconds => 'segundos';

  @override
  String get playerMinimize => 'Minimizar';

  @override
  String get playerMaximize => 'Maximizar';

  @override
  String get playerPaused => 'Pausado';

  @override
  String get playerPlay => 'Reproducir';

  @override
  String get playerVolume => 'Volumen';

  @override
  String playerSBSkipped(Object category, Object end, Object start) {
    return 'Omitido $category desde $start hasta $end';
  }

  @override
  String get playerSBUndo => 'Deshacer';

  @override
  String get playerRepeat => 'Repetir';

  @override
  String get playerBorderMode => 'Modo de visualización';

  @override
  String get playerBorderModeContain => 'Aspecto original';

  @override
  String get playerBorderModeCover => 'Portada (Recortar)';

  @override
  String get playerBorderModeStretch => 'Rellenar';

  @override
  String get playerPlaybackSpeed => 'Velocidad de reproducción';

  @override
  String get chipsOrderAsc => 'Creciente';

  @override
  String get chipsOrderDes => 'Decreciente';

  @override
  String get chipsSortPub => 'Publicado';

  @override
  String get chipsSortDow => 'Descargado';

  @override
  String get chipsSortVie => 'Visualizaciones';

  @override
  String get chipsSortLik => 'Me gusta';

  @override
  String get chipsSortDur => 'Duración';

  @override
  String get chipsSortSiz => 'Tamaño del soporte';

  @override
  String get chipsSortWid => 'Ancho';

  @override
  String get chipsSortHei => 'Alto';

  @override
  String get chipsTypeAll => 'Todo';

  @override
  String get chipsTypeVid => 'Vídeos';

  @override
  String get chipsTypeStr => 'En directo';

  @override
  String get chipsTypeSho => 'Vídeos cortos';

  @override
  String get chipsWatchedAll => 'Todo';

  @override
  String get chipsWatchedWat => 'Visto';

  @override
  String get chipsWatchedUnw => 'Sin ver';

  @override
  String get chipsWatchedCon => 'Continuar';

  @override
  String get taskAddVideo => 'Añadir vídeo';

  @override
  String get taskAddVideoLabel => 'Url del vídeo';

  @override
  String get taskRescanSubs => 'Volver a escanear los subtítulos';

  @override
  String get taskStartDownloads => 'Iniciar las descargas';

  @override
  String get taskDownloadNow => 'Descargando';

  @override
  String get taskIgnore => 'Ignorar';

  @override
  String get taskQueue => 'Cola';

  @override
  String get taskShowIgnored => 'Mostrar solo los vídeos ignorados';

  @override
  String get taskDeleteFromQueue => 'Eliminar de la cola';

  @override
  String get taskQueueEmpty => 'Cola vacía';

  @override
  String get statsBackend => 'Backend';

  @override
  String get statsVideo => 'Vídeo';

  @override
  String get statsCodec => 'Códec';

  @override
  String get statsBitrate => 'Bitrate (tasa de bits)';

  @override
  String get statsSize => 'Tamaño';

  @override
  String get statsAudio => 'Audio';

  @override
  String get statsTitle => 'Estadísticas de reproducción';

  @override
  String get userStaff => 'Empleados';

  @override
  String get userSuperUser => 'Superusuario';

  @override
  String get dialogCancel => 'Cancelar';

  @override
  String get paginationNext => 'Siguiente';

  @override
  String get paginationPrevious => 'Anterior';

  @override
  String get paginationJumpToPage => 'Saltar a la página';

  @override
  String get paginationEmptyErr => 'No puede estar vacío';

  @override
  String paginationRangeErr(Object lastPage) {
    return 'El valor debe estar entre 1 y $lastPage';
  }

  @override
  String paginationRangeInfo(Object lastPage) {
    return 'Ingrese un valor entre 1 y $lastPage';
  }

  @override
  String get paginationGo => 'Ir';

  @override
  String get dialogConfirmSure => '¿Está seguro?';

  @override
  String get dialogConfirmYes => 'Sí';

  @override
  String get dialogPlaylistAddPlaylist => 'Añadir a la lista de reproducción';

  @override
  String get dialogPlaylistSelect => 'Seleccione una lista de reproducción';

  @override
  String get dialogPlaylistAdd => 'Añadir';
}
