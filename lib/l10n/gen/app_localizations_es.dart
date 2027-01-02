// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navHome => 'Inicio';

  @override
  String get navTogether => 'Juntos';

  @override
  String get navSend => 'Enviar';

  @override
  String get navSendHint => 'Enviar a su widget';

  @override
  String get navMemories => 'Recuerdos';

  @override
  String get navMe => 'Yo';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get commonOn => 'Activado';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'tu persona';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': '¿Descartar esta carta?',
      'surprise': '¿Descartar esta sorpresa?',
      'changes': '¿Descartar los cambios?',
      'question': '¿Descartar esta pregunta?',
      'other': '¿Descartar esto?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Se perderá lo que escribiste aquí.';

  @override
  String get discardOk => 'Descartar';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Novia',
      'boyfriend': 'Novio',
      'partner': 'Pareja',
      'wife': 'Esposa',
      'husband': 'Esposo',
      'fiance': 'Prometido/a',
      'best_friend': 'Mejor amigo/a',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Hermano/a',
      'other': 'Pareja',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Sin conexión con nadie';

  @override
  String meIsYour(String name, String label) {
    return '$name es tu $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'En pareja con $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Mejores amigos con $name';
  }

  @override
  String get meSinceToday => 'desde hoy';

  @override
  String meSinceDate(String date) {
    return 'desde el $date';
  }

  @override
  String get meSetMood => 'Elige cómo te sientes';

  @override
  String meAddStatus(String name) {
    return 'Añade un estado para $name';
  }

  @override
  String get meWidgets => 'Widgets';

  @override
  String get meWidgetsThemes => 'Mis widgets y temas';

  @override
  String get widgetHelpTitle => '¿El widget no se actualiza?';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String mePartnerProfile(String name) {
    return 'Perfil de $name';
  }

  @override
  String get settingsRelationship => 'Relación';

  @override
  String get meInsights => 'Nuestros datos';

  @override
  String get meNotificationsAppearance => 'Notificaciones y apariencia';

  @override
  String get privacyTitle => 'Privacidad y datos';

  @override
  String get helpTitle => 'Ayuda y comentarios';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get meDemoMode => 'modo demo (en este teléfono)';

  @override
  String get meEditProfile => 'Editar perfil';

  @override
  String get mePlusActive => 'Duosy Plus está activo';

  @override
  String get mePlusGet => 'Consigue Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'Compartido con $name';
  }

  @override
  String get mePlusPitch =>
      'Envíos sin límite, todos los packs, todos los recuerdos — para los dos';

  @override
  String get settingsRelationshipRow =>
      'Tipo de relación, etiquetas y aniversario';

  @override
  String get settingsCouple => 'Pareja';

  @override
  String get settingsBestFriends => 'Mejores amigos';

  @override
  String get settingsNicknameFriends => 'Apodo, amigos desde';

  @override
  String get settingsNicknameCouple => 'Apodo, juntos desde';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsTaps => 'Toques de “pienso en ti”';

  @override
  String get settingsDailyQuestion => 'Pregunta del día';

  @override
  String get settingsChat => 'Chat y buenas noches';

  @override
  String get settingsReminders => 'Avisos de la planta y el calendario';

  @override
  String get settingsPhotos => 'Fotos, notas y dibujos';

  @override
  String get settingsPhotosHint =>
      'Siempre llegan a tu widget. Cambia el sonido en los ajustes de Android.';

  @override
  String get settingsAlwaysOn => 'Siempre activo';

  @override
  String get settingsQuietHours => 'Horas de silencio';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · el widget se sigue actualizando en silencio';
  }

  @override
  String get settingsQuietOff => 'Pausa las notificaciones por la noche';

  @override
  String get settingsFrom => 'Desde';

  @override
  String get settingsTo => 'Hasta';

  @override
  String get settingsQuietStartSame => 'Elige un inicio distinto del final';

  @override
  String get settingsQuietEndSame => 'Elige un final distinto del inicio';

  @override
  String get settingsAllowNotifications => 'Permitir notificaciones';

  @override
  String get settingsAndroidPermission => 'Permiso de Android';

  @override
  String get settingsNotificationsOn => 'Las notificaciones están activadas';

  @override
  String get settingsNotificationsOff =>
      'Las notificaciones están desactivadas. Puedes activarlas aquí cuando quieras.';

  @override
  String get settingsTurnOnAllow =>
      'Activa “Permitir notificaciones” para Duosy';

  @override
  String get settingsEnableInAndroid =>
      'Activa las notificaciones en los ajustes de Android';

  @override
  String get settingsCallPopup => 'Ventana de llamada entrante';

  @override
  String get settingsCallPopupHint =>
      'Deja que las llamadas aparezcan en pantalla';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSheetHint =>
      'Para Duosy en este teléfono. Tu persona conserva su propio idioma.';

  @override
  String get settingsLanguagePhone => 'El del teléfono';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsTextSize =>
      'El tamaño del texto sigue el ajuste de fuente de Android.';

  @override
  String get signOutTitle => '¿Cerrar sesión?';

  @override
  String get signOutBody =>
      'Tus widgets mostrarán “Abre Duosy para conectarte” hasta que vuelvas a iniciar sesión.';

  @override
  String get deleteTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteBody =>
      'Esto elimina para siempre tu perfil, todo lo que enviaste y tu conexión. No se puede deshacer.';

  @override
  String get deleteOk => 'Eliminar para siempre';

  @override
  String get deleteProgress =>
      'Eliminando tu cuenta… Puede tardar unos minutos.';

  @override
  String get exportBusy =>
      'Tu exportación aún se está preparando. Se abrirá cuando esté lista.';

  @override
  String get exportStarted =>
      'Preparando tu exportación… Puede tardar unos minutos. Se abrirá cuando esté lista.';

  @override
  String get exportEmpty => 'Aún no hay nada que exportar';

  @override
  String get exportShareText => 'Exportación de recuerdos de Duosy';

  @override
  String get privacyOnPhone => 'En este teléfono';

  @override
  String get privacyAppLock => 'Bloqueo de la app';

  @override
  String get privacyAppLockHint => 'Pide un PIN para abrir Duosy';

  @override
  String get privacyYourMemories => 'Tus recuerdos';

  @override
  String get privacyExport => 'Exportar nuestros recuerdos';

  @override
  String get privacyExportHint => 'Fotos + un archivo JSON';

  @override
  String privacyUnpair(String name) {
    return 'Desconectarte de $name';
  }

  @override
  String get privacyUnpairHint =>
      'Los recuerdos compartidos se eliminan a los 7 días';

  @override
  String privacyUnpairTitle(String name) {
    return '¿Desconectarte de $name?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Sus recuerdos, preguntas, cuentas atrás y la planta se eliminan a los 7 días. Hasta entonces los dos pueden exportarlos, o volver a conectarse para conservarlo todo. $name recibirá un aviso.';
  }

  @override
  String get privacyUnpairOk => 'Desconectar';

  @override
  String get privacyAccount => 'Cuenta';

  @override
  String get privacyDelete => 'Eliminar mi cuenta';

  @override
  String get privacyDeleteHint => 'Para siempre, con todo lo que enviaste';

  @override
  String get privacyLegal => 'Legal';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get privacyTerms => 'Términos de uso';

  @override
  String get privacyByDesign => 'Privado por diseño';

  @override
  String privacyPromise(String name) {
    return 'Sin perfiles públicos, sin búsquedas, sin desconocidos. Solo tú y $name ven lo que comparten. Se quita la ubicación de las fotos. Los datos se cifran en tránsito y en reposo (no de extremo a extremo).';
  }

  @override
  String get privacyNoStrangers => 'Sin desconocidos';

  @override
  String get privacyNoLocation => 'Fotos sin ubicación';

  @override
  String get privacyEncrypted => 'Cifrado';

  @override
  String get helpCommon => 'Preguntas frecuentes';

  @override
  String get helpFastQ => '¿Cuánto tardan en llegar las fotos?';

  @override
  String get helpFastA =>
      'Normalmente unos segundos. Algunos teléfonos retrasan el trabajo en segundo plano para ahorrar batería: mira “¿El widget no se actualiza?”.';

  @override
  String get helpPlusQ => '¿Duosy Plus es compartido?';

  @override
  String get helpPlusA =>
      'Sí. Una suscripción vale para los dos. Si se desconectan, Plus se queda con quien lo compró.';

  @override
  String get helpConnectQ => '¿Cómo nos conectamos?';

  @override
  String get helpConnectA =>
      'Uno toca “Invita a tu persona” y envía el código de 6 caracteres (o el enlace). El otro toca “Tengo un código” y lo escribe. Quedan conectados en cuanto se acepta el código, como pareja o como mejores amigos, según lo que eligió quien invitó. Pueden cambiar el tipo de relación después en Ajustes → Relación.';

  @override
  String get helpStreakQ => '¿Qué cuenta para la racha?';

  @override
  String get helpStreakA =>
      'Enviar algo, un toque de corazón o responder la pregunta del día. Un día cuenta cuando los dos hacen algo.';

  @override
  String get helpChangeQ => '¿Puedo cambiar de persona?';

  @override
  String get helpChangeA =>
      'Desconéctate en Privacidad y datos y luego invita a alguien nuevo.';

  @override
  String get helpTouch => 'Escríbenos';

  @override
  String get helpReport => 'Informar de un problema';

  @override
  String get helpReportHint => 'Cuéntanos qué salió mal';

  @override
  String get helpRate => 'Valora Duosy';

  @override
  String get helpRateHint => 'De verdad nos ayuda a crecer';

  @override
  String get helpHeroTitle => '¿Cómo podemos ayudarte?';

  @override
  String get helpHeroBody =>
      'Respuestas rápidas abajo, o escríbenos. Leemos todos los mensajes.';

  @override
  String get widgetHelpRefresh => 'Actualizar mis widgets ahora';

  @override
  String get widgetHelpRefreshed => 'Widgets actualizados';

  @override
  String get widgetHelpStuck =>
      '¿Sigue igual? Quita el widget y vuelve a añadirlo, o reinicia el teléfono. Abrir Duosy siempre actualiza el widget.';

  @override
  String get widgetHelpNote =>
      'Algunos teléfonos pausan las apps en segundo plano para ahorrar batería, y eso puede retrasar tu widget. Estos pasos lo arreglan en la mayoría:';

  @override
  String get chatHeads => 'Burbujas de chat';

  @override
  String get chatHeadsOff =>
      'Los mensajes flotan sobre otras apps, como en Messenger';

  @override
  String get chatHeadsOn =>
      'Los mensajes flotan sobre otras apps · toca para chatear';

  @override
  String get chatHeadsBlocked =>
      'Las burbujas están desactivadas para Duosy · toca “Permitir”';

  @override
  String get chatHeadsAllow => 'Permitir';

  @override
  String get bubbleNotPaired =>
      'Primero abre Duosy para conectarte con tu persona 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Ajustes → Batería → Límites de uso en segundo plano → quita Duosy de “Apps en suspensión”';

  @override
  String get widgetHelpXiaomiLock =>
      'En Recientes, mantén pulsado Duosy → bloquéalo';

  @override
  String get widgetHelpHuaweiManual =>
      'Ajustes → Batería → Inicio de apps → Duosy → Gestionar manualmente, activa las tres opciones';

  @override
  String get widgetHelpPixel => 'Google Pixel y otros';

  @override
  String get homeFindWidgets => 'Encontrarás los widgets en la pestaña Yo';

  @override
  String homeLatestFrom(String name) {
    return 'Lo último de $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString por enviar · saldrán cuando vuelvas a tener conexión';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'No se pudo enviar tu foto',
      'note': 'No se pudo enviar tu nota',
      'doodle': 'No se pudo enviar tu dibujo',
      'voice_message': 'No se pudo enviar tu mensaje de voz',
      'heart_tap': 'No se pudo enviar tu toque de corazón',
      'letter': 'No se pudo enviar tu carta',
      'surprise': 'No se pudo enviar tu sorpresa',
      'answer': 'No se pudo enviar tu respuesta',
      'snap': 'No se pudo enviar tu snap',
      'tap': 'No se pudo enviar tu toque',
      'other': 'No se pudo enviar tu mensaje',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString envíos no pudieron salir';
  }

  @override
  String get homeMorning => 'Buenos días';

  @override
  String get homeHey => 'Hola';

  @override
  String get homeEvening => 'Buenas noches';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return 'Ánimo de $name: $mood';
  }

  @override
  String homeReady(String name) {
    return '¿Todo listo para un buen día con $name?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Feliz',
      'Loved': 'Con amor',
      'Sleepy': 'Con sueño',
      'Sick': 'Mal de salud',
      'Stressed': 'Con estrés',
      'Excited': 'Con ilusión',
      'Sad': 'Triste',
      'Busy': 'Con mil cosas',
      'Calm': 'En calma',
      'Hungry': 'Con hambre',
      'Cold': 'Con frío',
      'Tired': 'Sin energía',
      'other': 'Feliz',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Racha';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Planta';

  @override
  String get homePlantWilted => 'necesita amor';

  @override
  String get homePlantOf => 'de 8 crecidas';

  @override
  String get homeCountdown => 'Cuenta atrás';

  @override
  String get homeNextUp => 'Lo próximo';

  @override
  String get homeNextDate => 'Próxima cita';

  @override
  String get homeToday => 'Hoy';

  @override
  String get homeAddOne => 'añade una';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días más',
      one: 'día más',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Tú y $name';
  }

  @override
  String get homeSendPhoto => 'Envía una foto';

  @override
  String homeSendPhotoHint(String name) {
    return 'Llega a la pantalla de inicio de $name';
  }

  @override
  String get homeAnswerToday => 'Responde la pregunta de hoy';

  @override
  String get homeNewQuestion => 'Una nueva cada mañana';

  @override
  String get homeSendTap => 'Envía un toque de corazón';

  @override
  String get homeSendTapHint => 'Una vibración suave que dice “pienso en ti”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name lo va a sentir $emoji';
  }

  @override
  String get homeProgress => 'El progreso de hoy';

  @override
  String get homeAllDone => 'Todo hecho 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Faltan $countString';
  }

  @override
  String homeNext(String title) {
    return 'Sigue: $title';
  }

  @override
  String get homeRituals => 'Los rituales de hoy';

  @override
  String get homeWidgetNudge =>
      'Añade el widget de Duosy a tu pantalla de inicio para no perderte nada';

  @override
  String homeWaitingPhoto(String name) {
    return 'Esperando la primera foto de $name';
  }

  @override
  String get homeSendFirst => '¿Y si envías tú la primera?';

  @override
  String get homeSecret => 'Admirador secreto';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Lo último de $name. $caption. Abre para responder';
  }

  @override
  String get homeReply => 'Responder';

  @override
  String homeTapSent(String label, String emoji) {
    return 'Enviado: “$label” $emoji';
  }

  @override
  String get homeHeartTap => 'Toque de corazón';

  @override
  String get homeLoveTap => 'Toque de amor';

  @override
  String homeThinkingOf(String name) {
    return '¿Piensas en $name?';
  }

  @override
  String get homeTapHint => 'Toca el corazón o envía un mensajito';

  @override
  String homeTapSpoken(String name) {
    return 'Envía a $name un toque de “pienso en ti”';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Corazón',
      'thinking': 'Pienso en ti',
      'miss': 'Te extraño',
      'hug': 'Abrazo',
      'kiss': 'Beso',
      'proud': 'Qué orgullo',
      'love': 'Te quiero',
      'other': 'Corazón',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name no deja de pensar en ti',
      'miss': '$name te extraña mucho',
      'hug': '$name te envió un abrazo enorme',
      'kiss': '$name te envió un beso',
      'proud': '$name siente mucho orgullo por ti',
      'love': '$name te quiere',
      'other': '$name está pensando en ti',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'Ya respondieron los dos: ¡toca para ver! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'Esperando a $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name ya respondió. ¡Te toca!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Responde para ver la respuesta de $name';
  }

  @override
  String get homeQuestionOfDay => 'Pregunta del día';

  @override
  String get homeChat => 'Chat';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chat, $countString sin leer';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name te dio las buenas noches 💤';
  }

  @override
  String get homeGoodnight => 'Ritual de buenas noches';

  @override
  String get homeGoodnightHint => 'Comparte el mejor momento de tu día';

  @override
  String homeLetterOpened(String name) {
    return 'Se abrió una carta de $name';
  }

  @override
  String homeSurprise(String name) {
    return '$name te envió una sorpresa';
  }

  @override
  String homeReason(String name) {
    return 'Ya llegó la razón de hoy de $name';
  }

  @override
  String get homeTapOpen => 'Toca para abrir';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Toca para abrir · $countString más esperando';
  }

  @override
  String get homeOnThisDay => 'Un día como hoy';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $countString años',
      one: 'Hace 1 año',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'ahora mismo';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'hace $countString min';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'hace $countString h';
  }

  @override
  String get agoYesterday => 'Ayer';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'hace $countString d';
  }

  @override
  String get popupShow => 'Mostrar eventos en tu pantalla';

  @override
  String get popupShowHint =>
      'Para que cada uno se abra solo a su hora, incluso con la pantalla bloqueada. Toca para permitirlo.';

  @override
  String get popupAlarms => 'Permitir alarmas';

  @override
  String get popupAlarmsHint =>
      'Para que tus eventos se abran y suenen puntuales en este teléfono. Toca para permitirlo.';

  @override
  String get popupLater => 'Aún puedes activarlo desde el calendario';

  @override
  String get popupAlarmTitle => 'Ve tu alarma cuando suene';

  @override
  String get popupMissTitle => 'No te lo pierdas';

  @override
  String get popupAlarmBody =>
      'Puede abrirse en tu pantalla, incluso con el teléfono bloqueado, para que la apagues o la dejes para más tarde.';

  @override
  String get popupMissBody =>
      'Cuando sea la hora, Duosy puede abrirlo en tu pantalla, incluso sobre otras apps o con el teléfono bloqueado. Sin sonido.';

  @override
  String get popupOverlayStep =>
      'Ahora se abrirán los Ajustes: busca Duosy, activa “Mostrar sobre otras apps” y vuelve aquí.';

  @override
  String get popupExactTitle => 'Justo a tiempo';

  @override
  String get popupExactBody =>
      'Para que tus eventos se abran y suenen al minuto. Ahora se abrirán los Ajustes: activa “Permitir alarmas y recordatorios” para Duosy y vuelve aquí.';

  @override
  String get popupOpenSettings => 'Abrir ajustes';

  @override
  String get popupNoSettings =>
      'No se pudieron abrir los Ajustes. Ábrelos tú y busca Duosy en Apps.';

  @override
  String get introBadge => 'Widget para parejas y besties';

  @override
  String get introHomeTitle => 'En su pantalla de inicio';

  @override
  String get introHomeBody =>
      'Envía una foto, una nota o un dibujo que llega directo a su widget.';

  @override
  String get introTwoTitle => 'Para parejas y besties';

  @override
  String get introTwoBody =>
      'Cuentas atrás, rachas, una planta compartida y preguntas diarias, hechas para dos.';

  @override
  String get introPrivateTitle => 'Privado, solo para dos';

  @override
  String get introPrivateBody =>
      'Sin desconocidos ni perfiles públicos. Solo tú y tu persona.';

  @override
  String get introSkip => 'Saltar';

  @override
  String get introStart => 'Empezar';

  @override
  String get introNext => 'Siguiente';

  @override
  String get introNewNote => 'NOTA NUEVA';

  @override
  String get introThinking => 'Pienso\nen ti';

  @override
  String get introSent => 'Enviado';

  @override
  String get introCountdown => 'CUENTA ATRÁS';

  @override
  String get introDaysToGo => 'días para el día';

  @override
  String get introStreak => 'RACHA';

  @override
  String get introDaysRow => 'días seguidos';

  @override
  String get introPlant => 'NUESTRA PLANTA';

  @override
  String get introWatered => 'Regada\nhoy';

  @override
  String get introQuestion => 'PREGUNTA DEL DÍA';

  @override
  String get introQuestionSample => '¿Qué te hizo sonreír hoy?';

  @override
  String get emailTypeFirst =>
      'Primero escribe tu correo y luego toca “¿Olvidaste tu contraseña?”';

  @override
  String get emailResetSent =>
      'Si ese correo tiene una cuenta, el enlace va en camino. Mira también en spam.';

  @override
  String get commonBack => 'Atrás';

  @override
  String get emailCreateTitle => 'Crea tu cuenta';

  @override
  String get emailSignInTitle => 'Inicia sesión con tu correo';

  @override
  String get emailCreateHint =>
      'Te enviaremos un enlace para confirmar tu correo. Puedes empezar ya.';

  @override
  String get emailSignInHint =>
      '¿Antes usaste Google? Vuelve atrás y toca Continuar con Google.';

  @override
  String get emailEmail => 'Correo';

  @override
  String get emailPassword => 'Contraseña';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Al menos $countString caracteres';
  }

  @override
  String get emailShow => 'Mostrar';

  @override
  String get emailHide => 'Ocultar';

  @override
  String get emailCreate => 'Crear cuenta';

  @override
  String get emailSignIn => 'Iniciar sesión';

  @override
  String get emailBusy => 'Preparando tu cuenta. Puede tardar hasta un minuto.';

  @override
  String get emailHave => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get emailNew => '¿Es tu primera vez? Crea una cuenta';

  @override
  String get emailForgot => '¿Olvidaste tu contraseña?';

  @override
  String get welcomeAddGoogle => 'Añade una cuenta de Google';

  @override
  String get welcomeAddGoogleBody =>
      'Aún no hay una cuenta de Google en este teléfono. Añade una en los ajustes, vuelve y toca Continuar con Google.';

  @override
  String get welcomeAddAccount => 'Añadir cuenta';

  @override
  String get welcomeOpenSettings =>
      'Abre Ajustes › Cuentas › Añadir cuenta › Google';

  @override
  String get welcomeTitle => 'Tu persona favorita,\nen tu pantalla\nde inicio';

  @override
  String get welcomeBody =>
      'Envía fotos, notas y dibujos que aparecen en su widget en segundos. Para parejas y mejores amigos.';

  @override
  String get welcomeGoogle => 'Continuar con Google';

  @override
  String get welcomeDemo =>
      'Modo demo: tu cuenta se queda en este teléfono y te acompaña una pareja simulada.';

  @override
  String get welcomeAgree => 'Al continuar aceptas nuestros ';

  @override
  String get welcomeTerms => 'Términos';

  @override
  String get welcomeAnd => ' y la ';

  @override
  String get welcomePrivacy => 'Política de privacidad';

  @override
  String get welcomeAge => '. Solo mayores de 18.';

  @override
  String get welcomeEmail => 'Entra o regístrate con tu correo';

  @override
  String get welcomeMissYou => '¡Te extraño!';

  @override
  String get profileName => 'Tu nombre';

  @override
  String get profileHint => 'p. ej. Andrea';

  @override
  String get profileSave => 'Guardar';

  @override
  String get profileTitle => '¿Cómo debe llamarte tu persona?';

  @override
  String get profileShows => 'Esto se ve en su widget.';

  @override
  String get profileContinue => 'Continuar';

  @override
  String get profileDelete => 'Eliminar cuenta';

  @override
  String get profilePhoto => 'Cambiar foto';

  @override
  String get profileTapPhoto => 'Toca la foto para cambiarla';

  @override
  String get profileAge => 'Confirmo que tengo 18 años o más';

  @override
  String connectedTitle(String name) {
    return '¡Tú y $name ya están conectados!';
  }

  @override
  String get connectedBody =>
      'Ahora añade el widget de Duosy para que sus fotos lleguen directo a tu pantalla de inicio.';

  @override
  String get connectedSetUp => 'Configurar mi widget';

  @override
  String askNotifyTitle(String name) {
    return 'Entérate cuando $name piense en ti';
  }

  @override
  String askNotifyBody(String name) {
    return 'Solo te avisamos de cosas de $name: fotos nuevas, toques de corazón, respuestas y tu planta. Puedes ajustarlo cuando quieras.';
  }

  @override
  String get askNotifyOn => 'Activar notificaciones';

  @override
  String get commonNotNow => 'Ahora no';

  @override
  String get askNotifySample => 'Foto nueva 📸';

  @override
  String get pairWho => '¿Con quién te conectas?';

  @override
  String get pairWhoHint => 'Duosy es solo para dos. Puedes cambiarlo después.';

  @override
  String get pairPartner => 'Mi pareja';

  @override
  String get pairPartnerHint =>
      'Modo pareja — notas de amor, preguntas picantes, aniversarios';

  @override
  String get pairFriend => 'Mi mejor amigo o amiga';

  @override
  String get pairFriendHint =>
      'Modo mejores amigos — bromas internas, preguntas BFF, viajes';

  @override
  String pairSaveMemories(String name) {
    return 'Guarda tus recuerdos con $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Se eliminan después del $date. Exporta antes tus fotos y respuestas.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Se eliminan después del $date. Exporta antes tus fotos y respuestas, o vuelve a conectarte con $name para recuperarlo todo.';
  }

  @override
  String get pairExport => 'Exportar recuerdos';

  @override
  String get pairTheyAre => 'Esa persona es mi… (opcional)';

  @override
  String get pairHow =>
      'Uno envía un código de invitación y el otro lo escribe. Eso es todo: ya están conectados.';

  @override
  String get pairInvite => 'Invita a tu persona';

  @override
  String get pairHaveCode => 'Tengo un código';

  @override
  String pairInviteYour(String label) {
    return 'Invita a tu $label';
  }

  @override
  String get pairInviteHint =>
      'Envíale este código (o el enlace). Cuando lo escriba en Duosy, quedarán conectados.';

  @override
  String get pairInviteFailed => 'No se pudo crear tu código de invitación';

  @override
  String get commonTryAgain => 'Intentar de nuevo';

  @override
  String get pairYourCode => 'Tu código';

  @override
  String pairCodeSpoken(String code) {
    return 'Código de invitación $code';
  }

  @override
  String get pairCodeCopied => 'Código copiado';

  @override
  String get pairCopyCode => 'Copiar código';

  @override
  String get pairNewCode => 'Pedir un código nuevo';

  @override
  String get pairShareLink => 'Compartir enlace de invitación';

  @override
  String pairShareText(String link, String code) {
    return 'Únete a mí en Duosy 👋 para enviarnos cosas a la pantalla de inicio: $link (código $code)';
  }

  @override
  String get pairWaiting => 'Esperando a que se una…';

  @override
  String get pairDemoJoin =>
      'Modo demo: una pareja simulada se unirá en unos segundos.';

  @override
  String get pairEnterCode => 'Escribe su código';

  @override
  String get pairDemoCode =>
      'Modo demo: cualquier código de 6 caracteres te conecta con una pareja simulada.';

  @override
  String get pairFindCode => 'Está en su app Duosy, en “Invita a tu persona”.';

  @override
  String get pairInviteCode => 'Código de invitación';

  @override
  String get pairConnect => 'Conectar';

  @override
  String get pairExpired => 'Este código ha caducado';

  @override
  String get pairExpiresMinute => 'Caduca en un minuto';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Caduca en $countString minutos';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Caduca en $countString horas';
  }

  @override
  String tutorialSpoken(String name) {
    return 'Pantalla de inicio de un teléfono con una foto de $name en el widget de Duosy';
  }

  @override
  String get tutorialSentPhoto => 'envió una foto';

  @override
  String get tutorialNow => 'ahora';

  @override
  String get tutorialPutBefore => 'Pon a ';

  @override
  String get tutorialPutAfter => ' en tu pantalla de inicio';

  @override
  String get tutorialSetBefore => '¡Listo! ';

  @override
  String get tutorialSetAfter => ' ya está en tu pantalla de inicio';

  @override
  String get tutorialSetBody =>
      'Todo lo que envíe aparece ahí, sin abrir ninguna app.';

  @override
  String get tutorialPutBody =>
      'El widget es el corazón de Duosy. Todo lo que envíe aparece aquí al instante.';

  @override
  String get tutorialOrPlace => 'O colócalo tú';

  @override
  String get tutorialHow => 'Cómo añadirlo';

  @override
  String get tutorialBigger => '¿Quieres fotos más grandes?';

  @override
  String get tutorialBiggerHint =>
      'Mantén pulsado el widget y arrastra sus bordes.';

  @override
  String get tutorialAdd => 'Añadir a la pantalla de inicio';

  @override
  String get commonDone => 'Listo';

  @override
  String get tutorialLater => 'Lo haré después';

  @override
  String get stepHold => 'Mantén';

  @override
  String get stepHoldHint => 'un hueco vacío de tu pantalla de inicio';

  @override
  String get stepFind => 'Busca';

  @override
  String get stepFindHint => '“Duosy” en Widgets';

  @override
  String get stepDrop => 'Suelta';

  @override
  String get stepDropHint => 'el widget de foto en su sitio';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Al verlos',
      'day': '24 horas',
      'week': '7 días',
      'month': '1 mes',
      'year': '1 año',
      'other': 'Nunca',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Visto',
      'day': '24 h',
      'week': '7 d',
      'month': '1 mes',
      'year': '1 año',
      'other': 'No',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'al verlos',
      'day': '24 horas',
      'week': '7 días',
      'month': '1 mes',
      'year': '1 año',
      'other': 'desactivado',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (por defecto)';
  }

  @override
  String get chatYou => 'Tú';

  @override
  String get chatTtlTitle => 'Mensajes que desaparecen';

  @override
  String get chatTtlFirst =>
      'Los mensajes nuevos se borran este tiempo después de enviarse, para los dos. Cuando lo elijas, solo tú podrás cambiarlo.';

  @override
  String get chatTtlMine =>
      'Los mensajes nuevos se borran este tiempo después de enviarse, para los dos. Solo tú puedes cambiarlo.';

  @override
  String chatTtlTheirs(String name) {
    return '$name eligió esto, así que solo $name puede cambiarlo. Elige uno para pedírselo a $name.';
  }

  @override
  String get chatTtlViewedHint =>
      'Al verlos: se borran cuando ya se vieron y se cierra el chat.';

  @override
  String chatTtlAsked(String name) {
    return 'Se lo pediste a $name. Cambiará cuando $name acepte.';
  }

  @override
  String get chatSendPhoto => 'Enviar una foto';

  @override
  String chatSendPhotoHint(String name) {
    return 'Aparece en tu chat con $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abierto $countString veces de $limit',
      one: 'Abierto una vez de $limit',
      zero: 'Sin abrir, máximo $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Este snap ya no está';

  @override
  String get chatPhotoLocked => 'Ya viste esta foto. Está bloqueada 🔒';

  @override
  String get chatSavedPhotos => 'Guardada en tus fotos';

  @override
  String get chatMicOff => 'Activa el micrófono para enviar mensajes de voz';

  @override
  String get chatRecordFailed => 'No se pudo empezar a grabar';

  @override
  String get chatHoldLonger => 'Mantén pulsado un poco más para grabar';

  @override
  String get chatSavedToast => 'Guardado. Este mensaje no desaparecerá';

  @override
  String chatUnsaved(String what) {
    return 'Ya no está guardado. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Desaparece en $label';
  }

  @override
  String get chatGoesSeen => 'Desaparece cuando se haya visto';

  @override
  String get chatStays => 'Se queda hasta que lo borres';

  @override
  String chatDownloadNote(String name) {
    return '$name sabrá si descargas la foto';
  }

  @override
  String get chatReply => 'Responder';

  @override
  String get chatCopy => 'Copiar';

  @override
  String get chatDownload => 'Descargar';

  @override
  String get chatSave => 'Guardar';

  @override
  String get chatUnsave => 'No guardar';

  @override
  String get chatDelete => 'Borrar';

  @override
  String get chatCopied => 'Copiado';

  @override
  String get chatMoreReactions => 'Más reacciones';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '¿Borrar $countString mensajes?';
  }

  @override
  String get chatRemoveLine => '¿Quitar esta línea?';

  @override
  String get chatDeleteOne => '¿Borrar este mensaje?';

  @override
  String get chatRemoveForMe => 'Quitar para mí';

  @override
  String get chatDeleteForMe => 'Borrar para mí';

  @override
  String chatStillHasMany(String name) {
    return '$name aún los tiene';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name aún lo tiene';
  }

  @override
  String get chatDeleteBoth => 'Borrar para los dos';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mensajes borrados para ti';
  }

  @override
  String get chatDeletedOne => 'Borrado para ti';

  @override
  String get chatUndo => 'Deshacer';

  @override
  String get chatStopChoosing => 'Dejar de elegir';

  @override
  String get chatDeleteMessages => 'Borrar mensajes';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Borrar ($countString)';
  }

  @override
  String get chatTyping => 'escribiendo…';

  @override
  String get chatJustTwo => 'Solo ustedes dos';

  @override
  String get chatAudioCall => 'Llamada de voz';

  @override
  String get chatOpenInDuosy => 'Abrir en Duosy';

  @override
  String get chatReplyingSelf => 'Te respondes a ti';

  @override
  String chatReplyingTo(String name) {
    return 'Respondiendo a $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Mensaje para $name';
  }

  @override
  String get chatRecordVoice => 'Grabar un mensaje de voz';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'snap',
      'other': 'foto',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Hiciste captura de algo tuyo: $what',
      'mineTheirs': 'Hiciste captura de algo de $name: $what',
      'theirsOwn': '$name hizo captura de algo suyo: $what',
      'other': '$name hizo captura de algo tuyo: $what',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Grabaste algo tuyo: $what',
      'mineTheirs': 'Grabaste algo de $name: $what',
      'theirsOwn': '$name grabó algo suyo: $what',
      'other': '$name grabó algo tuyo: $what',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Guardaste tu propia foto',
      'mineTheirs': 'Guardaste la foto de $name',
      'theirsOwn': '$name guardó su propia foto',
      'other': '$name guardó tu foto',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Hiciste una captura de pantalla',
      'recording': 'Grabaste la pantalla',
      'saved': 'Guardaste una foto',
      'ttlOff': 'Desactivaste el borrado automático',
      'ttlAskOff': 'Pediste desactivar el borrado automático',
      'other': 'Dejaste el borrado automático como estaba',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name hizo una captura de pantalla',
      'recording': '$name grabó la pantalla',
      'saved': '$name guardó una foto',
      'ttlOff': '$name desactivó el borrado automático',
      'ttlAskOff': '$name pidió desactivar el borrado automático',
      'other': '$name dejó el borrado automático como estaba',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Pusiste el borrado automático: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name puso el borrado automático: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Pediste el borrado automático: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name pidió el borrado automático: $choice';
  }

  @override
  String get chatCallNotConnected => 'La llamada no se conectó';

  @override
  String get chatCallNoAnswer => 'Llamada · Sin respuesta';

  @override
  String get chatCallMissed => 'Llamada perdida';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name rechazó la llamada';
  }

  @override
  String get chatCallYouDeclined => 'Rechazaste la llamada';

  @override
  String chatCallYou(String length) {
    return 'Llamaste · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name llamó · $length';
  }

  @override
  String get chatUpdateApp => 'Actualiza la app para ver esto';

  @override
  String get chatCallAgain => 'Llamar otra vez';

  @override
  String get chatCallBack => 'Devolver la llamada';

  @override
  String get chatView => 'Ver';

  @override
  String get chatTtlChanged => '✓ Cambiado';

  @override
  String chatTtlTheyKept(String name) {
    return '$name lo dejó igual';
  }

  @override
  String get chatTtlYouKept => 'Lo dejaste igual';

  @override
  String chatTtlTheyOff(String name) {
    return '$name lo desactivó';
  }

  @override
  String get chatTtlYouOff => 'Lo desactivaste';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name eligió $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Elegiste $choice';
  }

  @override
  String get chatTtlReplaced => 'Reemplazado';

  @override
  String get chatDecline => 'Rechazar';

  @override
  String get chatAccept => 'Aceptar';

  @override
  String chatWaitingFor(String name) {
    return 'Esperando a $name';
  }

  @override
  String get chatNotChanged => 'Sin cambios';

  @override
  String get chatSnap => 'Snap';

  @override
  String get chatPhoto => 'Foto';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'quedan $countString vistas',
      one: 'queda 1 vista',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Enviando…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString veces',
      two: 'dos veces',
      one: 'una vez',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Entregado';

  @override
  String chatDeliveredOpens(String times) {
    return 'Entregado · se abre $times';
  }

  @override
  String get chatOpened => 'Abierto';

  @override
  String get chatSeenLocked => 'Visto · bloqueado';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Visto $seen/$limit · bloqueado';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Visto $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit vistas · $left';
  }

  @override
  String get chatTapDownload => 'Toca para descargar';

  @override
  String get chatDownloadsOnline => 'Se descargará cuando tengas conexión';

  @override
  String chatLoadingPct(String percent) {
    return 'Cargando… $percent%';
  }

  @override
  String get chatLoading => 'Cargando…';

  @override
  String get chatTapView => 'Toca para ver';

  @override
  String get chatTapViewPhoto => 'Toca para ver la foto';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString fotos no se enviaron · toca para reintentar',
      one: '1 foto no se envió · tócala para reintentar',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'Esperando internet';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Enviando $countString fotos…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Enviando $number de $total…';
  }

  @override
  String get chatRemove => 'Quitar';

  @override
  String get chatStopSending => 'Dejar de enviar';

  @override
  String chatTapRetry(String error) {
    return '$error · Toca para reintentar';
  }

  @override
  String get chatWaiting => 'Esperando…';

  @override
  String chatPreparing(String percent) {
    return 'Preparando… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Enviando… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Voz · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Foto',
      'voice': '🎤 Mensaje de voz',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Mensaje borrado';

  @override
  String get chatSaved => 'Guardado';

  @override
  String get chatSeen => 'Visto';

  @override
  String chatTtlTip(String label) {
    return 'Mensajes que desaparecen: $label';
  }

  @override
  String get chatCancelReply => 'Cancelar respuesta';

  @override
  String get chatSendSnapTip => 'Enviar un snap que desaparece';

  @override
  String callLengthSec(String s) {
    return '$s s';
  }

  @override
  String callLengthMin(String m) {
    return '$m min';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m min $s s';
  }

  @override
  String callLengthHr(String h) {
    return '$h h';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h h $m min';
  }

  @override
  String get chatSaveToPhone => 'Guardar en el teléfono';

  @override
  String get chatKept =>
      'Los mensajes se conservan. Toca para que desaparezcan.';

  @override
  String get chatGoViewed =>
      'Los mensajes desaparecen cuando se ven y se cierra el chat.';

  @override
  String chatGoAfter(String label) {
    return 'Los mensajes desaparecen después de $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Hola, tú 💜';

  @override
  String get chatStarterThinking => 'Pienso en ti 🥰';

  @override
  String get chatStarterDay => '¿Cómo va tu día?';

  @override
  String get chatStarterHeyFriend => '¡Hey, tú! 👋';

  @override
  String get chatStarterGuess => 'Adivina qué pasó 😄';

  @override
  String chatSayHi(String name) {
    return 'Saluda a $name';
  }

  @override
  String get chatOnlyTwo => 'Solo ustedes dos. Nadie más puede ver este chat.';

  @override
  String get chatNewest => 'Mensajes más nuevos';

  @override
  String get snapNoCamera => 'Este teléfono no tiene cámara';

  @override
  String get snapAllowCamera =>
      'Permite la cámara en Ajustes para enviar un snap';

  @override
  String get snapAllowMic =>
      'Permite el micrófono en Ajustes para enviar un snap';

  @override
  String get snapCameraFailed => 'No se pudo iniciar la cámara';

  @override
  String get snapTapStart => 'Toca para empezar, toca otra vez para parar';

  @override
  String get commonOpenSettings => 'Abrir Ajustes';

  @override
  String get commonClose => 'Cerrar';

  @override
  String snapSeconds(String seconds) {
    return 'Snap de $seconds s';
  }

  @override
  String get snapStop => 'Dejar de grabar';

  @override
  String get snapStart => 'Empezar a grabar';

  @override
  String get snapSwitch => 'Cambiar de cámara';

  @override
  String get snapTapStop => 'Toca para parar';

  @override
  String snapTapRecord(String seconds) {
    return 'Toca para grabar, hasta $seconds segundos';
  }

  @override
  String get photoCamera => 'Cámara';

  @override
  String get photoGallery => 'Galería';

  @override
  String get photoStaysHint =>
      'Se queda en el chat como cualquier otro mensaje.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name puede abrirla $times y luego se bloquea. No puede guardarla, y sabrás si hace una captura.';
  }

  @override
  String get photoNoLimit => 'Sin límite';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'veces',
      one: 'vez',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'Ver $times';
  }

  @override
  String get photoSend => 'Enviar foto';

  @override
  String get snapSendTitle => 'Enviar un snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name puede verlo $times y luego desaparece. No puede guardarlo, y sabrás si hace una captura.';
  }

  @override
  String get snapSend => 'Enviar snap';

  @override
  String get snapOpenFailed => 'No se pudo abrir. Inténtalo de nuevo.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap de $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Foto de $name';
  }

  @override
  String get snapLast => 'Última vez, y luego desaparece';

  @override
  String get photoLast => 'Última vista, y luego se bloquea 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $countString vistas después de esta',
      one: 'Queda 1 vista después de esta',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · toca para cerrar';
  }

  @override
  String get voiceCancel => 'Cancelar grabación';

  @override
  String get voiceSend => 'Enviar mensaje de voz';

  @override
  String get voiceFailed => 'No se pudo reproducir ese mensaje de voz';

  @override
  String get voicePause => 'Pausar';

  @override
  String get voicePlay => 'Reproducir mensaje de voz';

  @override
  String voiceSpeed(String speed) {
    return 'Velocidad $speed';
  }

  @override
  String get cameraOffTitle => 'La cámara está desactivada para Duosy';

  @override
  String get cameraOffBody =>
      'Activa la cámara para Duosy en Ajustes para tomar una foto.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name reaccionó con $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name también reaccionó con $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'Quitar la reacción $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'Reaccionar con $emoji';
  }

  @override
  String get replyLove => 'Me encanta 😍';

  @override
  String get replyMissFriend => 'Te extraño 🤗';

  @override
  String get replyMissCouple => 'Te extraño 💕';

  @override
  String get replyHaha => 'Jajaja 😂';

  @override
  String get replyCallMe => '¿Me llamas? 📞';

  @override
  String get replyAww => 'Ay, qué lindo 🥺';

  @override
  String get replySame => '¡Yo también! ✨';

  @override
  String get sendQueued =>
      'Sin conexión. Se enviará solo cuando vuelvas a tenerla 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Enviado a $name $emoji';
  }

  @override
  String get replyFromSecret => 'De alguien que te admira en secreto 🕵️';

  @override
  String replyFrom(String name) {
    return 'De $name';
  }

  @override
  String get replyNothing => 'Nada todavía';

  @override
  String get replyNothingHint =>
      'Cuando te envíe algo, aparecerá aquí y en tu widget.';

  @override
  String get replyQuick => 'Respuesta rápida';

  @override
  String get replyHeart => 'Enviar un corazón';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Besties',
      'Love': 'Amor',
      'Fun': 'Diversión',
      'Cozy': 'Acogedor',
      'other': 'De temporada',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Otra foto';

  @override
  String get sendAnotherHint => 'Los stickers y tu texto se quedan.';

  @override
  String get sendLocationBuild =>
      'La ubicación no está lista en esta versión — detén la app y ejecútala de nuevo.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'No se pudo abrir la cámara o la ubicación ($error).';
  }

  @override
  String get sendLocationNotFound =>
      'No se encontró tu ubicación. Inténtalo de nuevo.';

  @override
  String get sendAnonymous =>
      'Enviado en secreto 🕵️ Revélalo desde Recuerdos cuando quieras';

  @override
  String sendDone(String name, String emoji) {
    return 'Enviado al widget de $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hoy ya enviaste $countString';
  }

  @override
  String sendLimitAd(String number) {
    return 'Envíos sin límite con Duosy Plus — para los dos. O mira un anuncio corto y gana +$number hoy.';
  }

  @override
  String get sendLimitTomorrow =>
      'Envíos sin límite con Duosy Plus — para los dos. O envía más mañana.';

  @override
  String sendWatchAd(String number) {
    return 'Ver un anuncio por +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number envíos más para hoy';
  }

  @override
  String get sendSaveMemories => 'Guardar también en Recuerdos';

  @override
  String get sendSecret => 'Enviar en secreto 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name no sabrá que eres tú hasta que lo reveles';
  }

  @override
  String sendToWidget(String name) {
    return 'Enviar al widget de $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Hoy quedan $left de $total';
  }

  @override
  String get sendNote => 'Nota';

  @override
  String get sendDoodle => 'Dibujo';

  @override
  String get sendLocation => 'Ubicación';

  @override
  String get sendPhotoHint =>
      'Pellizca para cambiar el tamaño, arrastra para mover, toca dos veces para ajustar o llenar';

  @override
  String get sendStickerHint =>
      'Arrastra los stickers para moverlos, pellizca para cambiar el tamaño, mantén pulsado para quitarlos';

  @override
  String get sendShareMoment => 'Comparte un momento';

  @override
  String get sendRotate => 'Girar';

  @override
  String get sendAddSticker => 'Añadir sticker';

  @override
  String get sendOtherPhoto => 'Elegir otra foto';

  @override
  String get sendPenSize => 'Grosor del lápiz';

  @override
  String get sendEraser => 'Borrador';

  @override
  String get sendDrawOver => 'Dibujar sobre una foto';

  @override
  String get sendRemovePhoto => 'Quitar foto';

  @override
  String get sendWhere => 'Muestra dónde estás';

  @override
  String get sendWhereHint =>
      'Toma una foto y le pondremos tu lugar y la hora.';

  @override
  String get sendOpenCamera => 'Abrir cámara';

  @override
  String get sendUpdateLocation => 'Actualizar ubicación';

  @override
  String get sendRetake => 'Repetir foto';

  @override
  String get sendFinding => 'Buscando tu ubicación…';

  @override
  String get sendNoLocation => 'Ubicación no disponible';

  @override
  String get sendHere => 'Aquí y ahora';

  @override
  String get sendPenColour => 'Color del lápiz';

  @override
  String get sendCaption => 'Añade un texto';

  @override
  String get sendWriteSweet => 'Escribe algo bonito…';

  @override
  String sendBackground(String name) {
    return 'Fondo $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Redondeada',
      'serif': 'Serif',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Recuerdos';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Foto',
      'note': 'Nota',
      'doodle': 'Dibujo',
      'location': 'Ubicación',
      'other': 'Recuerdo',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Jajaja me encanta 😂';

  @override
  String get memStart => 'Su álbum empieza aquí';

  @override
  String get memStartBody => 'Todo lo que se envían se guarda aquí, mes a mes.';

  @override
  String get memSend => 'Enviar algo';

  @override
  String get memAdmirer => 'Alguien que te admira 🕵️';

  @override
  String get commonShare => 'Compartir';

  @override
  String get memTakeBack => 'Retirar';

  @override
  String get memTakeBackTitle => '¿Retirar esto?';

  @override
  String memTakeBackBody(String name) {
    return 'Desaparece para los dos, y del widget de $name.';
  }

  @override
  String get memTakenBack => 'Retirado';

  @override
  String get memNotFound => 'No encontrado';

  @override
  String get memYouRevealed => 'Revelaste que eras tú 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Quien te admiraba en secreto era $name 💘';
  }

  @override
  String get memGuess => 'De alguien que te admira en secreto… ¿adivinas? 👀';

  @override
  String get memSentSecret => 'Enviado en secreto · Revela que eras tú';

  @override
  String get memRevealTitle => '¿Revelar que eras tú?';

  @override
  String memRevealBody(String name) {
    return '$name sabrá que esto era tuyo.';
  }

  @override
  String get memReveal => 'Revelar';

  @override
  String get memRevealed => '¡Revelado! 💘';

  @override
  String get calTitle => 'Nuestro calendario';

  @override
  String get commonAdd => 'Añadir';

  @override
  String get calComingUp => 'Próximamente';

  @override
  String get calTodayBang => '¡Hoy!';

  @override
  String get calNothing => 'Sin planes';

  @override
  String get calNothingHint => 'Toca para planear algo juntos 💫';

  @override
  String get calPlanSomething => 'Planear algo';

  @override
  String get calPrevMonth => 'Mes anterior';

  @override
  String get calNextMonth => 'Mes siguiente';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString eventos',
      one: '1 evento',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time para $name';
  }

  @override
  String get calDeleteTitle => '¿Borrarlo?';

  @override
  String calDeleteBody(String title) {
    return '“$title” se quitará para los dos.';
  }

  @override
  String calUntilIn(String date) {
    return 'hasta el $date';
  }

  @override
  String get calAllDay => 'Todo el día';

  @override
  String get calAllDayIn => 'todo el día';

  @override
  String get calEveryYearIn => 'cada año';

  @override
  String get calOnlineIn => 'en línea';

  @override
  String get calInPersonIn => 'en persona';

  @override
  String calDaysShort(String days) {
    return '$days d';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Borrar $title';
  }

  @override
  String get unitMin => 'min';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'horas',
      one: 'hora',
    );
    return '$_temp0';
  }

  @override
  String unitDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String unitWeeks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'semanas',
      one: 'semana',
    );
    return '$_temp0';
  }

  @override
  String spanMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String spanHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString horas',
      one: '1 hora',
    );
    return '$_temp0';
  }

  @override
  String spanWeeks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'A la hora';

  @override
  String get remindOnDay => 'El mismo día';

  @override
  String get remindAtTimeIn => 'a la hora';

  @override
  String get remindOnDayIn => 'el mismo día';

  @override
  String remindBefore(String span) {
    return '$span antes';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días antes a las $time',
      one: 'El día antes a las $time',
    );
    return '$_temp0';
  }

  @override
  String remindDayAtIn(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días antes a las $time',
      one: 'el día antes a las $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when a las $clock';
  }

  @override
  String get remindTitle => 'Avísanos antes';

  @override
  String remindNow(String when, String again) {
    return 'Ahora: $when, y otra vez $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Los dos reciben una notificación, y otra vez $again.';
  }

  @override
  String get remindCustom => 'Personalizado';

  @override
  String remindWholeDays(String when) {
    return 'Los avisos de todo el día van en días enteros: $when';
  }

  @override
  String get calPickEmoji => 'Elige un emoji';

  @override
  String get calPickEmojiHint => 'Se ve en el calendario y en la cuenta atrás';

  @override
  String get calPlanWhat => '¿Cuál es el plan?';

  @override
  String get calChangeEmoji => 'Cambiar el emoji';

  @override
  String get calPlaceOnline => 'Enlace o app de la llamada (opcional)';

  @override
  String get calPlace => 'Dónde (opcional)';

  @override
  String get calSetNotes => 'Notas';

  @override
  String get calSetYearly => 'Cada año';

  @override
  String get calSetCountdown => 'Cuenta atrás';

  @override
  String get calMoreDate => 'Notas, repetir, cuenta atrás';

  @override
  String get calMoreAll => 'Lugar, notas, repetir, cuenta atrás';

  @override
  String get calNameFirst => 'Primero ponle un nombre';

  @override
  String get calHintDate => 'Cena en Luigi’s';

  @override
  String get calHintTrip => 'Viaje a París';

  @override
  String get calHintCall => 'Llamada larga';

  @override
  String get calHintBirthday => 'Cumpleaños de Sam';

  @override
  String get calHintOther => '¿Qué pasa ese día?';

  @override
  String get calAddOurs => 'Añadir a nuestro calendario';

  @override
  String get commonEdit => 'Editar';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Planear una salida',
      'other': 'Planear una cita',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Añadir al calendario';

  @override
  String get calPassed => 'Esto ya pasó. Toca para cambiarlo.';

  @override
  String calTheirsNote(String theirs) {
    return 'Allá son las $theirs. Los avisos les llegan a los dos a la vez.';
  }

  @override
  String get calInPerson => 'En persona';

  @override
  String get calOnline => 'En línea';

  @override
  String get calRemindUs => 'Avísanos';

  @override
  String get calAlarm => 'Sonar como alarma';

  @override
  String get calAlarmHint => 'Los dos teléfonos suenan hasta que se detenga';

  @override
  String calRings(String when) {
    return 'Sus teléfonos suenan $when, incluso sin internet.';
  }

  @override
  String calNotified(String when) {
    return 'Los dos reciben una notificación $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Los dos reciben una notificación $when, y otra vez $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'Ese día a las $clock también se abre en las dos pantallas, sin sonido.';
  }

  @override
  String get calOpensTime =>
      'A su hora también se abre en las dos pantallas, sin sonido.';

  @override
  String get calMore => 'Más opciones';

  @override
  String get calRepeats => 'Se repite cada año';

  @override
  String get calRepeatsHint => 'Cumpleaños, aniversarios';

  @override
  String get calShowCountdown => 'Mostrar como cuenta atrás';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'El plan gratis incluye $countString cuentas atrás',
      one: 'El plan gratis incluye 1 cuenta atrás',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'Grande en Inicio y en el widget de cuenta atrás';

  @override
  String get calNotesHint => 'Notas (opcional)';

  @override
  String get remindTooClose =>
      'Está muy cerca: el aviso les llegará a los dos ese mismo día';

  @override
  String get remindPassed => 'Esto ya pasó';

  @override
  String get remindHelpOn => 'Avisarnos el día';

  @override
  String get remindHelpAt => 'Avisarnos a las';

  @override
  String get remindErrBefore => 'Elige una hora antes del evento';

  @override
  String get remindErrMax => 'Elige algo hasta 60 días antes';

  @override
  String get remindErrPassed => 'Esa hora ya pasó';

  @override
  String get remindErrMidnight => 'Elige una hora después de medianoche';

  @override
  String get remindAskDays => '¿Cuántos días antes les avisamos a los dos?';

  @override
  String get remindAskLong => '¿Cuánto tiempo antes les avisamos a los dos?';

  @override
  String get remindLongHint => 'Cuánto tiempo antes';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'minutos',
      'hours': 'horas',
      'other': 'días',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Elige algo hasta 60 días';

  @override
  String get remindOrDay => 'O elige un día y una hora';

  @override
  String get remindOrDate => 'O elige fecha y hora';

  @override
  String get commonSet => 'Listo';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Cita',
      'hangout': 'Salida',
      'meetup': 'Encuentro',
      'trip': 'Viaje',
      'call': 'Llamada',
      'birthday': 'Cumpleaños',
      'anniversary': 'Aniversario',
      'other': 'Otro',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => '¿Cuándo es?';

  @override
  String get whenTime => 'A una hora';

  @override
  String get whenDays => 'Varios días';

  @override
  String whenFrom(String date) {
    return 'Desde el $date';
  }

  @override
  String whenUntil(String date) {
    return 'Hasta el $date';
  }

  @override
  String get whenHour => 'Hora';

  @override
  String get whenMinute => 'Minuto';

  @override
  String get opensReady => 'Lista para abrir';

  @override
  String opensWhen(String when) {
    return 'Se abre $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Se abre para $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'en $minutes min';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en $countString días',
      one: 'en 1 día',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'hoy a las $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'mañana a las $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day a las $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time allá';
  }

  @override
  String get photoAdd => 'Añadir una foto';

  @override
  String get photoChange => 'Cambiar foto';

  @override
  String get capsuleFailed => 'No se pudo abrir. Inténtalo más tarde.';

  @override
  String get lettersTitle => 'Cartas del futuro';

  @override
  String get lettersEmpty => 'Escribe al futuro';

  @override
  String lettersEmptyBody(String name) {
    return 'Sella una carta, una foto o una promesa para $name. Se abre el día que elijas: un aniversario, un viaje o un martes cualquiera.';
  }

  @override
  String get lettersWrite => 'Escribir una carta';

  @override
  String lettersForYou(String name) {
    return 'Para ti, de $name';
  }

  @override
  String letterFrom(String name) {
    return 'Una carta de $name';
  }

  @override
  String letterFor(String name) {
    return 'Una carta para $name';
  }

  @override
  String letterOpened(String date) {
    return 'Abierta el $date';
  }

  @override
  String get lettersByYou => 'Escritas por ti';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name la leyó el $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Entregada — esperando a que $name la abra';
  }

  @override
  String get letterTitleMiss => 'Ábrela cuando me extrañes';

  @override
  String get letterTitleSad => 'Ábrela cuando te sientas triste';

  @override
  String get letterTitleSleep => 'Ábrela cuando no puedas dormir';

  @override
  String get letterTitleFriends => 'Ábrela en nuestro amigoversario';

  @override
  String get letterTitleCouple => 'Ábrela en nuestro aniversario';

  @override
  String get letterTitleLaugh => 'Ábrela cuando necesites reír';

  @override
  String get letterTitleBirthday => 'Ábrela en tu cumpleaños';

  @override
  String get letterTomorrow => 'Mañana';

  @override
  String get letterInWeek => 'En una semana';

  @override
  String get letterInMonth => 'En un mes';

  @override
  String get letterInYear => 'En un año';

  @override
  String get letterOurFriends => 'Nuestro amigoversario 👯';

  @override
  String get letterOurCouple => 'Nuestro aniversario 💞';

  @override
  String get letterWhenHelp => '¿Cuándo debe abrirse?';

  @override
  String get letterFuture => 'Elige un momento del futuro';

  @override
  String get letterChoose => 'Elige cuándo se abre';

  @override
  String letterSealed(String emoji, String when) {
    return 'Sellada $emoji se abre $when';
  }

  @override
  String get letterEnvelope => 'En el sobre';

  @override
  String get letterYours => 'Tu carta';

  @override
  String letterDear(String name) {
    return 'Para $name:';
  }

  @override
  String get letterPhoto => 'Guarda una foto dentro';

  @override
  String get letterWhen => '¿Cuándo se abre?';

  @override
  String get letterPickDate => 'Elige una fecha';

  @override
  String get letterSeal => 'Sellar la carta';

  @override
  String letterSealHint(String name) {
    return '$name verá el sobre, pero no lo que hay dentro, hasta que se abra.';
  }

  @override
  String get letterTitle => 'Carta';

  @override
  String get letterGone => 'Esta carta ya no está';

  @override
  String get letterGoneBody =>
      'La borraron, así que aquí no hay nada que abrir.';

  @override
  String get letterMe => 'Yo';

  @override
  String letterYoursFor(String name) {
    return 'Tu carta para $name';
  }

  @override
  String get letterDelete => 'Borrar carta';

  @override
  String get letterDeleteTitle => '¿Borrar esta carta?';

  @override
  String letterDeleteBody(String name) {
    return '$name no la recibirá.';
  }

  @override
  String get letterYou => 'ti';

  @override
  String get letterShare => 'Compartir esta carta';

  @override
  String get letterNoPeek => '¡Sin espiar! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n d';
  }

  @override
  String letterLeftHours(String n) {
    return '$n h';
  }

  @override
  String letterLeftMin(String n) {
    return '$n min';
  }

  @override
  String letterSealedUntil(String date) {
    return 'Sellada hasta el $date';
  }

  @override
  String letterToGo(String left) {
    return 'Faltan $left';
  }

  @override
  String letterWritten(String date) {
    return 'Escrita el $date';
  }

  @override
  String get letterOpen => 'Abrir la carta';

  @override
  String letterShareText(String emoji, String url) {
    return 'Una carta que esperó su día $emoji\nDuosy es una app para parejas y mejores amigos: escribe una carta ahora y se abrirá el día que elijas. Pruébala con tu persona: $url';
  }

  @override
  String get letterSharePicture => 'Esta es la imagen que se verá';

  @override
  String get plusBanner =>
      'Envíos sin límite y más con Duosy Plus — para los dos ✨';

  @override
  String get todoNewList => 'Lista nueva';

  @override
  String get todoEditList => 'Editar lista';

  @override
  String get todoNewListHint =>
      'La compra, el viaje, la casa… una lista para cada cosa';

  @override
  String get todoEditListHint => 'Cámbiale el nombre o elige otro emoji';

  @override
  String get todoListExample => 'La compra, el viaje…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Guardar lista';

  @override
  String get todoDeleteList => 'Borrar lista';

  @override
  String commonDeleteNamed(String title) {
    return '¿Borrar “$title”?';
  }

  @override
  String get todoDeleteListBody =>
      'También se borran sus tareas, para los dos.';

  @override
  String get todoTitle => 'Nuestras tareas';

  @override
  String get todoNewTask => 'Tarea nueva';

  @override
  String get todoEditTask => 'Editar tarea';

  @override
  String get todoForWho => 'Para ti, para tu persona o para los dos';

  @override
  String get todoShowAll => 'Mostrar todo';

  @override
  String get todoShowMine => 'Mostrar solo lo mío';

  @override
  String get commonAll => 'Todo';

  @override
  String get todoToDo => 'Por hacer';

  @override
  String todoForYou(String num) {
    return '$num para ti';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num con retraso';
  }

  @override
  String get todoAllDone => '¡Todo hecho!';

  @override
  String todoLeft(String num) {
    return '$num por hacer';
  }

  @override
  String get todoTeamwork => 'No queda nada aquí. Gran trabajo en equipo 💜';

  @override
  String get todoJustYours => 'Solo tus tareas';

  @override
  String get todoTogether => 'Márquenlas juntos';

  @override
  String get todoNoneYou => '¡Nada para ti!';

  @override
  String get todoNone => '¡Nada que hacer!';

  @override
  String get todoNoneBody =>
      'Añade una tarea para ti, para tu persona o para los dos.';

  @override
  String get todoBoth => 'Los dos';

  @override
  String get todoFirst => 'Añade tu primera tarea';

  @override
  String get commonAllDoneHere => 'Aquí todo está hecho';

  @override
  String get todoTicked => 'Todo en esta lista está marcado';

  @override
  String todoDoneCount(String num) {
    return 'Hechas ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Con retraso · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Lo hizo $name';
  }

  @override
  String get todoMarkUndone => 'Marcar como pendiente';

  @override
  String get todoMarkDone => 'Marcar como hecha';

  @override
  String get todoAdd => 'Añadir una tarea';

  @override
  String get todoWeekend => 'Este fin de semana';

  @override
  String get todoWhat => '¿Qué hay que hacer?';

  @override
  String get todoList => 'Lista';

  @override
  String get todoWho => '¿Quién se encarga?';

  @override
  String get commonWhen => '¿Cuándo?';

  @override
  String get todoNoDate => 'Sin fecha';

  @override
  String get todoAddTask => 'Añadir tarea';

  @override
  String get todoDeleteTask => 'Borrar tarea';

  @override
  String get wishTitle => 'Lista de deseos';

  @override
  String get wishTogether => 'Juntos';

  @override
  String get wishGifts => 'Regalos';

  @override
  String get wishIdeas => 'Ideas por probar';

  @override
  String get wishNothing => 'Aún no hay nada';

  @override
  String get wishAddBelow => 'Añade uno con el botón de abajo';

  @override
  String get wishAllDone => 'Hicieron juntos todo lo de esta lista';

  @override
  String wishTheirs(String name) {
    return 'Deseos de $name';
  }

  @override
  String get wishHint => 'Deja una pista de que esta lista existe 😉';

  @override
  String get wishYours => 'Tus deseos';

  @override
  String get wishAddLove => 'Añade cosas que te encantaría recibir';

  @override
  String wishOnlyYou(String name) {
    return 'Solo tú puedes editarlos. $name ve la lista.';
  }

  @override
  String get wishDreamsDone => '¡Todos los sueños cumplidos!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ideas por probar',
      one: '1 idea por probar',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Elijan una y háganla realidad 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '$num hechas juntos hasta ahora $emoji';
  }

  @override
  String get wishSecretTitle => 'Lista secreta de regalos 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name puede marcar un regalo en secreto con “Yo me encargo”. Nunca verás cuáles.';
  }

  @override
  String get wishDream => 'Sueñen cosas por hacer';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Restaurantes por probar, lugares a donde ir, ideas de salidas, experiencias. Añádanlas aquí y márquenlas juntos.',
      'other': 'Restaurantes por probar, lugares a donde ir, ideas de citas, experiencias. Añádanlas aquí y márquenlas juntos.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Añadir un deseo';

  @override
  String get wishOrStart => 'O empieza con…';

  @override
  String wishDoneTogether(String num) {
    return 'Hechos juntos ($num)';
  }

  @override
  String get wishClaimed => 'Tú te encargas de esto 🤫';

  @override
  String get wishClaim => 'Yo me encargo';

  @override
  String get wishGot => 'Ya lo tengo 🎉';

  @override
  String get wishDone => 'Hecho ✓';

  @override
  String get wishIGot => 'Ya lo tengo';

  @override
  String get wishWeDid => '¡Lo hicimos!';

  @override
  String get commonOpenLink => 'Abrir enlace';

  @override
  String get wishAddGift => 'Añadir un regalo que deseas';

  @override
  String get wishDeleteTitle => '¿Borrar este deseo?';

  @override
  String get commonRemovedBoth => 'Se quita para los dos.';

  @override
  String get wishNewGift => 'Nuevo regalo deseado';

  @override
  String get wishNew => 'Nuevo deseo';

  @override
  String get wishGiftIdea => 'Idea de regalo';

  @override
  String get wishEdit => 'Editar deseo';

  @override
  String get wishKind => '¿De qué tipo?';

  @override
  String get wishGiftForMe => 'Regalo para mí';

  @override
  String get wishOnlyYouTitle => 'Solo tú puedes editarlo';

  @override
  String wishCanSay(String name) {
    return '$name puede decir en secreto “Yo me encargo”.';
  }

  @override
  String get wishWhatGift => '¿Qué te encantaría recibir?';

  @override
  String get wishWhichRestaurant => '¿Qué restaurante?';

  @override
  String get wishWhereTo => '¿A dónde?';

  @override
  String get wishWhatIsIt => '¿Qué es?';

  @override
  String get wishNotes => 'Notas (talla, color, por qué…)';

  @override
  String get wishLink => 'Enlace (opcional)';

  @override
  String get wishPrice => 'Precio (opcional)';

  @override
  String get wishAddTo => 'Añadir a la lista de deseos';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '¿Qué tipo de salida?',
      'other': '¿Qué tipo de cita?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Elige una idea o planea la tuya';

  @override
  String get dateGoalHangout => 'Su meta de salidas';

  @override
  String get dateGoalDate => 'Su meta de citas';

  @override
  String get dateOftenHangout => '¿Cada cuánto quieren verse?';

  @override
  String get dateOftenDate => '¿Cada cuánto quieren una noche de cita?';

  @override
  String get datePerWeek => 'Por semana';

  @override
  String get datePerMonth => 'Por mes';

  @override
  String get dateFewer => 'Menos';

  @override
  String get dateMore => 'Más';

  @override
  String get dateSaveGoal => 'Guardar meta';

  @override
  String get dateRemoveGoal => 'Quitar meta';

  @override
  String get dateHangouts => 'Salidas';

  @override
  String get dateNight => 'Noche de cita';

  @override
  String get dateThisMonth => 'este mes';

  @override
  String get dateHangoutsIn => 'salidas';

  @override
  String get dateDatesIn => 'citas';

  @override
  String get dateSoFar => 'citas hasta ahora';

  @override
  String get dateAvg => 'nota media';

  @override
  String get dateHow => '¿Qué tal estuvo?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Valoren su salida, solo para ustedes dos',
      'other': 'Valoren su cita, solo para ustedes dos',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Calendario';

  @override
  String get dateOurHangouts => 'Nuestras salidas';

  @override
  String get dateOurDates => 'Nuestras citas';

  @override
  String get datePlanHangout => 'Planear una salida';

  @override
  String get datePlanDate => 'Planear una cita';

  @override
  String get dateSetHangout => 'Poner una meta de salidas';

  @override
  String get dateSetDate => 'Poner una meta de citas';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout':
          'Por ejemplo, una salida por semana. Llevaremos la cuenta juntos.',
      'other': 'Por ejemplo, una cita por semana. Llevaremos la cuenta juntos.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Poner meta';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '¡Meta cumplida este mes! $emoji',
      'other': '¡Meta cumplida esta semana! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$n más en plan este mes',
      'other': '$n más en plan esta semana',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Faltan $n este mes',
      'other': 'Faltan $n esta semana',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n meses seguidos',
      'other': '🔥 $n semanas seguidas',
    });
    return '$_temp0';
  }

  @override
  String dateGoalLabel(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString salidas al mes',
      one: '1 salida al mes',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString salidas por semana',
      one: '1 salida por semana',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString citas al mes',
      one: '1 cita al mes',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString citas por semana',
      one: '1 cita por semana',
    );
    String _temp4 = intl.Intl.selectLogic(kind, {
      'hangoutMonth': '$_temp0',
      'hangoutWeek': '$_temp1',
      'dateMonth': '$_temp2',
      'other': '$_temp3',
    });
    return '$_temp4';
  }

  @override
  String dateHearts(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString corazones',
      one: '1 corazón',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Parece que estuvo genial $emoji';
  }

  @override
  String get dateNoted => '¡Gracias! Anotado para la próxima';

  @override
  String get dateNoneHangout => 'Aún no hay salidas planeadas';

  @override
  String get dateNoneDate => 'Aún no hay citas planeadas';

  @override
  String get datePutIn => 'Elige una idea y ponla en el calendario 💫';

  @override
  String get dateFromWish => 'De su lista de deseos';

  @override
  String get dateIdeas => 'Ideas';

  @override
  String get dateOwn => 'Mi propia idea';

  @override
  String get surTitle => 'Sorpréndeme';

  @override
  String surFor(String name) {
    return 'Sorprende a $name';
  }

  @override
  String get surForYou => 'Para ti';

  @override
  String get surUnwrapped => 'Abierta';

  @override
  String get surSent => 'Enviadas por ti';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name la abrió $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Entregada el $date';
  }

  @override
  String surArrives(String when) {
    return 'Llega como sorpresa $when';
  }

  @override
  String get surCallOffTitle => '¿Cancelar esta sorpresa?';

  @override
  String surCallOffBody(String name) {
    return 'No llegará. $name nunca supo que venía.';
  }

  @override
  String get surCallOff => 'Cancelarla';

  @override
  String get surCalledOff => 'Cancelada';

  @override
  String surSentYou(String name) {
    return '¡$name te envió una sorpresa!';
  }

  @override
  String get surTap => 'Toca para abrirla';

  @override
  String surFrom(String name, String emoji) {
    return 'De $name $emoji';
  }

  @override
  String get surHeartBack => 'Devolver un corazón';

  @override
  String get surScheduled => 'Programada 🤫 No se lo espera';

  @override
  String get surSentToast => 'Sorpresa enviada 🎁';

  @override
  String surNoteFor(String name) {
    return 'Una nota secreta para $name…';
  }

  @override
  String get surPickPhoto => 'Elige una foto';

  @override
  String get surMessage => 'Añade un mensaje (opcional)';

  @override
  String get surCompliment => 'Escribe un cumplido';

  @override
  String get surOrPick => 'O elige uno';

  @override
  String get surNow => 'Ahora mismo';

  @override
  String get surThem => 'Por sorpresa';

  @override
  String surRandom(String name) {
    return 'Llega en un momento al azar de las próximas 24 horas. $name no sabrá cuándo.';
  }

  @override
  String surStraight(String name) {
    return '$name la recibe al instante.';
  }

  @override
  String get surSchedule => 'Programar la sorpresa';

  @override
  String get surSend => 'Enviar la sorpresa';

  @override
  String get timeFriends => 'La historia de nuestra amistad';

  @override
  String get timeLove => 'Nuestra historia de amor';

  @override
  String get timeFriendsHint =>
      'Añadan los momentos que importan: el día que se conocieron, el primer viaje, las noches que aún les dan risa. Los dos pueden añadir y editar.';

  @override
  String get timeLoveHint =>
      'Añadan los momentos que importan: la primera conversación, la primera cita, los viajes, el día que todo cambió. Los dos pueden añadir y editar.';

  @override
  String get timeAdd => 'Añadir un momento';

  @override
  String get timeDelete => '¿Borrar este momento?';

  @override
  String get commonGoneBoth => 'Desaparece para los dos.';

  @override
  String get timeEdit => 'Editar momento';

  @override
  String get timeNew => 'Momento nuevo';

  @override
  String get timeWhat => '¿Qué pasó?';

  @override
  String get timeStory => 'La historia (opcional)';

  @override
  String get timeAddOurs => 'Añadir a nuestra historia';

  @override
  String get timeTapDate => 'Toca para cambiar la fecha';

  @override
  String get togTitle => 'Juntos';

  @override
  String get togQuestion => 'Pregunta del día';

  @override
  String get togNewEvery => 'Una pregunta nueva cada mañana';

  @override
  String get togRevealedAnswers => 'Reveladas — mira las dos respuestas';

  @override
  String commonWaitingFor(String name) {
    return 'Esperando a $name';
  }

  @override
  String get togKnowMe => '¿Cuánto me conoces?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString juegos te esperan',
      one: '1 juego te espera',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Responde sobre ti y $name adivina';
  }

  @override
  String get togAdmirer => 'Admirador secreto';

  @override
  String togAdmirerBody(String name) {
    return 'Envía a $name una nota o foto anónima y revela después que eras tú';
  }

  @override
  String get togPast => 'Preguntas anteriores';

  @override
  String get commonSeeAll => 'Ver todo';

  @override
  String get togChat => 'Chat';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos de $name',
      one: '1 mensaje nuevo de $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Mensajes, fotos y notas de voz, solo para ustedes dos';

  @override
  String get togNightRitual => 'Ritual de buenas noches';

  @override
  String get togBothSaid => 'Los dos se dieron las buenas noches 💫';

  @override
  String togSaidTurn(String name) {
    return '$name dio las buenas noches. ¡Te toca!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Mensajes de buenas noches, mejores momentos y un abrazo',
      'other': 'Mensajes de buenas noches, mejores momentos y un beso',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 razones por las que te amo';

  @override
  String get reasonsSpecial => '100 razones por las que eres especial';

  @override
  String togNewReason(String name) {
    return '¡Te espera una nueva razón de $name!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num de 100 de $name · se abre una cada día';
  }

  @override
  String get togLetters => 'Cartas del futuro';

  @override
  String get togLetterOpened => '¡Se acaba de abrir una carta para ti!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cartas selladas te esperan',
      one: '1 carta sellada te espera',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Escribe algo que $name pueda abrir más adelante';
  }

  @override
  String get togToUnwrap => '¡Tienes una sorpresa por abrir!';

  @override
  String get togSurBody => 'Notas secretas, fotos, cumplidos y regalos';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Primer chat, primer viaje, cada gran momento',
      'other': 'Primer chat, primera cita, cada gran momento',
    });
    return '$_temp0';
  }

  @override
  String togMoments(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString momentos hasta ahora',
      one: '1 momento hasta ahora',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Altar de la amistad';

  @override
  String get shrineLove => 'Altar del amor';

  @override
  String togShrineBuilt(String name) {
    return '$name creó un altar para ti ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Un rinconcito dedicado a $name';
  }

  @override
  String get alwaysTitle => 'Siempre conmigo';

  @override
  String get togCalendar => 'Nuestro calendario';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Salidas, viajes, cumpleaños y cuentas atrás',
      'other': 'Citas, viajes, cumpleaños y cuentas atrás',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'hoy';

  @override
  String get lowTomorrow => 'mañana';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en $countString días',
      one: 'en 1 día',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n este mes',
      'other': '$goal · $n esta semana',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Sigue: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Planea una salida con $name, en persona o en línea',
      'other': 'Planea una cita con $name, en persona o en línea',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'Listas compartidas para tareas, viajes y planes';

  @override
  String togOpen(String num) {
    return '$num pendientes';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num pendientes · $num2 para ti';
  }

  @override
  String get insightsTitle => 'Nuestros datos';

  @override
  String get togInsightsBody => 'Logros, ánimos y quién hace qué';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Regalos, restaurantes, viajes e ideas de salidas',
      'other': 'Regalos, restaurantes, viajes e ideas de citas',
    });
    return '$_temp0';
  }

  @override
  String togWishes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString deseos por cumplir',
      one: '1 deseo por cumplir',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Su planta';

  @override
  String togStreak(String num, String num2) {
    return '🔥 Racha de $num días · récord $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos',
      one: '1 mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'De $name';
  }

  @override
  String get togReadLetter => 'Lee tu carta';

  @override
  String togLetterFrom(String name) {
    return 'Se acaba de abrir una de $name';
  }

  @override
  String get togUnwrap => 'Abre tu sorpresa';

  @override
  String get togIsToday => 'Es hoy';

  @override
  String get togYourTurn => 'Te toca jugar';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString juegos con $name te esperan',
      one: '1 juego con $name te espera',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Responde la pregunta de hoy';

  @override
  String get togNightBack => 'Devuelve las buenas noches';

  @override
  String togAlready(String name) {
    return '$name ya lo hizo';
  }

  @override
  String get togOpenReason => 'Abre la razón de hoy';

  @override
  String togNewOne(String name) {
    return 'Una nueva de $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tareas para ti',
      one: '1 tarea para ti',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'En su lista compartida';

  @override
  String togSayMiss(String name) {
    return 'Di cuánto extrañas a $name';
  }

  @override
  String get togSecond => 'Se hace en un segundo';

  @override
  String get togForToday => 'Para hoy';

  @override
  String get togPlay => 'Jugar';

  @override
  String get togLove => 'Amor';

  @override
  String get togPlan => 'Planes';

  @override
  String get togBothPick => 'Los dos eligen cuánto y luego se revela';

  @override
  String get togWhoMore => 'Revelado — mira quién extraña más a quién';

  @override
  String togWaitDots(String name) {
    return 'Esperando a $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name ya respondió. ¡Te toca!';
  }

  @override
  String get togHowMiss => '¿Cuánto me extrañas?';

  @override
  String get togCollect => 'Las preguntas respondidas se guardarán aquí.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $countString días',
      one: 'Racha de 1 día',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Empiecen una racha';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Récord $best · quedan $countString protectores',
      one: 'Récord $best · queda 1 protector',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Envíen algo los dos hoy para empezar';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Un protector cubrió $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a y $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, cubierto por un protector';
  }

  @override
  String plantStreak(String num) {
    return '🔥 Racha de $num días';
  }

  @override
  String get plantBest => 'Mejor racha';

  @override
  String get plantStage => 'Etapa';

  @override
  String get plantFreezes => 'Protectores restantes';

  @override
  String get plantToday => 'Hoy';

  @override
  String get plantYou => 'Tú participaste';

  @override
  String plantThem(String name) {
    return '$name participó';
  }

  @override
  String get plantCounts =>
      'Cuenta enviar algo, un toque de corazón o responder la pregunta del día. Un día cuenta cuando los dos participan antes de medianoche.';

  @override
  String get plantFreezesTitle => 'Protectores de racha';

  @override
  String plantRefills(String date) {
    return 'Se renuevan el $date';
  }

  @override
  String plantFreezeBody(int count, String extra) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tienen $countString protectores al mes$extra. Si fallan un día, se usa uno solo y la racha se conserva. Los que sobran no se acumulan.',
      one:
          'Tienen 1 protector al mes$extra. Si fallan un día, se usa uno solo y la racha se conserva. Los que sobran no se acumulan.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 con Plus)';

  @override
  String get plantGetMore => 'Consigue más protectores con Plus';

  @override
  String get plantMilestones => 'Logros';

  @override
  String get commonYear1 => '1 año';

  @override
  String plantYears(String num) {
    return '🌸 $num años';
  }

  @override
  String get plantHow => '¿Cómo funciona la planta?';

  @override
  String get plantThirsty =>
      'Su planta tiene sed. Participen los dos hoy para revivirla 💧';

  @override
  String get plantBloomKeep => 'En plena flor 🌸 Sigan la racha juntos';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Año de flor $year: faltan $countString días 🌸',
      one: 'Año de flor $year: falta 1 día 🌸',
    );
    return '$_temp0';
  }

  @override
  String plantUntil(int count, String stage) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltan $countString días para que crezca. Próxima etapa: $stage',
      one: 'Falta 1 día para que crezca. Próxima etapa: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'ayer';

  @override
  String plantEnded(String num, String day) {
    return 'Su racha de $num días terminó $day';
  }

  @override
  String get plantEndedBody =>
      'No quedaban protectores. La planta conserva su tamaño y su mejor racha queda guardada. Participen los dos hoy para revivirla.';

  @override
  String plantCovered(String day) {
    return 'Un protector cubrió $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'No se perdió nada: su racha de $num días está a salvo.';
  }

  @override
  String get plantTodayCounts => '¡Hoy ya cuenta!';

  @override
  String plantComeBack(String num) {
    return 'Vuelvan mañana para llegar a $num días.';
  }

  @override
  String get plantBothNeed => 'Aún faltan los dos.';

  @override
  String plantTheyIn(String name) {
    return '$name ya participó. ¡Te toca!';
  }

  @override
  String plantYouIn(String name) {
    return 'Tú ya participaste. Falta $name.';
  }

  @override
  String get plantRevive => 'Revivan su planta hoy';

  @override
  String get plantStart => 'Empiecen su racha hoy';

  @override
  String plantTimeLeft(String time) {
    return 'Hoy quedan $time';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num h $num2 min';
  }

  @override
  String plantM(String num) {
    return '$num min';
  }

  @override
  String plantRisky(String who) {
    return '$who No quedan protectores: si hoy fallan, la racha termina.';
  }

  @override
  String plantSafe(String who) {
    return '$who Si hoy fallan, se usa un protector automáticamente.';
  }

  @override
  String get plantG1 => 'Participen cada día, los dos';

  @override
  String plantG1b(String name) {
    return 'Envía una foto, nota o voz, toca el corazón o responde la pregunta del día. El día cuenta cuando tú Y $name hayan hecho algo de esto antes de medianoche.';
  }

  @override
  String get plantG2 => 'La racha crece de uno en uno cada día';

  @override
  String get plantG2b =>
      'Hacer más el mismo día no suma más. Un día juntos = +1.';

  @override
  String get plantG3 => 'La planta crece al llegar a cada logro';

  @override
  String get plantG3b =>
      'A los 1, 3, 7, 14, 30, 60 y 100 días, y en plena flor al año (365 días). Nunca encoge.';

  @override
  String get plantG4 => 'Un aviso a las 8 de la noche';

  @override
  String get plantG4b =>
      'Si la racha está en marcha y alguien aún no ha participado, recibe un recordatorio amable.';

  @override
  String get plantG5 => '¿Fallaron un día? Un protector los salva';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Se usa un protector automáticamente y la racha se conserva (solo que ese día no crece). Tienen 3 protectores cada mes. Se renuevan el día 1 y no se acumulan.',
      'other': 'Se usa un protector automáticamente y la racha se conserva (solo que ese día no crece). Tienen 1 protector (3 con Plus) cada mes. Se renuevan el día 1 y no se acumulan.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => '¿Sin protectores? A la planta le da sed';

  @override
  String get plantG6b =>
      'La racha vuelve a 0 y la planta se marchita. Nunca muere y conserva su tamaño, y su mejor racha queda guardada. Participen juntos al día siguiente para revivirla. Volverá a crecer cuando la nueva racha llegue a su próximo logro.';

  @override
  String get plantG7 => 'Después de un año: años de flor';

  @override
  String get plantG7b =>
      'A los 365 días la planta está en plena flor. Si siguen, cada año extra juntos suma un año de flor: 2 años a los 730 días, 3 años a los 1095 días, y así. Los dos reciben un aviso en cada uno.';

  @override
  String get plantHowTitle => 'Cómo funciona su planta';

  @override
  String get plantHowBody => 'La hacen crecer juntos, día a día.';

  @override
  String get commonGotIt => 'Entendido';

  @override
  String plantThirstyStage(String stage) {
    return '💧 Con sed · $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 En plena flor · año $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Etapa $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Adivinó: $guess';
  }

  @override
  String get gameAnswer5 => 'Responde 5 preguntas sobre ti';

  @override
  String gameSwap(String name) {
    return '$name intenta adivinar tus respuestas. ¡Luego cambian!';
  }

  @override
  String get gameStart => 'Empezar un juego nuevo';

  @override
  String get gameMine => 'Mis preguntas';

  @override
  String get gameWriteOwn => 'Escribe las tuyas';

  @override
  String gameWritten(String num) {
    return '$num escritas';
  }

  @override
  String get gameSchedule => 'Programar';

  @override
  String get gameNone => 'Aún no hay juegos.';

  @override
  String get gameAboutYou => 'Sobre ti';

  @override
  String gameAbout(String name) {
    return 'Sobre $name';
  }

  @override
  String get gameYourTurn => 'Te toca';

  @override
  String get gameScores => 'Sus puntuaciones';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString juegos',
      one: '1 juego',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num perfectos';
  }

  @override
  String gameYouKnow(String name) {
    return 'Cuánto conoces a $name';
  }

  @override
  String gameKnowsYou(String name) {
    return 'Cuánto te conoce $name';
  }

  @override
  String get gameSAnswer => 'Responde sobre ti';

  @override
  String gameSWaitAnswer(String name) {
    return 'Esperando la respuesta de $name';
  }

  @override
  String gameSGuess(String name) {
    return 'Adivina las respuestas de $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'Esperando a que $name adivine';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Puntos: $num/$total';
  }

  @override
  String get gameSExpired => 'Caducó · nadie jugó en 2 días';

  @override
  String get gameSYou => 'Lo cancelaste';

  @override
  String gameSThey(String name) {
    return '$name lo canceló';
  }

  @override
  String get commonOff => 'Desactivado';

  @override
  String get commonSoon => 'Pronto';

  @override
  String get commonTomorrow => 'Mañana';

  @override
  String gameNext(String when) {
    return 'Próximo: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Próximo: $when · sobre ti';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Próximo: $when · sobre $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 ¿Cuánto me conoces? Saqué $num/$total sobre $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 ¿Cuánto me conoces? $name sacó $num/$total sobre mí. $verdict';
  }

  @override
  String get gameSent => 'Enviado al chat';

  @override
  String get gameCancelTitle => '¿Cancelar este juego?';

  @override
  String get gameCancelBody =>
      'Nadie suma puntos. Puedes empezar otro cuando quieras.';

  @override
  String get gameCancel => 'Cancelar juego';

  @override
  String get gameKeep => 'Seguir jugando';

  @override
  String get gameNotFound => 'Juego no encontrado';

  @override
  String get gameNotFoundBody => 'Puede ser de una conexión anterior.';

  @override
  String get gameExpired => 'Este juego caducó';

  @override
  String get gameCancelled => 'Juego cancelado';

  @override
  String get commonSending => 'Enviando…';

  @override
  String get gameGuessesSent => 'Respuestas enviadas';

  @override
  String get gameGetting => 'Calculando tu puntuación…';

  @override
  String get gameAllAnswered => 'Todo respondido';

  @override
  String get gameSendThem => 'Envíalas, o vuelve atrás para cambiar la última.';

  @override
  String get gameSendMine => 'Enviar mis respuestas';

  @override
  String get gameChangeLast => 'Cambiar mi última respuesta';

  @override
  String gameAsked(String name) {
    return '$name te preguntó ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '¿Qué diría $name?';
  }

  @override
  String get gamePrev => 'Pregunta anterior';

  @override
  String gameLeaveGuess(String name) {
    return 'Puedes salir, el juego sigue abierto. Te avisaremos cuando $name haya adivinado.';
  }

  @override
  String get gameLeaveTurn =>
      'Puedes salir, el juego sigue abierto. Te avisaremos cuando te toque adivinar.';

  @override
  String get gameLeave => 'Salir por ahora';

  @override
  String gameV1(String emoji) {
    return '¡Almas gemelas! $emoji';
  }

  @override
  String get gameV2 => 'Casi perfecto ✨';

  @override
  String get gameV3 => 'Muy cerca 😊';

  @override
  String get gameV4 => 'Queda por aprender 😅';

  @override
  String get gameV5 => 'Hora de una charla profunda 🙈';

  @override
  String get gameYouScored => 'Tu puntuación';

  @override
  String gameTheyScored(String name) {
    return 'Puntuación de $name';
  }

  @override
  String get gameAnswers => 'Las respuestas';

  @override
  String get gameShare => 'Compartir resultado';

  @override
  String gameShareText(String link) {
    return '¿Cuánto nos conocemos? Jugamos en Duosy, una app para parejas y mejores amigos. Pruébala con tu persona: $link';
  }

  @override
  String get gameToChat => 'Enviar al chat';

  @override
  String get gameAgain => 'Jugar otra vez — te toca responder';

  @override
  String get gsWhich => '¿Qué preguntas?';

  @override
  String get gsGuesses => 'Tu persona adivina tus respuestas.';

  @override
  String get gs5of100 => '5 de nuestras 100 preguntas, distintas cada vez';

  @override
  String get gsWriteFirst => 'Primero escribe tus propias preguntas';

  @override
  String get gsUpTo5 => 'Elige hasta 5 tuyas. Las nuestras completan el resto';

  @override
  String get gs2plus3 => '2 tuyas + 3 nuestras';

  @override
  String get gsWriteOne => 'Primero escribe una pregunta tuya';

  @override
  String gsPickUpTo(String num) {
    return 'Elige hasta $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num elegidas · $num2 nuestras completan las 5';
  }

  @override
  String get gsPicked5 => '5 elegidas · todas tuyas';

  @override
  String get gsPickOne => 'Elige al menos una';

  @override
  String get gsStart => 'Empezar juego';

  @override
  String get gsNew => 'Pregunta nueva';

  @override
  String get gsAskSelf => 'Pregunta sobre ti';

  @override
  String gsAskSelfBody(String name) {
    return 'Escribe preguntas que solo tú sabes responder. $name las adivina en un juego.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Solo tú puedes verlas. $name las verá en un juego.';
  }

  @override
  String get gsTapTrue => 'Ahora toca la respuesta que va contigo';

  @override
  String get gsWriteQ => 'Escribe la pregunta';

  @override
  String get gsFillAll => 'Completa todas las opciones';

  @override
  String get gsTapAnswer => 'Toca la respuesta que va contigo';

  @override
  String get gsDelete => '¿Borrar esta pregunta?';

  @override
  String get gsDeleteBody => 'Ya no saldrá en los juegos.';

  @override
  String get gsEdit => 'Editar pregunta';

  @override
  String get gsIdea => '¿Necesitas una idea? Toca una';

  @override
  String get gsQuestion => 'Pregunta';

  @override
  String get gsOptions => 'Opciones · toca la que va contigo';

  @override
  String gsHasToGuess(String name) {
    return '$name tiene que adivinarla.';
  }

  @override
  String get gsAddOption => 'Añadir opción';

  @override
  String get gsAdd => 'Añadir pregunta';

  @override
  String get gsPickDay => 'Elige al menos un día';

  @override
  String gsWillArrive(String days, String time) {
    return 'Los juegos llegarán $days a las $time';
  }

  @override
  String get gsOff => 'Programación desactivada';

  @override
  String get gsTitle => 'Programar juegos';

  @override
  String get gsAuto => 'Enviar juegos automáticamente';

  @override
  String gsTurns(String name) {
    return 'Por turnos: sobre ti y luego sobre $name.';
  }

  @override
  String get gsDays => 'Días';

  @override
  String get gsEveryDay => 'Todos los días';

  @override
  String get gsTime => 'Hora';

  @override
  String get commonChange => 'Cambiar';

  @override
  String get gsQuestions => 'Preguntas';

  @override
  String get gs5short => '5 de nuestras 100 preguntas';

  @override
  String get gsEach => 'Las preguntas de cada uno (las nuestras si no tiene)';

  @override
  String get gs2their => '2 propias + 3 nuestras';

  @override
  String get gsWaits => 'Un juego nuevo espera a que termine el anterior.';

  @override
  String get gsMyAnswer => 'Esta es mi respuesta';

  @override
  String gsOption(String num) {
    return 'Opción $num';
  }

  @override
  String get gsRemoveOption => 'Quitar opción';

  @override
  String get missTitle => 'Extrañómetro';

  @override
  String get missPast => 'Días anteriores';

  @override
  String missHow(String name) {
    return '¿Cuánto extrañas hoy a $name?';
  }

  @override
  String missAlready(String name) {
    return '$name ya respondió 👀 ¡Te toca!';
  }

  @override
  String missSecret(String name) {
    return 'Tu respuesta es secreta hasta que $name responda también';
  }

  @override
  String get missLock => 'Fijar mi respuesta';

  @override
  String missLocked(String num, String emoji) {
    return 'Respuesta fijada: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'Esperando a que $name responda. Los dos verán el resultado a la vez.';
  }

  @override
  String missSync(String emoji) {
    return 'En perfecta sintonía $emoji Se extrañan exactamente igual.';
  }

  @override
  String missWin(String name) {
    return 'Ganas esta ronda — extrañas más a $name 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'Hoy $name te extraña más 🥺';
  }

  @override
  String get missIn => '¡Ya hay resultado!';

  @override
  String get missTomorrow => 'Vuelve mañana para otra ronda';

  @override
  String missPillYou(String num, String emoji) {
    return 'Tú $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'Año $num';
  }

  @override
  String qDay(String num) {
    return 'Día $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Día $num de $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Año $num · Día $num2 de $total';
  }

  @override
  String qCount(String num) {
    return '$num preguntas';
  }

  @override
  String get qUpdated => 'Respuesta actualizada';

  @override
  String qShare(String emoji, String link) {
    return 'Nuestra pregunta del día en Duosy $emoji\nEs una app para parejas y mejores amigos: una pregunta nueva cada día, y ven la respuesta del otro cuando los dos han respondido. Pruébala con tu persona: $link';
  }

  @override
  String get qChangePack => 'Cambiar pack de preguntas';

  @override
  String get qStillOpen => 'SIGUE ABIERTA DESDE AYER';

  @override
  String get qOfDay => 'PREGUNTA DEL DÍA';

  @override
  String qEarlier(String name) {
    return '$name ya había respondido — responde para verla';
  }

  @override
  String qAnswered(String name) {
    return '$name respondió — responde para verla';
  }

  @override
  String get qHint => 'Tu respuesta… solo se revela cuando respondan los dos';

  @override
  String get qUpdate => 'Actualizar mi respuesta';

  @override
  String get qEditMine => 'Editar mi respuesta';

  @override
  String qNudge(String name) {
    return 'Darle un toque a $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'Le diste un toque a $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Reaccionaste con $emoji';
  }

  @override
  String get qShareCard => 'Compartir esta tarjeta';

  @override
  String get qStayOpen =>
      'Las preguntas sin responder siguen abiertas unos días.';

  @override
  String get qArrives => 'Cada mañana llega una pregunta nueva.';

  @override
  String qReact(String emoji) {
    return 'Reaccionar con $emoji';
  }

  @override
  String get qNoPast => 'Aún no hay preguntas anteriores';

  @override
  String get qNoPastBody =>
      'Respondan juntos cada día para hacer su colección.';

  @override
  String get q18 => '¿Tienes 18 años o más?';

  @override
  String get q18Body => 'El pack Picante tiene preguntas para adultos.';

  @override
  String get q18Ok => 'Tengo 18 o más';

  @override
  String qConfirmToo(String name) {
    return '$name también debe confirmarlo';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack es para adultos, así que los dos confirman que tienen 18 o más. Le pediremos a $name que también lo elija.';
  }

  @override
  String qAsk(String name) {
    return 'Pedírselo a $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Se lo pedimos a $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name ya lo confirmó. Elige $pack otra vez.';
  }

  @override
  String qNight(String name) {
    return 'Es de noche para $name. Inténtalo cuando allá sea de mañana.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Ya se lo pediste hoy a $name.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack empieza con su próxima pregunta';
  }

  @override
  String qPackOn(String pack) {
    return 'Pack elegido: $pack';
  }

  @override
  String get qPacks => 'Packs de preguntas';

  @override
  String get qPacksBody => 'Qué tipo de preguntas reciben';

  @override
  String get gnTitle => 'Buenas noches';

  @override
  String get gnSweet => 'Dulces sueños a los dos 💫';

  @override
  String get gnTime => 'Hora de dar las buenas noches';

  @override
  String get gnBoth => 'Esta noche los dos se dieron las buenas noches.';

  @override
  String gnShare(String name) {
    return 'Comparte lo mejor de tu día con $name.';
  }

  @override
  String get gnEarly =>
      'El ritual es para la noche, pero puedes dar las buenas noches antes.';

  @override
  String gnNotYet(String name) {
    return '$name aún no ha dado las buenas noches';
  }

  @override
  String gnWaiting(String name) {
    return 'Esperando las buenas noches de $name…';
  }

  @override
  String get gnPast => 'Noches anteriores';

  @override
  String get gnP1 => 'Dulces sueños 💤';

  @override
  String get gnP2 => 'Buenas noches, mi amistad favorita 🌙';

  @override
  String get gnP3 => 'Buenas noches, te quiero 🌙';

  @override
  String get gnP4 => 'Ya quiero que sea mañana ✨';

  @override
  String get gnP5 => 'Que descanses 🧸';

  @override
  String get gnMic => 'Permite el micrófono para grabar una nota de voz';

  @override
  String get gnNoRecord => 'No se pudo empezar a grabar';

  @override
  String get gnSent => 'Buenas noches enviadas 🌙';

  @override
  String get gnYours => 'Tus buenas noches';

  @override
  String gnFor(String name) {
    return 'Mensaje de buenas noches para $name';
  }

  @override
  String get gnBest => 'El mejor momento de mi día';

  @override
  String get gnSmile => 'Algo que hoy te hizo sonreír';

  @override
  String get gnRemoveVoice => 'Quitar nota de voz';

  @override
  String get gnVoice => 'Nota de voz';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Con abrazo incluido $emoji',
      'other': 'Con beso incluido $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Añadir un abrazo de buenas noches',
      'other': 'Añadir un beso de buenas noches',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Dar las buenas noches';

  @override
  String get gnBestMoment => '✨ Mejor momento';

  @override
  String get rsByYou => 'Escritas por ti';

  @override
  String get rsNone => 'Aún no hay razones';

  @override
  String rsNoneBody(String name) {
    return 'Cuando $name escriba razones para ti, aquí se abrirá una cada día.';
  }

  @override
  String get rsSoFar => 'Tus razones hasta ahora';

  @override
  String rsOf(String num, String total) {
    return '$num de $total razones';
  }

  @override
  String rsMore(String name) {
    return '$name tiene más por escribir ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num en espera · la próxima $when';
  }

  @override
  String rsHere(String num) {
    return '¡Llegó la razón n.º $num!';
  }

  @override
  String get rsTap => 'Toca para abrirla';

  @override
  String get rsI1 => 'La forma en que…';

  @override
  String get rsI2 => 'Tú siempre…';

  @override
  String get rsI3 => 'Me encanta cuando…';

  @override
  String get rsI4 => 'Me haces sentir…';

  @override
  String get rsI5 => 'Nadie más puede…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when para $name $emoji';
  }

  @override
  String get rsFirst => 'Escribe tu primera razón';

  @override
  String rsFirstBody(String name) {
    return 'Añade las que quieras, hasta 100. $name recibe una cada mañana.';
  }

  @override
  String get rsAdd => 'Añadir una razón';

  @override
  String get rsDelete => '¿Borrar esta razón?';

  @override
  String rsDeleteBody(String name) {
    return '$name no la recibirá.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num de $total escritas · $name leyó $num2';
  }

  @override
  String rsRead(String name) {
    return 'La leyó $name ✓';
  }

  @override
  String get rsDelivered => 'Entregada, aún sin leer';

  @override
  String rsNumber(String num) {
    return 'Razón n.º $num';
  }

  @override
  String get rsWhy => '¿Qué hace especial a tu persona?';

  @override
  String get rsAddBtn => 'Añadir razón';

  @override
  String shFor(String name) {
    return 'Para $name';
  }

  @override
  String shMade(String name) {
    return 'Hecho para ti por $name';
  }

  @override
  String shBestie(String name) {
    return 'Para $name, mi bestie';
  }

  @override
  String shWithLove(String name) {
    return 'Para $name, con amor';
  }

  @override
  String shNotBuilt(String name) {
    return '$name aún no ha creado tu altar';
  }

  @override
  String get shBuildHint => 'Crea primero uno tú. Quizá capte la indirecta 😉';

  @override
  String get shBuild => 'Crear el suyo';

  @override
  String get shFavTitle => 'Algo favorito';

  @override
  String get shFavSub => '¿Qué es lo que te gusta?';

  @override
  String shFav(String thing) {
    return '$thing: favoritos';
  }

  @override
  String shTheirFav(String thing) {
    return 'Su favorito: $thing';
  }

  @override
  String get shWriteHere => 'Escríbelo aquí';

  @override
  String get shMessage => 'Un mensaje para tu persona';

  @override
  String get shHeart => 'Algo desde el corazón';

  @override
  String get shName => 'Ponle nombre a tu altar';

  @override
  String get shRemovePhoto => '¿Quitar esta foto?';

  @override
  String get shLeaves => 'Saldrá del altar.';

  @override
  String get commonRemove => 'Quitar';

  @override
  String get commonPhotos => 'Fotos';

  @override
  String shAddUpTo(String num) {
    return 'Añade hasta $num fotos de tu persona';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num de $total fotos';
  }

  @override
  String get shFavs => 'Cosas favoritas';

  @override
  String get shFavsBody => 'Su canción, comida o lugar favorito…';

  @override
  String get shMessages => 'Mensajes';

  @override
  String get shMessagesBody => 'Deja mensajitos para leer en cualquier momento';

  @override
  String get shMemories => 'Recuerdos compartidos';

  @override
  String get shMemoriesBody => 'Fija tus recuerdos favoritos de los dos';

  @override
  String get shLongPress =>
      'Mantén pulsado algo para quitarlo. Tu persona ve este altar en su pestaña “De ti”.';

  @override
  String get shNoPhotos => 'Aún no hay fotos';

  @override
  String get shNoMessages => 'Aún no hay mensajes';

  @override
  String get shNoPinned => 'Aún no hay recuerdos fijados';

  @override
  String get commonRename => 'Cambiar nombre';

  @override
  String shTheme(String name) {
    return 'Tema $name';
  }

  @override
  String get shPin => 'Fijar un recuerdo';

  @override
  String get shPinBody => 'Elige uno que se hayan enviado';

  @override
  String get shNoMemories => 'Aún no hay recuerdos';

  @override
  String get inOnDuosy => 'en Duosy';

  @override
  String get inTogether => 'juntos';

  @override
  String get inFriendship => 'de amistad';

  @override
  String get tallyTogether => 'juntos';

  @override
  String get tallyFriends => 'de amistad';

  @override
  String get inWeeks => 'Tiempo juntos, semana a semana';

  @override
  String get inWho => 'Quién hace qué';

  @override
  String get inMood => 'Ánimo, últimas 2 semanas';

  @override
  String get inNumbers => 'En números';

  @override
  String get inMoments => 'Momentos memorables';

  @override
  String inStreak(String num, String num2) {
    return 'Racha de $num días · récord $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString toques de corazón',
      one: '1 toque de corazón',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString toques de amor',
      one: '1 toque de amor',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Conectados en Duosy';

  @override
  String get inFirstPhoto => 'Primera foto';

  @override
  String get inSendOne => '¡Envía una!';

  @override
  String get in7 => 'Racha de 7 días';

  @override
  String get in30 => 'Racha de 30 días';

  @override
  String get in100 => 'Racha de 100 días';

  @override
  String get inYear => 'Un año entero';

  @override
  String get inBloom => '¡En plena flor!';

  @override
  String get in100Mem => '100 recuerdos compartidos';

  @override
  String get inFirstHang => 'Primera salida planeada y hecha';

  @override
  String get inFirstDate => 'Primera cita planeada y hecha';

  @override
  String get inPlanOne => 'Planea una';

  @override
  String get inFirstLetter => 'Primera carta abierta';

  @override
  String get inWriteOne => 'Escribe una';

  @override
  String get in25 => '25 razones reveladas';

  @override
  String get in50 => '50 preguntas del día';

  @override
  String inReached(String num, String total) {
    return '$num de $total logrados';
  }

  @override
  String get inOffline =>
      'Esto necesita internet. Revisa tu conexión y toca para reintentar.';

  @override
  String get inCounting => 'Contando';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cosas compartidas en 8 semanas',
      one: '1 cosa compartida en 8 semanas',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Fotos, notas, mensajes, cartas, buenas noches y tareas hechas',
      'other': 'Fotos, notas, mensajes, notas de amor, buenas noches y tareas hechas',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Fotos y notas';

  @override
  String get inW2 => 'Mensajes de chat';

  @override
  String get inW3 => 'Razones, cartas y sorpresas';

  @override
  String get inW4 => 'Buenas noches';

  @override
  String get inW5 => 'Tareas hechas';

  @override
  String get inWNone => 'Empiecen a compartir y aquí verán quién hace qué.';

  @override
  String get inMoodNone => 'Pon tu ánimo cada día y aquí verás cómo va 😊';

  @override
  String inCommonYou(String mood) {
    return 'Tu ánimo más común: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'El ánimo más común de $name: $mood';
  }

  @override
  String get inN1 => 'fotos, notas y dibujos';

  @override
  String get inN2 => 'toques de corazón';

  @override
  String get inN3 => 'toques de amor';

  @override
  String get inN4 => 'preguntas respondidas juntos';

  @override
  String get inN5 => 'media en los juegos';

  @override
  String inN6(String name) {
    return 'extrañómetro (tú · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · media $avg ❤️';
  }

  @override
  String get inN7 => 'noches en que se dieron las buenas noches';

  @override
  String get inN8 => 'razones, cartas y sorpresas';

  @override
  String get inMomentsNone =>
      'Reaccionen a las fotos y añadan momentos a su historia para verlos aquí.';

  @override
  String get clSpeaker => 'Altavoz';

  @override
  String get clPhone => 'Teléfono';

  @override
  String get clHeadphones => 'Auriculares';

  @override
  String clBusy(String name) {
    return '$name está en otra llamada';
  }

  @override
  String clLeft(String time) {
    return 'Hoy quedan $time';
  }

  @override
  String get clGoChat => 'Ir al chat (la llamada sigue)';

  @override
  String clOffline(String name) {
    return 'Puede que el teléfono de $name esté sin conexión';
  }

  @override
  String clMuted(String name) {
    return '$name silenció el micrófono';
  }

  @override
  String get clWeakYou => 'Tu conexión es débil';

  @override
  String clWeak(String name) {
    return 'La conexión de $name es débil';
  }

  @override
  String get clSettings => 'Abrir ajustes';

  @override
  String get clPath => 'Permisos › Micrófono › Permitir';

  @override
  String get clUnmute => 'Activar micrófono';

  @override
  String get clMute => 'Silenciar';

  @override
  String get clEnd => 'Colgar';

  @override
  String get haOff =>
      'Las notificaciones están desactivadas para Duosy, así que las llamadas no pueden sonar. Actívalas y aparecerán arriba.';

  @override
  String get haFull =>
      'Android necesita tu permiso para mostrar una llamada sobre la pantalla y en la pantalla de bloqueo. Activa “Permitir notificaciones en pantalla completa” para Duosy.';

  @override
  String get haQuiet =>
      'Las llamadas están configuradas para llegar en silencio. En “Llamadas entrantes”, activa las emergentes (o ponlo en Urgente).';

  @override
  String get haFloat =>
      'En este teléfono las apps nuevas no pueden aparecer arriba hasta que lo permitas. En “Llamadas entrantes”, activa “Notificaciones flotantes” / “Banners” (y pantalla de bloqueo) para verlas arriba.';

  @override
  String get haFine =>
      'Las llamadas ya deberían aparecer arriba. Si alguna no lo hizo, revisa “Llamadas entrantes” en los ajustes de notificaciones de Duosy.';

  @override
  String get haTitle => 'Deja que las llamadas aparezcan';

  @override
  String get haHint =>
      'Abre Ajustes › Notificaciones › Duosy › Llamadas entrantes';

  @override
  String ocSemantics(String name, String status) {
    return 'Llamada con $name, $status. Toca para volver a la llamada.';
  }

  @override
  String get ocTap => 'Toca para volver';

  @override
  String get pwCalls => '1 hora de llamadas al día';

  @override
  String get pwPhotos => 'Fotos, notas y dibujos sin límite';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Todos los packs de preguntas — charla profunda, a distancia, picante',
      'other': 'Todos los packs de preguntas — charla profunda, a distancia',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Cuentas atrás sin límite';

  @override
  String get pwMemories => 'Todos los recuerdos, para siempre';

  @override
  String get pwThemes => 'Todos los temas de widget y packs de stickers';

  @override
  String get pwFreezes => '3 protectores de racha al mes';

  @override
  String get pwH1 => 'Escúchense cada día';

  @override
  String get pwH2 => 'Que no pare el cariño';

  @override
  String get pwH3 => 'Cuenta atrás para todo';

  @override
  String get pwH4 => 'Guarda cada recuerdo';

  @override
  String get pwH5 => 'Desbloquea todos los packs de preguntas';

  @override
  String get pwH6 => 'Haz tuyo tu widget';

  @override
  String pwWelcome(String name) {
    return 'Te damos la bienvenida a Duosy Plus ✨ — $name también lo tiene';
  }

  @override
  String pwOne(String name) {
    return 'Una sola suscripción para ti y $name.';
  }

  @override
  String get pwYearly => 'Anual';

  @override
  String get pwPerYear => '/ año';

  @override
  String pwNote(String price) {
    return '$price / mes · ahorra un 50 %';
  }

  @override
  String get pwBest => 'Mejor precio';

  @override
  String get pwMonthly => 'Mensual';

  @override
  String get pwPerMonth => '/ mes';

  @override
  String get pwCancel => 'Cancela cuando quieras';

  @override
  String pwHave(String name, String emoji) {
    return 'Tú y $name tienen Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Gestionar suscripción';

  @override
  String get pwDemoTurnOff => 'Demo: desactivar Plus';

  @override
  String get pwSubscribe => 'Suscribirme';

  @override
  String pwPriceYear(String price) {
    return '$price/año. Cancela cuando quieras en Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/mes. Cancela cuando quieras en Google Play.';
  }

  @override
  String get pwRestoring => 'Restaurando compras…';

  @override
  String get pwRestore => 'Restaurar compras';

  @override
  String get pwOn => 'Plus está activo';

  @override
  String get lkOffPin => 'Escribe tu PIN para quitar el bloqueo';

  @override
  String get lkOff => 'El bloqueo está desactivado';

  @override
  String get lkOn => 'El bloqueo está activado';

  @override
  String get lkNow => 'Escribe tu PIN actual';

  @override
  String get lkChanged => 'PIN cambiado';

  @override
  String get lkTitle => 'Bloqueo de la app';

  @override
  String get lkLock => 'Bloquear Duosy';

  @override
  String get lkAsk => 'Pide un PIN para abrirla en este teléfono';

  @override
  String get lkFinger => 'Huella o rostro';

  @override
  String get lkQuicker => 'Más rápido que el PIN, que sigue funcionando';

  @override
  String get lkChange => 'Cambiar PIN';

  @override
  String get lkAgain => 'Volver a pedirlo al salir';

  @override
  String get lkRight => 'Al instante';

  @override
  String get lkWidgets =>
      'Los widgets y las notificaciones se siguen viendo en la pantalla de inicio y de bloqueo. ¿Olvidaste tu PIN? Al volver a iniciar sesión se quita el bloqueo.';

  @override
  String lkTooMany(String time) {
    return 'Demasiados intentos. Prueba otra vez en $time.';
  }

  @override
  String get lkWrong => 'Ese no es tu PIN';

  @override
  String get lkChoose => 'Elige un PIN';

  @override
  String get lkOnce => 'Escríbelo otra vez';

  @override
  String get lk4 => '4 cifras que vayas a recordar';

  @override
  String get lkSure => 'Para asegurarnos de que está bien';

  @override
  String get lkNoMatch => 'No coinciden. Elige un PIN otra vez.';

  @override
  String get lkOpen => 'Abrir Duosy';

  @override
  String get lkLocked => 'Duosy está bloqueado';

  @override
  String get lkEnter => 'Escribe tu PIN';

  @override
  String get lkForgot => '¿Olvidaste el PIN?';

  @override
  String get lkForgotYour => '¿Olvidaste tu PIN?';

  @override
  String get lkForgotBody =>
      'Cierra sesión y vuelve a entrar con tu cuenta. Eso quita el bloqueo, y no se pierde nada de lo que compartieron.';

  @override
  String lkTyped(String num, String total) {
    return '$num de $total cifras escritas';
  }

  @override
  String get lkUseFinger => 'Usar huella o rostro';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString segundos',
      one: 'un segundo',
    );
    return '$_temp0';
  }

  @override
  String waitMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'Día 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días $what',
      one: 'día $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Planta en la etapa $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Planta en la etapa $num, marchita';
  }

  @override
  String get relToCouple => '¿Cambiar a pareja?';

  @override
  String get relToFriends => '¿Cambiar a mejores amigos?';

  @override
  String relSwitchBody(String name) {
    return 'Esto cambia para los dos: los colores, los packs de preguntas y cómo habla la app de ustedes. $name también verá el cambio.';
  }

  @override
  String get relSwitch => 'Cambiar';

  @override
  String get relNowCouple => 'Ahora son pareja 💑';

  @override
  String get relNowFriends => 'Ahora son mejores amigos 👯';

  @override
  String get relTogetherSince => 'Juntos desde';

  @override
  String get relFriendsSince => 'Amigos desde';

  @override
  String get relDateSaved => 'Fecha guardada';

  @override
  String get relAnniversary => 'Nuestro aniversario';

  @override
  String get relFriendiversary => 'Nuestro amigoversario';

  @override
  String get relAdded => 'Añadido a tus cuentas atrás 📅';

  @override
  String get relTitle => 'Relación';

  @override
  String relYouAnd(String name) {
    return 'Tú y $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'juntos desde hoy',
      'other': 'amigos desde hoy',
    });
    return '$_temp0';
  }

  @override
  String relForDays(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'juntos desde hace $countString días',
      one: 'juntos desde hace 1 día',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amigos desde hace $countString días',
      one: 'amigos desde hace 1 día',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'conectados el $date';
  }

  @override
  String get relType => 'Tipo de relación';

  @override
  String get relCouple => 'Pareja';

  @override
  String get relBestFriends => 'Mejores amigos';

  @override
  String relShared(String name) {
    return 'Compartido con $name. Define los colores, los packs de preguntas y cómo habla Duosy de ustedes.';
  }

  @override
  String relIsMy(String name) {
    return '$name es mi…';
  }

  @override
  String relNotPicked(String name) {
    return '$name aún no ha elegido qué eres para $name.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return 'Para $name eres: $label $emoji';
  }

  @override
  String get relNickname => 'Apodo';

  @override
  String get relTheirNick => 'Su apodo';

  @override
  String get relRemoveNick => 'Quitar apodo';

  @override
  String get relNickRemoved => 'Apodo quitado';

  @override
  String get relNickSaved => 'Apodo guardado';

  @override
  String get relSaveNick => 'Guardar apodo';

  @override
  String get relOnlyYou =>
      'Solo lo ves tú. Reemplaza su nombre en tu app y en tu widget.';

  @override
  String get relAddDate => 'Añade la fecha en que empezaron';

  @override
  String get relRemoveDate => 'Quitar fecha';

  @override
  String get relDateRemoved => 'Fecha quitada';

  @override
  String get relCountAnn => 'Cuenta atrás para nuestro aniversario';

  @override
  String get relCountFr => 'Cuenta atrás para nuestro amigoversario';

  @override
  String relConnectedOn(String date) {
    return 'Conectados en Duosy el $date.';
  }

  @override
  String get relConnection => 'Conexión';

  @override
  String relUnpairQ(String name) {
    return '¿Desconectarte de $name?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Sus recuerdos, preguntas, cuentas atrás y la planta se eliminan a los 7 días. Hasta entonces los dos pueden exportarlos, o volver a conectarse para conservarlo todo. $name recibirá un aviso.';
  }

  @override
  String get relUnpair => 'Desconectar';

  @override
  String relUnpairFrom(String name) {
    return 'Desconectarte de $name';
  }

  @override
  String get relUnpairWhat =>
      'Borra sus recuerdos, preguntas, cuentas atrás y la planta';

  @override
  String get ppProfile => 'Perfil';

  @override
  String get ppNot => 'Sin conexión';

  @override
  String get ppNotBody => 'Conéctate con tu persona para ver su perfil.';

  @override
  String get ppPhoto => 'Foto de perfil';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Tu $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'Te llama: $label';
  }

  @override
  String get ppCoupleChip => '💞 Pareja';

  @override
  String get ppFriendsChip => '✨ Mejores amigos';

  @override
  String get ppMessage => 'Mensaje';

  @override
  String get ppCall => 'Llamar';

  @override
  String get ppSnap => 'Enviar un snap';

  @override
  String get ppLove => 'Enviar amor';

  @override
  String ppHow(String name) {
    return 'Cómo está $name';
  }

  @override
  String get ppNoMood => 'Hoy sin ánimo puesto';

  @override
  String get ppNotSet => 'Aún no ha puesto ninguno';

  @override
  String ppSet(String when) {
    return 'Puesto $when';
  }

  @override
  String get ppYouTwo => 'Ustedes dos';

  @override
  String ppSince(String date) {
    return 'Desde el $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'Racha de $num días · récord $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'Racha de $num días · su mejor hasta ahora';
  }

  @override
  String ppLast(String date) {
    return 'Juntos por última vez el $date';
  }

  @override
  String get ppNick => 'Apodo y cómo se llaman';

  @override
  String get ppInSettings => 'En los ajustes de la relación';

  @override
  String get ppSameTime => 'Misma hora que tú';

  @override
  String ppH(String num) {
    return '$num h';
  }

  @override
  String ppMin(String num) {
    return '$num min';
  }

  @override
  String ppAhead(String span) {
    return '$span más que tú';
  }

  @override
  String ppBehind(String span) {
    return '$span menos que tú';
  }

  @override
  String ppIts(String time) {
    return 'Allá son las $time';
  }

  @override
  String ppStatus(String when) {
    return 'Estado · $when';
  }

  @override
  String mdSee(String name) {
    return '$name ya puede verlo';
  }

  @override
  String get mdTitle => 'Ánimo y estado';

  @override
  String mdTheirs(String name, String mood) {
    return 'Ánimo de $name: $mood';
  }

  @override
  String get mdHow => '¿Cómo te sientes?';

  @override
  String get mdStatus => 'Estado';

  @override
  String get mdUpTo => '¿Qué estás haciendo?';

  @override
  String get commonClear => 'Borrar';

  @override
  String mdShare(String name) {
    return 'Compartir con $name';
  }

  @override
  String get alWhen => '¿Cuándo se vieron por última vez?';

  @override
  String alSaved(String emoji) {
    return 'Guardado $emoji';
  }

  @override
  String alTell(String name) {
    return 'Dile a Duosy cuándo viste por última vez a $name y el widget contará el tiempo por ti.';
  }

  @override
  String alLast(String when) {
    return 'Última vez juntos: $when';
  }

  @override
  String alNow(String emoji) {
    return 'Estamos juntos ahora mismo $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Disfruten cada minuto $emoji';
  }

  @override
  String get alPick => 'Elige cuándo se vieron por última vez';

  @override
  String get alShows => 'Qué muestra';

  @override
  String get alS1 =>
      'Una foto distinta cada día, de los recuerdos que guardaron';

  @override
  String alS2(String name) {
    return 'Una frase bonita del día, o el último mensajito de $name';
  }

  @override
  String get alS3 => 'Cuánto hace que se vieron por última vez';

  @override
  String get wdAdd => 'Añadir a la pantalla de inicio';

  @override
  String get alPath =>
      'Mantén pulsada la pantalla de inicio → Widgets → Duosy → Siempre conmigo';

  @override
  String alChip(String emoji) {
    return '$emoji Siempre conmigo';
  }

  @override
  String get asNever => '¿Último encuentro?';

  @override
  String asNow(String emoji) {
    return 'Juntos ahora mismo $emoji';
  }

  @override
  String asHours(String num) {
    return 'Se vieron hace $num h';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días desde que nos vimos',
      one: '1 día desde que nos vimos',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title ya está en tu pantalla de inicio $emoji';
  }

  @override
  String get wdTheme => 'Tema';

  @override
  String wdUnlock(String name) {
    return 'Desbloquea $name con Plus';
  }

  @override
  String get wdAd => 'Mira un anuncio para probarlo 24 h';

  @override
  String wdTrying(String name, String emoji) {
    return 'Probando $name durante 24 horas $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Usar $name en mis widgets';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Ahora tus widgets llevan $name $emoji';
  }

  @override
  String get wdHelp => 'Ayuda de widgets';

  @override
  String wdOnYour(String name) {
    return '$name, en tu pantalla de inicio';
  }

  @override
  String get wdTapSizes =>
      'Toca un widget para ver sus tamaños, o + para añadirlo';

  @override
  String get wdLatest => 'Última foto';

  @override
  String get wdLove => 'Foto de amor';

  @override
  String wdLatestBody(String name) {
    return 'Lo último de $name: foto, nota o dibujo';
  }

  @override
  String get wdCountdown => 'Cuenta atrás';

  @override
  String get wdCountBody => 'Días para estar juntos';

  @override
  String get wdStreakPlant => 'Planta de la racha';

  @override
  String get wdLovePlant => 'Planta del amor';

  @override
  String get wdPlantBody => 'Su planta y racha compartidas';

  @override
  String get wdAlwaysBody =>
      'Un recuerdo, una frase bonita, el tiempo sin verse';

  @override
  String get wdAdded => 'Añadido';

  @override
  String wdSizes(String num) {
    return '$num tamaños';
  }

  @override
  String wdIsAdded(String title) {
    return '$title está añadido';
  }

  @override
  String wdAddNamed(String title) {
    return 'Añadir $title';
  }

  @override
  String wdWaiting(String name) {
    return 'Esperando la primera foto de $name';
  }

  @override
  String get wdAddDate => 'Añade una fecha';

  @override
  String get wdToday => '¡Hoy!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días para $title',
      one: 'día para $title',
    );
    return '$_temp0';
  }

  @override
  String wdDaysWord(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Día 1';

  @override
  String get wdThinking => 'Pienso en ti 💭';

  @override
  String get wdNextUp => '🎉 Lo próximo';

  @override
  String get wdNextDate => '💕 Próxima cita';

  @override
  String get wdOurStreak => '🌱 La planta de nuestra racha';

  @override
  String get wdOurLove => '🌱 La planta de nuestro amor';

  @override
  String get wdStartStreak => 'Empiecen hoy su racha 🌱';

  @override
  String get wdNeeds => 'Necesita amor 💧';

  @override
  String get wdAtSize =>
      'Añadido en este tamaño. Mantenlo pulsado allí para cambiarlo.';

  @override
  String wdAddedSize(String size) {
    return 'Añadido en $size. Mantenlo pulsado y arrastra sus bordes.';
  }

  @override
  String get wdAnother => 'Añadir otro';

  @override
  String get wdHow => 'Cómo añadirlo';

  @override
  String wdDrop(String title) {
    return '“$title” en su sitio';
  }

  @override
  String get wdSetMet => 'Pon cuándo se vieron';

  @override
  String get ugTime => 'Hora de actualizar';

  @override
  String get ugBody =>
      'Esta versión de Duosy es muy antigua para seguir al día con tu persona. Actualiza para continuar: todo lo que compartieron está a salvo.';

  @override
  String get ugUpdate => 'Actualizar Duosy';

  @override
  String get uiLoading => 'Cargando';

  @override
  String get uiOffline => 'Sin internet · Lo que envíes saldrá cuando vuelva';

  @override
  String get uiOnline => 'Conexión recuperada';

  @override
  String get uiHide => 'Ocultar esto';

  @override
  String get uiNotNow => 'Ahora no';

  @override
  String uiOf(String num, String total) {
    return '$num de $total hechos';
  }

  @override
  String get wdOnHomeShort => 'En tu pantalla de inicio';

  @override
  String get appTagline => 'Una app para parejas y besties';

  @override
  String get ntPerson => 'Tu persona';

  @override
  String ntCallWith(String name) {
    return 'Llamada con $name';
  }

  @override
  String get ntMissedCall => 'Llamada perdida';

  @override
  String get ntCallBack => 'Devolver la llamada';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensajes nuevos',
      one: '1 mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Admirador secreto 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name te envió una nota',
      'doodle': '$name te envió un dibujo',
      'location': '$name te envió dónde está',
      'other': '$name te envió una foto',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Alguien que te admira te envió una nota 🕵️',
      'doodle': 'Alguien que te admira te envió un dibujo 🕵️',
      'location': 'Alguien que te admira te envió dónde está 🕵️',
      'other': 'Alguien que te admira te envió una foto 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Ya está en tu pantalla de inicio';

  @override
  String get ntTapOneBack => 'Toca para devolver una';

  @override
  String get ntTapBack => 'Devuélvele el toque para que lo sepa.';

  @override
  String get ntRevealed => '¡Respuestas reveladas! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Mira qué dijo $name sobre “$question”';
  }

  @override
  String get ntMissRevealed => 'Extrañómetro revelado 🥺';

  @override
  String ntMissHow(String name) {
    return '¿Cuánto extrañas a $name?';
  }

  @override
  String get ntMissWho => 'Mira quién extraña más a quién';

  @override
  String ntMissAnswered(String name) {
    return '$name ya respondió. Responde para ver lo suyo 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Una nueva razón de $name $emoji';
  }

  @override
  String get ntReasonReady => 'La razón de hoy está lista. Toca para leerla.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Se acaba de abrir una carta de $name $emoji';
  }

  @override
  String get ntRead => 'Toca para leerla';

  @override
  String ntSurprise(String name) {
    return '$name te envió una sorpresa 🎁';
  }

  @override
  String get ntUnwrap => 'Toca para abrirla';

  @override
  String ntGoodnight(String name) {
    return '$name te dio las buenas noches 🌙';
  }

  @override
  String get ntSweet => 'Dulces sueños a los dos 💫';

  @override
  String get ntSayBack => 'Devuelve las buenas noches';

  @override
  String ntGuessed(String name) {
    return '$name terminó de adivinar 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name te envió un juego: ¡te toca!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name terminó: ¡te toca!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Sacó $num/$total. Ver resultados';
  }

  @override
  String get ntGameHow => '¿Cuánto conoces a tu persona?';

  @override
  String ntBegan(String time) {
    return 'Empezó a las $time';
  }

  @override
  String get ntOnline => 'En línea';

  @override
  String get ntInPerson => 'En persona';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '¡Hora de salir juntos!',
      'romantic': '¡Hora de su cita!',
      'meetup': '¡Hora de encontrarse!',
      'trip': '¡Hora de su viaje!',
      'call': '¡Hora de su llamada!',
      'birthday': '¡Hoy es un cumpleaños!',
      'anniversary': '¡Es su aniversario!',
      'other': '¡Es la hora!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '¡Hoy salen juntos!',
      'romantic': '¡Hoy es su cita!',
      'meetup': '¡Hoy se encuentran!',
      'trip': '¡Hoy empieza su viaje!',
      'call': '¡Hoy es su llamada!',
      'birthday': '¡Hoy es un cumpleaños!',
      'anniversary': '¡Es su aniversario!',
      'other': '¡Es hoy!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'el $date';
  }

  @override
  String get adSponsored => 'Patrocinado';

  @override
  String adRewardCountdown(String seconds) {
    return 'Anuncio de prueba — tu recompensa se desbloquea en $seconds s';
  }

  @override
  String get adSkipNoReward => 'Omitir (sin recompensa)';

  @override
  String get pwDemoNoCharge => 'Modo demo: no hay cargos reales.';

  @override
  String get pwDemoNothingRestore =>
      'No hay compras que restaurar en modo demo';

  @override
  String get widgetHelpSamsungBattery =>
      'Ajustes → Aplicaciones → Duosy → Batería → Sin restricciones';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Ajustes → Aplicaciones → Administrar aplicaciones → Duosy → Inicio automático: Activado';

  @override
  String get widgetHelpXiaomiBattery => 'Ahorro de batería → Sin restricciones';

  @override
  String get widgetHelpOppoBattery =>
      'Ajustes → Batería → Duosy → Permitir actividad en segundo plano';

  @override
  String get widgetHelpOppoAutostart =>
      'Ajustes → Aplicaciones → Duosy → Inicio automático: Activado';

  @override
  String get widgetHelpVivoBattery =>
      'Ajustes → Batería → Consumo en segundo plano → Duosy: Permitir';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Administrador de aplicaciones → Inicio automático → Duosy: Activado';

  @override
  String get widgetHelpPixelBattery =>
      'Ajustes → Aplicaciones → Duosy → Uso de batería de la aplicación → Sin restricciones';

  @override
  String get startupTitle => 'Vamos a intentarlo de nuevo';

  @override
  String get startupErrorBody =>
      'Duosy no pudo terminar de iniciarse. Inténtalo de nuevo.';

  @override
  String get startupTimeoutBody =>
      'Duosy está tardando más de lo esperado en iniciarse. Inténtalo de nuevo.';

  @override
  String get diagTitle => 'Estado de los widgets';

  @override
  String get diagIntro =>
      'Comprueba qué puede retrasar los widgets de tu pantalla de inicio.';

  @override
  String get diagLastUpdate => 'Última actualización de datos';

  @override
  String get diagNever => 'Aún no hay actualizaciones registradas';

  @override
  String get diagSyncHint =>
      'Guardados en este teléfono; la pantalla de inicio puede actualizarse después.';

  @override
  String get diagPending => 'Envíos pendientes';

  @override
  String get diagQueueHint =>
      'Los envíos guardados esperan conexión. Reintenta los mensajes fallidos en Chat.';

  @override
  String get diagNotifications => 'Permiso de notificaciones';

  @override
  String get diagAllowed => 'Permitidas';

  @override
  String get diagBlocked => 'Bloqueadas';

  @override
  String get diagUnknown => 'No se pudo comprobar';

  @override
  String get diagBattery => 'Actividad en segundo plano';

  @override
  String get diagBatteryRestricted => 'Uso en segundo plano restringido';

  @override
  String get diagBatterySaver => 'Ahorro de batería activado';

  @override
  String get diagBatteryExempt => 'Sin optimización de batería';

  @override
  String get diagBatteryOptimized => 'Optimización de batería activa';

  @override
  String get diagBatteryHint =>
      'Los ajustes de batería o inicio automático del teléfono aún pueden retrasar las actualizaciones.';

  @override
  String get diagRefresh => 'Comprobar de nuevo';

  @override
  String get diagChecking => 'Comprobando…';

  @override
  String get diagSettingsFailed =>
      'No se pudieron abrir los ajustes. Consulta la ayuda para tu teléfono.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending en espera · $failed fallidos';
  }

  @override
  String get metricsTitle => 'Uso y rendimiento';

  @override
  String get metricsBody =>
      'Medición opcional con Firebase de la vinculación, los widgets y la velocidad. Usa un ID de instancia de la app, nunca tus mensajes, fotos, nombre ni código de invitación. Desactivada por defecto; puedes cambiarla cuando quieras.';

  @override
  String get metricsSaveFailed =>
      'No se pudo guardar tu elección. Inténtalo de nuevo.';

  @override
  String get previewTitle => 'Vista previa de notificaciones';

  @override
  String get previewHint =>
      'Para este teléfono, bloqueado o desbloqueado. Los modos privados ocultan fotos y burbujas de chat. Android puede ocultar más. Los widgets y pantallas de alarma son independientes.';

  @override
  String get previewFull => 'Contenido completo';

  @override
  String get previewFullHint => 'Muestra el remitente, el texto y las fotos.';

  @override
  String get previewName => 'Solo el nombre';

  @override
  String get previewNameHint =>
      'Muestra el nombre con un mensaje genérico. Si se desconoce el remitente, muestra Duosy.';

  @override
  String get previewGeneric => 'Mensaje genérico';

  @override
  String get previewGenericHint =>
      'Muestra Duosy y un mensaje genérico, sin nombre, texto privado ni foto.';

  @override
  String get previewSaving => 'Guardando…';

  @override
  String get previewSaveFailed =>
      'No se pudo guardar. Conéctate a Internet e inténtalo de nuevo.';

  @override
  String get ntPrivatePreview => 'Abre Duosy para ver tu notificación.';

  @override
  String get libraryTitle => 'Buscar en el chat';

  @override
  String get libraryRefresh => 'Actualizar';

  @override
  String get librarySearch => 'Buscar mensajes y descripciones';

  @override
  String get libraryAll => 'Todo';

  @override
  String get libraryStarred => 'Destacados';

  @override
  String get libraryText => 'Texto';

  @override
  String get libraryPhotos => 'Fotos';

  @override
  String get libraryVoice => 'Voz';

  @override
  String get libraryPrivateHint =>
      'Las estrellas se sincronizan de forma privada con tu cuenta. No conservan los mensajes temporales.';

  @override
  String get libraryHint =>
      'La búsqueda se realiza en este dispositivo. Carga mensajes anteriores para buscar más atrás.';

  @override
  String get libraryError => 'No se pudieron cargar los mensajes. Actualiza.';

  @override
  String get libraryStarEmpty => 'No hay mensajes destacados disponibles.';

  @override
  String get libraryEmpty => 'No hay coincidencias en el historial cargado.';

  @override
  String get libraryOffline =>
      'Se muestra el historial en caché. Conéctate y actualiza para ver resultados actuales.';

  @override
  String get libraryStop => 'Detener';

  @override
  String get libraryOlder => 'Buscar mensajes anteriores';

  @override
  String get librarySearching => 'Buscando mensajes anteriores…';

  @override
  String get libraryUnstar => 'Quitar estrella';

  @override
  String get libraryStar => 'Destacar en privado';

  @override
  String get libraryStarFailed =>
      'No se pudo actualizar la estrella. Inténtalo de nuevo.';

  @override
  String get libraryUnavailable => 'Este mensaje o chat ya no está disponible.';
}
