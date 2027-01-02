// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get navHome => 'Início';

  @override
  String get navTogether => 'Juntos';

  @override
  String get navSend => 'Enviar';

  @override
  String get navSendHint => 'Enviar para o widget';

  @override
  String get navMemories => 'Memórias';

  @override
  String get navMe => 'Eu';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => 'Algo deu errado. Tente de novo.';

  @override
  String get commonOn => 'Ativado';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'sua pessoa';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Descartar esta carta?',
      'surprise': 'Descartar esta surpresa?',
      'changes': 'Descartar suas alterações?',
      'question': 'Descartar esta pergunta?',
      'other': 'Descartar isto?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'O que você escreveu aqui será perdido.';

  @override
  String get discardOk => 'Descartar';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Namorada',
      'boyfriend': 'Namorado',
      'partner': 'Meu amor',
      'wife': 'Esposa',
      'husband': 'Marido',
      'fiance': 'Noivo(a)',
      'best_friend': 'Melhor amizade',
      'bff': 'BFF',
      'bestie': 'Bestie',
      'sibling': 'Irmão ou irmã',
      'other': 'Meu amor',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Sem conexão';

  @override
  String meIsYour(String name, String label) {
    return 'Com $name: $label';
  }

  @override
  String meCoupleWith(String name) {
    return 'Casal com $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Melhor amizade com $name';
  }

  @override
  String get meSinceToday => 'desde hoje';

  @override
  String meSinceDate(String date) {
    return 'desde $date';
  }

  @override
  String get meSetMood => 'Defina seu humor';

  @override
  String meAddStatus(String name) {
    return 'Adicione um status para $name';
  }

  @override
  String get meWidgets => 'Widgets';

  @override
  String get meWidgetsThemes => 'Meus widgets e temas';

  @override
  String get widgetHelpTitle => 'O widget não atualiza?';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String mePartnerProfile(String name) {
    return 'Perfil de $name';
  }

  @override
  String get settingsRelationship => 'Relação';

  @override
  String get meInsights => 'Nossos números';

  @override
  String get meNotificationsAppearance => 'Notificações e aparência';

  @override
  String get privacyTitle => 'Privacidade e dados';

  @override
  String get helpTitle => 'Ajuda e comentários';

  @override
  String get signOut => 'Sair';

  @override
  String get meDemoMode => 'modo demo (neste aparelho)';

  @override
  String get meEditProfile => 'Editar perfil';

  @override
  String get mePlusActive => 'O Duosy Plus está ativo';

  @override
  String get mePlusGet => 'Assinar o Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'Compartilhado com $name';
  }

  @override
  String get mePlusPitch =>
      'Envios ilimitados, todos os pacotes, todas as memórias — para vocês dois';

  @override
  String get settingsRelationshipRow =>
      'Tipo de relação, apelidos e aniversário';

  @override
  String get settingsCouple => 'Casal';

  @override
  String get settingsBestFriends => 'Melhores amigos';

  @override
  String get settingsNicknameFriends => 'Apelido, amigos desde';

  @override
  String get settingsNicknameCouple => 'Apelido, juntos desde';

  @override
  String get settingsNotifications => 'Notificações';

  @override
  String get settingsTaps => 'Toques de “pensando em você”';

  @override
  String get settingsDailyQuestion => 'Pergunta do dia';

  @override
  String get settingsChat => 'Chat e boa-noite';

  @override
  String get settingsReminders => 'Lembretes da planta e do calendário';

  @override
  String get settingsPhotos => 'Fotos, notas e desenhos';

  @override
  String get settingsPhotosHint =>
      'Sempre chegam ao seu widget. Mude o som nas configurações do Android.';

  @override
  String get settingsAlwaysOn => 'Sempre ativado';

  @override
  String get settingsQuietHours => 'Horário silencioso';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · o widget continua atualizando em silêncio';
  }

  @override
  String get settingsQuietOff => 'Pausar as notificações à noite';

  @override
  String get settingsFrom => 'De';

  @override
  String get settingsTo => 'Até';

  @override
  String get settingsQuietStartSame => 'Escolha um início diferente do fim';

  @override
  String get settingsQuietEndSame => 'Escolha um fim diferente do início';

  @override
  String get settingsAllowNotifications => 'Permitir notificações';

  @override
  String get settingsAndroidPermission => 'Permissão do Android';

  @override
  String get settingsNotificationsOn => 'As notificações estão ativadas';

  @override
  String get settingsNotificationsOff =>
      'As notificações estão desativadas. Você pode ativá-las aqui quando quiser.';

  @override
  String get settingsTurnOnAllow =>
      'Ative “Permitir notificações” para o Duosy';

  @override
  String get settingsEnableInAndroid =>
      'Ativar as notificações nas configurações do Android';

  @override
  String get settingsCallPopup => 'Janela de chamada recebida';

  @override
  String get settingsCallPopupHint =>
      'Deixe as chamadas aparecerem por cima da tela';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSheetHint =>
      'Para o Duosy neste celular. Sua pessoa mantém o idioma dela.';

  @override
  String get settingsLanguagePhone => 'Igual ao celular';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsTextSize =>
      'O tamanho do texto segue a configuração de fonte do Android.';

  @override
  String get signOutTitle => 'Sair da conta?';

  @override
  String get signOutBody =>
      'Seus widgets vão mostrar “Abra o Duosy para conectar” até você entrar de novo.';

  @override
  String get deleteTitle => 'Excluir sua conta?';

  @override
  String get deleteBody =>
      'Isso exclui para sempre seu perfil, tudo o que você enviou e sua conexão. Não dá para desfazer.';

  @override
  String get deleteOk => 'Excluir para sempre';

  @override
  String get deleteProgress =>
      'Excluindo sua conta… Isso pode levar alguns minutos.';

  @override
  String get exportBusy =>
      'Sua exportação ainda está sendo feita. Ela abre quando estiver pronta.';

  @override
  String get exportStarted =>
      'Fazendo sua exportação… Pode levar alguns minutos. Ela abre quando estiver pronta.';

  @override
  String get exportEmpty => 'Ainda não há nada para exportar';

  @override
  String get exportShareText => 'Exportação de memórias do Duosy';

  @override
  String get privacyOnPhone => 'Neste celular';

  @override
  String get privacyAppLock => 'Bloqueio do app';

  @override
  String get privacyAppLockHint => 'Pedir um PIN para abrir o Duosy';

  @override
  String get privacyYourMemories => 'Suas memórias';

  @override
  String get privacyExport => 'Exportar nossas memórias';

  @override
  String get privacyExportHint => 'Fotos + um arquivo JSON';

  @override
  String privacyUnpair(String name) {
    return 'Desconectar de $name';
  }

  @override
  String get privacyUnpairHint =>
      'As memórias em comum são excluídas após 7 dias';

  @override
  String privacyUnpairTitle(String name) {
    return 'Desconectar de $name?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Suas memórias, perguntas, contagens e a planta são excluídas após 7 dias. Até lá, vocês dois ainda podem exportar tudo ou se conectar de novo para manter tudo. $name vai receber um aviso.';
  }

  @override
  String get privacyUnpairOk => 'Desconectar';

  @override
  String get privacyAccount => 'Conta';

  @override
  String get privacyDelete => 'Excluir minha conta';

  @override
  String get privacyDeleteHint => 'Para sempre, com tudo o que você enviou';

  @override
  String get privacyLegal => 'Informações legais';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get privacyTerms => 'Termos de uso';

  @override
  String get privacyByDesign => 'Privado desde a concepção';

  @override
  String privacyPromise(String name) {
    return 'Sem perfis públicos, sem busca, sem estranhos. Só você e $name veem o que compartilham. Os dados de localização das fotos são removidos. Os dados são criptografados em trânsito e em repouso (não de ponta a ponta).';
  }

  @override
  String get privacyNoStrangers => 'Sem estranhos';

  @override
  String get privacyNoLocation => 'Fotos sem localização';

  @override
  String get privacyEncrypted => 'Criptografado';

  @override
  String get helpCommon => 'Perguntas frequentes';

  @override
  String get helpFastQ => 'Em quanto tempo as fotos chegam?';

  @override
  String get helpFastA =>
      'Normalmente em poucos segundos. Alguns celulares atrasam o trabalho em segundo plano para economizar bateria — veja “O widget não atualiza?”.';

  @override
  String get helpPlusQ => 'O Duosy Plus é compartilhado?';

  @override
  String get helpPlusA =>
      'Sim. Uma assinatura vale para vocês dois. Se vocês se desconectarem, o Plus fica com quem comprou.';

  @override
  String get helpConnectQ => 'Como a gente se conecta?';

  @override
  String get helpConnectA =>
      'Uma pessoa toca em “Convidar sua pessoa” e envia o código de 6 caracteres (ou o link). A outra toca em “Tenho um código” e digita. Vocês se conectam assim que o código é aceito, como casal ou como melhores amigos, conforme a escolha de quem convidou. Dá para mudar o tipo de relação depois em Configurações → Relação.';

  @override
  String get helpStreakQ => 'O que conta para a sequência?';

  @override
  String get helpStreakA =>
      'Enviar algo, um toque de coração ou responder à pergunta do dia. Um dia conta quando os dois fazem alguma coisa.';

  @override
  String get helpChangeQ => 'Posso trocar de pessoa?';

  @override
  String get helpChangeA =>
      'Desconecte em Privacidade e dados e depois convide outra pessoa.';

  @override
  String get helpTouch => 'Fale com a gente';

  @override
  String get helpReport => 'Relatar um problema';

  @override
  String get helpReportHint => 'Conte o que deu errado';

  @override
  String get helpRate => 'Avaliar o Duosy';

  @override
  String get helpRateHint => 'Isso ajuda muito a gente a crescer';

  @override
  String get helpHeroTitle => 'Como podemos ajudar?';

  @override
  String get helpHeroBody =>
      'Respostas rápidas abaixo, ou escreva para nós. Lemos todas as mensagens.';

  @override
  String get widgetHelpRefresh => 'Atualizar meus widgets agora';

  @override
  String get widgetHelpRefreshed => 'Widgets atualizados';

  @override
  String get widgetHelpStuck =>
      'Ainda travado? Remova o widget e adicione de novo, ou reinicie o celular. Abrir o Duosy sempre atualiza o widget.';

  @override
  String get widgetHelpNote =>
      'Alguns celulares pausam apps em segundo plano para economizar bateria, e isso pode atrasar seu widget. Estes passos resolvem na maioria dos aparelhos:';

  @override
  String get chatHeads => 'Bolhas de chat';

  @override
  String get chatHeadsOff =>
      'As mensagens flutuam sobre outros apps, como no Messenger';

  @override
  String get chatHeadsOn =>
      'As mensagens flutuam sobre outros apps · toque para conversar';

  @override
  String get chatHeadsBlocked =>
      'As bolhas estão desativadas para o Duosy · toque em “Permitir”';

  @override
  String get chatHeadsAllow => 'Permitir';

  @override
  String get bubbleNotPaired =>
      'Abra o Duosy para se conectar com sua pessoa primeiro 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Configurações → Bateria → Limites de uso em segundo plano → tire o Duosy de “Apps em suspensão”';

  @override
  String get widgetHelpXiaomiLock => 'Em Recentes, segure o Duosy → bloqueie-o';

  @override
  String get widgetHelpHuaweiManual =>
      'Configurações → Bateria → Início de apps → Duosy → Gerenciar manualmente, ative as três opções';

  @override
  String get widgetHelpPixel => 'Google Pixel e outros';

  @override
  String get homeFindWidgets => 'Você encontra os widgets na aba Eu';

  @override
  String homeLatestFrom(String name) {
    return 'O último de $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString esperando para enviar · vão sair quando a conexão voltar';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Não foi possível enviar sua foto',
      'note': 'Não foi possível enviar sua nota',
      'doodle': 'Não foi possível enviar seu desenho',
      'voice_message': 'Não foi possível enviar sua mensagem de voz',
      'heart_tap': 'Não foi possível enviar seu toque de coração',
      'letter': 'Não foi possível enviar sua carta',
      'surprise': 'Não foi possível enviar sua surpresa',
      'answer': 'Não foi possível enviar sua resposta',
      'snap': 'Não foi possível enviar seu snap',
      'tap': 'Não foi possível enviar seu toque',
      'other': 'Não foi possível enviar sua mensagem',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Não foi possível enviar $countString itens';
  }

  @override
  String get homeMorning => 'Bom dia';

  @override
  String get homeHey => 'Oi';

  @override
  String get homeEvening => 'Boa noite';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return 'Humor de $name: $mood';
  }

  @override
  String homeReady(String name) {
    return 'Vamos ter um bom dia com $name?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Feliz',
      'Loved': 'Com amor',
      'Sleepy': 'Com sono',
      'Sick': 'Doente',
      'Stressed': 'Com estresse',
      'Excited': 'Empolgação',
      'Sad': 'Triste',
      'Busy': 'Na correria',
      'Calm': 'Com calma',
      'Hungry': 'Com fome',
      'Cold': 'Com frio',
      'Tired': 'Com cansaço',
      'other': 'Feliz',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Sequência';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Planta';

  @override
  String get homePlantWilted => 'precisa de carinho';

  @override
  String get homePlantOf => 'de 8 crescidas';

  @override
  String get homeCountdown => 'Contagem';

  @override
  String get homeNextUp => 'A seguir';

  @override
  String get homeNextDate => 'Próx. encontro';

  @override
  String get homeToday => 'Hoje';

  @override
  String get homeAddOne => 'adicionar';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias restantes',
      one: 'dia restante',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Você e $name';
  }

  @override
  String get homeSendPhoto => 'Envie uma foto';

  @override
  String homeSendPhotoHint(String name) {
    return 'Chega na tela inicial de $name';
  }

  @override
  String get homeAnswerToday => 'Responda à pergunta de hoje';

  @override
  String get homeNewQuestion => 'Uma nova toda manhã';

  @override
  String get homeSendTap => 'Envie um toque de coração';

  @override
  String get homeSendTapHint => 'Uma vibração suave que diz “pensando em você”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name vai sentir isso $emoji';
  }

  @override
  String get homeProgress => 'Progresso de hoje';

  @override
  String get homeAllDone => 'Tudo pronto 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Faltam $countString';
  }

  @override
  String homeNext(String title) {
    return 'A seguir: $title';
  }

  @override
  String get homeRituals => 'Rituais de hoje';

  @override
  String get homeWidgetNudge =>
      'Adicione o widget do Duosy à sua tela inicial e não perca nada';

  @override
  String homeWaitingPhoto(String name) {
    return 'Esperando a primeira foto de $name';
  }

  @override
  String get homeSendFirst => 'Que tal enviar uma primeiro?';

  @override
  String get homeSecret => 'Admiração secreta';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'O último de $name. $caption. Abra para responder';
  }

  @override
  String get homeReply => 'Responder';

  @override
  String homeTapSent(String label, String emoji) {
    return 'Você enviou “$label” $emoji';
  }

  @override
  String get homeHeartTap => 'Toque de coração';

  @override
  String get homeLoveTap => 'Toque de amor';

  @override
  String homeThinkingOf(String name) {
    return 'Pensando em $name?';
  }

  @override
  String get homeTapHint => 'Toque no coração ou envie uma mensagenzinha';

  @override
  String homeTapSpoken(String name) {
    return 'Enviar um toque de “pensando em você” para $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Coração',
      'thinking': 'Pensando em você',
      'miss': 'Saudade',
      'hug': 'Abraço',
      'kiss': 'Beijo',
      'proud': 'Que orgulho',
      'love': 'Te amo',
      'other': 'Coração',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name não para de pensar em você',
      'miss': '$name está com muita saudade de você',
      'hug': '$name te enviou um abraço bem apertado',
      'kiss': '$name te enviou um beijo',
      'proud': '$name tem muito orgulho de você',
      'love': '$name te ama',
      'other': '$name está pensando em você',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'Os dois responderam — toque para ver! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'Esperando $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name respondeu. Sua vez!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Responda para liberar a resposta de $name';
  }

  @override
  String get homeQuestionOfDay => 'Pergunta do dia';

  @override
  String get homeChat => 'Chat';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chat, $countString não lidas';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name deu boa-noite 💤';
  }

  @override
  String get homeGoodnight => 'Ritual de boa-noite';

  @override
  String get homeGoodnightHint => 'Conte o melhor momento do seu dia';

  @override
  String homeLetterOpened(String name) {
    return 'Uma carta de $name acabou de abrir';
  }

  @override
  String homeSurprise(String name) {
    return '$name te enviou uma surpresa';
  }

  @override
  String homeReason(String name) {
    return 'O motivo de hoje de $name chegou';
  }

  @override
  String get homeTapOpen => 'Toque para abrir';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Toque para abrir · mais $countString esperando';
  }

  @override
  String get homeOnThisDay => 'Neste dia';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Há $countString anos',
      one: 'Há 1 ano',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'agora mesmo';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'há $countString min';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'há $countString h';
  }

  @override
  String get agoYesterday => 'Ontem';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'há $countString d';
  }

  @override
  String get popupShow => 'Mostrar eventos na tela';

  @override
  String get popupShowHint =>
      'Para cada um abrir sozinho na hora certa, até na tela de bloqueio. Toque para permitir.';

  @override
  String get popupAlarms => 'Permitir alarmes';

  @override
  String get popupAlarmsHint =>
      'Para seus eventos abrirem e tocarem na hora certa neste celular. Toque para permitir.';

  @override
  String get popupLater => 'Você ainda pode ativar isso pelo calendário';

  @override
  String get popupAlarmTitle => 'Veja seu alarme quando ele tocar';

  @override
  String get popupMissTitle => 'Não perca nunca';

  @override
  String get popupAlarmBody =>
      'Ele pode abrir na tela, mesmo com o celular bloqueado, para você desligar ou pedir que toque de novo mais tarde.';

  @override
  String get popupMissBody =>
      'Na hora certa, o Duosy pode abrir o evento na tela, até sobre outros apps ou com o celular bloqueado. Sem som.';

  @override
  String get popupOverlayStep =>
      'As configurações do celular abrem em seguida: encontre o Duosy, ative “Permitir sobreposição a outros apps” e volte.';

  @override
  String get popupExactTitle => 'Na hora exata';

  @override
  String get popupExactBody =>
      'Para seus eventos abrirem e tocarem no minuto certo. As configurações do celular abrem em seguida: ative “Permitir alarmes e lembretes” para o Duosy e volte.';

  @override
  String get popupOpenSettings => 'Abrir configurações';

  @override
  String get popupNoSettings =>
      'Não foi possível abrir as Configurações. Abra você mesmo e procure o Duosy em Apps.';

  @override
  String get introBadge => 'Widget para casais e besties';

  @override
  String get introHomeTitle => 'Direto na tela inicial da sua pessoa';

  @override
  String get introHomeBody =>
      'Envie uma foto, nota ou desenho que aparece direto no widget.';

  @override
  String get introTwoTitle => 'Para casais e besties';

  @override
  String get introTwoBody =>
      'Contagens, sequências, uma planta em comum e perguntas diárias, feitos para dois.';

  @override
  String get introPrivateTitle => 'Privado, só para dois';

  @override
  String get introPrivateBody =>
      'Sem estranhos, sem perfis públicos. Só você e sua pessoa.';

  @override
  String get introSkip => 'Pular';

  @override
  String get introStart => 'Começar';

  @override
  String get introNext => 'Avançar';

  @override
  String get introNewNote => 'NOVA NOTA';

  @override
  String get introThinking => 'Pensando\nem você';

  @override
  String get introSent => 'Enviado';

  @override
  String get introCountdown => 'CONTAGEM';

  @override
  String get introDaysToGo => 'dias para';

  @override
  String get introStreak => 'SEQUÊNCIA';

  @override
  String get introDaysRow => 'dias seguidos';

  @override
  String get introPlant => 'NOSSA PLANTA';

  @override
  String get introWatered => 'Regada\nhoje';

  @override
  String get introQuestion => 'PERGUNTA DO DIA';

  @override
  String get introQuestionSample => 'O que te fez sorrir hoje?';

  @override
  String get emailTypeFirst =>
      'Digite seu e-mail primeiro e depois toque em “Esqueceu a senha?”';

  @override
  String get emailResetSent =>
      'Se esse e-mail tiver uma conta, um link está a caminho. Veja também o spam.';

  @override
  String get commonBack => 'Voltar';

  @override
  String get emailCreateTitle => 'Crie sua conta';

  @override
  String get emailSignInTitle => 'Entrar com e-mail';

  @override
  String get emailCreateHint =>
      'Vamos enviar um link para confirmar seu e-mail. Você já pode começar.';

  @override
  String get emailSignInHint =>
      'Já usou o Google antes? Volte e toque em Continuar com o Google.';

  @override
  String get emailEmail => 'E-mail';

  @override
  String get emailPassword => 'Senha';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Pelo menos $countString caracteres';
  }

  @override
  String get emailShow => 'Mostrar';

  @override
  String get emailHide => 'Ocultar';

  @override
  String get emailCreate => 'Criar conta';

  @override
  String get emailSignIn => 'Entrar';

  @override
  String get emailBusy =>
      'Preparando sua conta. Isso pode levar até um minuto.';

  @override
  String get emailHave => 'Já tem uma conta? Entre';

  @override
  String get emailNew => 'É a sua primeira vez? Crie uma conta';

  @override
  String get emailForgot => 'Esqueceu a senha?';

  @override
  String get welcomeAddGoogle => 'Adicione uma conta Google';

  @override
  String get welcomeAddGoogleBody =>
      'Ainda não há uma conta Google neste celular. Adicione uma nas configurações, volte e toque em Continuar com o Google.';

  @override
  String get welcomeAddAccount => 'Adicionar conta';

  @override
  String get welcomeOpenSettings =>
      'Abra Configurações › Contas › Adicionar conta › Google';

  @override
  String get welcomeTitle => 'Sua pessoa favorita,\nbem na sua tela\ninicial';

  @override
  String get welcomeBody =>
      'Envie fotos, notas e desenhos que aparecem no widget em segundos. Para casais e melhores amigos.';

  @override
  String get welcomeGoogle => 'Continuar com o Google';

  @override
  String get welcomeDemo =>
      'Modo demo: sua conta fica neste aparelho e uma pessoa simulada se junta a você.';

  @override
  String get welcomeAgree => 'Ao continuar, você aceita nossos ';

  @override
  String get welcomeTerms => 'Termos';

  @override
  String get welcomeAnd => ' e a ';

  @override
  String get welcomePrivacy => 'Política de Privacidade';

  @override
  String get welcomeAge => '. Só para maiores de 18.';

  @override
  String get welcomeEmail => 'Entrar ou criar conta com e-mail';

  @override
  String get welcomeMissYou => 'Saudade!';

  @override
  String get profileName => 'Seu nome';

  @override
  String get profileHint => 'ex.: Dani';

  @override
  String get profileSave => 'Salvar';

  @override
  String get profileTitle => 'Como sua pessoa deve te chamar?';

  @override
  String get profileShows => 'Aparece no widget dela.';

  @override
  String get profileContinue => 'Continuar';

  @override
  String get profileDelete => 'Excluir conta';

  @override
  String get profilePhoto => 'Mudar foto';

  @override
  String get profileTapPhoto => 'Toque na foto para mudar';

  @override
  String get profileAge => 'Confirmo que tenho 18 anos ou mais';

  @override
  String connectedTitle(String name) {
    return 'Você e $name se conectaram!';
  }

  @override
  String get connectedBody =>
      'Agora adicione o widget do Duosy para as fotos chegarem direto à sua tela inicial.';

  @override
  String get connectedSetUp => 'Configurar meu widget';

  @override
  String askNotifyTitle(String name) {
    return 'Saiba quando $name pensa em você';
  }

  @override
  String askNotifyBody(String name) {
    return 'Só avisamos sobre coisas de $name: fotos novas, toques de coração, respostas reveladas e a planta de vocês. Dá para ajustar quando quiser.';
  }

  @override
  String get askNotifyOn => 'Ativar notificações';

  @override
  String get commonNotNow => 'Agora não';

  @override
  String get askNotifySample => 'Nova foto 📸';

  @override
  String get pairWho => 'Com quem você vai se conectar?';

  @override
  String get pairWhoHint =>
      'O Duosy é só para dois. Dá para mudar isso depois.';

  @override
  String get pairPartner => 'Meu amor';

  @override
  String get pairPartnerHint =>
      'Modo casal — bilhetes de amor, perguntas picantes, aniversários';

  @override
  String get pairFriend => 'Minha melhor amizade';

  @override
  String get pairFriendHint =>
      'Modo melhores amigos — piadas internas, perguntas de BFF, viagens';

  @override
  String pairSaveMemories(String name) {
    return 'Salve suas memórias com $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Elas serão excluídas depois de $date. Exporte suas fotos e respostas antes disso.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Elas serão excluídas depois de $date. Exporte suas fotos e respostas antes disso ou conecte-se de novo com $name para recuperar tudo.';
  }

  @override
  String get pairExport => 'Exportar memórias';

  @override
  String get pairTheyAre => 'Essa pessoa é… (opcional)';

  @override
  String get pairHow =>
      'Uma pessoa envia um código de convite e a outra digita. Só isso, vocês estão conectados.';

  @override
  String get pairInvite => 'Convidar sua pessoa';

  @override
  String get pairHaveCode => 'Tenho um código';

  @override
  String pairInviteYour(String label) {
    return 'Convidar: $label';
  }

  @override
  String get pairInviteHint =>
      'Envie este código (ou o link). Quando ele for digitado no Duosy, vocês estarão conectados.';

  @override
  String get pairInviteFailed => 'Não foi possível criar seu código de convite';

  @override
  String get commonTryAgain => 'Tentar de novo';

  @override
  String get pairYourCode => 'Seu código';

  @override
  String pairCodeSpoken(String code) {
    return 'Código de convite $code';
  }

  @override
  String get pairCodeCopied => 'Código copiado';

  @override
  String get pairCopyCode => 'Copiar código';

  @override
  String get pairNewCode => 'Gerar um novo código';

  @override
  String get pairShareLink => 'Compartilhar link do convite';

  @override
  String pairShareText(String link, String code) {
    return 'Vem comigo para o Duosy 👋 e vamos enviar coisas para a tela inicial um do outro: $link (código $code)';
  }

  @override
  String get pairWaiting => 'Esperando sua pessoa entrar…';

  @override
  String get pairDemoJoin =>
      'Modo demo: uma pessoa simulada vai entrar em alguns segundos.';

  @override
  String get pairEnterCode => 'Digite o código da sua pessoa';

  @override
  String get pairDemoCode =>
      'Modo demo: quaisquer 6 caracteres conectam você a uma pessoa simulada.';

  @override
  String get pairFindCode =>
      'Ele está no app Duosy da sua pessoa, em “Convidar sua pessoa”.';

  @override
  String get pairInviteCode => 'Código de convite';

  @override
  String get pairConnect => 'Conectar';

  @override
  String get pairExpired => 'Este código expirou';

  @override
  String get pairExpiresMinute => 'Expira em um minuto';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Expira em $countString minutos';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Expira em $countString horas';
  }

  @override
  String tutorialSpoken(String name) {
    return 'A tela inicial de um celular com uma foto de $name no widget do Duosy';
  }

  @override
  String get tutorialSentPhoto => 'enviou uma foto';

  @override
  String get tutorialNow => 'agora';

  @override
  String get tutorialPutBefore => 'Coloque ';

  @override
  String get tutorialPutAfter => ' na sua tela inicial';

  @override
  String get tutorialSetBefore => 'Tudo pronto! ';

  @override
  String get tutorialSetAfter => ' está na sua tela inicial';

  @override
  String get tutorialSetBody =>
      'Agora tudo o que você receber aparece ali, sem abrir nenhum app.';

  @override
  String get tutorialPutBody =>
      'O widget é o coração do Duosy. Tudo o que você receber aparece aqui na hora.';

  @override
  String get tutorialOrPlace => 'Ou coloque você mesmo';

  @override
  String get tutorialHow => 'Como adicionar';

  @override
  String get tutorialBigger => 'Quer fotos maiores?';

  @override
  String get tutorialBiggerHint => 'Segure o widget e arraste as bordas.';

  @override
  String get tutorialAdd => 'Adicionar à tela inicial';

  @override
  String get commonDone => 'Concluído';

  @override
  String get tutorialLater => 'Faço isso depois';

  @override
  String get stepHold => 'Segure';

  @override
  String get stepHoldHint => 'um espaço vazio da tela inicial';

  @override
  String get stepFind => 'Encontre';

  @override
  String get stepFindHint => '“Duosy” em Widgets';

  @override
  String get stepDrop => 'Solte';

  @override
  String get stepDropHint => 'o widget de foto no lugar';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Depois de ver',
      'day': '24 horas',
      'week': '7 dias',
      'month': '1 mês',
      'year': '1 ano',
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
      'month': '1 mês',
      'year': '1 ano',
      'other': 'Não',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'depois de ver',
      'day': '24 horas',
      'week': '7 dias',
      'month': '1 mês',
      'year': '1 ano',
      'other': 'desativado',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (padrão)';
  }

  @override
  String get chatYou => 'Você';

  @override
  String get chatTtlTitle => 'Mensagens temporárias';

  @override
  String get chatTtlFirst =>
      'As novas mensagens somem depois desse tempo, para vocês dois. Depois que você definir, só você pode mudar.';

  @override
  String get chatTtlMine =>
      'As novas mensagens somem depois desse tempo, para vocês dois. Só você pode mudar.';

  @override
  String chatTtlTheirs(String name) {
    return '$name definiu isso, então só $name pode mudar. Escolha uma opção para pedir a $name.';
  }

  @override
  String get chatTtlViewedHint =>
      'Depois de ver: some quando a mensagem foi vista e o chat foi fechado.';

  @override
  String chatTtlAsked(String name) {
    return 'Pedido enviado a $name. Muda quando $name aceitar.';
  }

  @override
  String get chatSendPhoto => 'Enviar uma foto';

  @override
  String chatSendPhotoHint(String name) {
    return 'Ela aparece no seu chat com $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aberto $countString vezes de $limit',
      one: 'Aberto uma vez de $limit',
      zero: 'Ainda não aberto, de $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Este snap não existe mais';

  @override
  String get chatPhotoLocked => 'Você já viu esta foto. Está bloqueada 🔒';

  @override
  String get chatSavedPhotos => 'Salva nas suas fotos';

  @override
  String get chatMicOff => 'Ative o microfone para enviar mensagens de voz';

  @override
  String get chatRecordFailed => 'Não foi possível começar a gravar';

  @override
  String get chatHoldLonger => 'Segure um pouco mais para gravar';

  @override
  String get chatSavedToast => 'Salva. Esta mensagem não vai sumir';

  @override
  String chatUnsaved(String what) {
    return 'Não está mais salva. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Ela some em $label';
  }

  @override
  String get chatGoesSeen => 'Ela some depois de ser vista';

  @override
  String get chatStays => 'Ela fica até você excluir';

  @override
  String chatDownloadNote(String name) {
    return '$name vai saber se você baixar a foto';
  }

  @override
  String get chatReply => 'Responder';

  @override
  String get chatCopy => 'Copiar';

  @override
  String get chatDownload => 'Baixar';

  @override
  String get chatSave => 'Salvar';

  @override
  String get chatUnsave => 'Não salvar';

  @override
  String get chatDelete => 'Excluir';

  @override
  String get chatCopied => 'Copiado';

  @override
  String get chatMoreReactions => 'Mais reações';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Excluir $countString mensagens?';
  }

  @override
  String get chatRemoveLine => 'Remover esta linha?';

  @override
  String get chatDeleteOne => 'Excluir esta mensagem?';

  @override
  String get chatRemoveForMe => 'Remover para mim';

  @override
  String get chatDeleteForMe => 'Excluir para mim';

  @override
  String chatStillHasMany(String name) {
    return '$name ainda as tem';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name ainda a tem';
  }

  @override
  String get chatDeleteBoth => 'Excluir para nós dois';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mensagens excluídas para você';
  }

  @override
  String get chatDeletedOne => 'Excluída para você';

  @override
  String get chatUndo => 'Desfazer';

  @override
  String get chatStopChoosing => 'Parar de selecionar';

  @override
  String get chatDeleteMessages => 'Excluir mensagens';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Excluir ($countString)';
  }

  @override
  String get chatTyping => 'digitando…';

  @override
  String get chatJustTwo => 'Só vocês dois';

  @override
  String get chatAudioCall => 'Chamada de voz';

  @override
  String get chatOpenInDuosy => 'Abrir no Duosy';

  @override
  String get chatReplyingSelf => 'Respondendo a você';

  @override
  String chatReplyingTo(String name) {
    return 'Respondendo a $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Mensagem para $name';
  }

  @override
  String get chatRecordVoice => 'Gravar uma mensagem de voz';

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
      'mineOwn': 'Você capturou a tela do próprio conteúdo: $what',
      'mineTheirs': 'Você capturou a tela: $what de $name',
      'theirsOwn': '$name capturou a tela do próprio conteúdo: $what',
      'other': '$name capturou a tela do seu conteúdo: $what',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Você gravou a tela do próprio conteúdo: $what',
      'mineTheirs': 'Você gravou a tela: $what de $name',
      'theirsOwn': '$name gravou a tela do próprio conteúdo: $what',
      'other': '$name gravou a tela do seu conteúdo: $what',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Você salvou sua própria foto',
      'mineTheirs': 'Você salvou a foto de $name',
      'theirsOwn': '$name salvou a própria foto',
      'other': '$name salvou sua foto',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Você fez uma captura de tela',
      'recording': 'Você gravou a tela',
      'saved': 'Você salvou uma foto',
      'ttlOff': 'Você desativou a exclusão automática',
      'ttlAskOff': 'Você pediu para desativar a exclusão automática',
      'other': 'Você manteve a exclusão automática como está',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name fez uma captura de tela',
      'recording': '$name gravou a tela',
      'saved': '$name salvou uma foto',
      'ttlOff': '$name desativou a exclusão automática',
      'ttlAskOff': '$name pediu para desativar a exclusão automática',
      'other': '$name manteve a exclusão automática como está',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Você definiu a exclusão automática: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name definiu a exclusão automática: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Você pediu exclusão automática: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name pediu exclusão automática: $choice';
  }

  @override
  String get chatCallNotConnected => 'A chamada não conectou';

  @override
  String get chatCallNoAnswer => 'Chamada · Sem resposta';

  @override
  String get chatCallMissed => 'Chamada perdida';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name recusou a chamada';
  }

  @override
  String get chatCallYouDeclined => 'Você recusou a chamada';

  @override
  String chatCallYou(String length) {
    return 'Você ligou · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name ligou · $length';
  }

  @override
  String get chatUpdateApp => 'Atualize o app para ver isto';

  @override
  String get chatCallAgain => 'Ligar de novo';

  @override
  String get chatCallBack => 'Retornar';

  @override
  String get chatView => 'Ver';

  @override
  String get chatTtlChanged => '✓ Alterado';

  @override
  String chatTtlTheyKept(String name) {
    return '$name manteve';
  }

  @override
  String get chatTtlYouKept => 'Você manteve';

  @override
  String chatTtlTheyOff(String name) {
    return '$name desativou';
  }

  @override
  String get chatTtlYouOff => 'Você desativou';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name escolheu $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Você escolheu $choice';
  }

  @override
  String get chatTtlReplaced => 'Substituído';

  @override
  String get chatDecline => 'Recusar';

  @override
  String get chatAccept => 'Aceitar';

  @override
  String chatWaitingFor(String name) {
    return 'Esperando $name';
  }

  @override
  String get chatNotChanged => 'Não alterado';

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
      other: 'restam $countString visualizações',
      one: 'resta 1 visualização',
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
      other: '$countString vezes',
      two: 'duas vezes',
      one: 'uma vez',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Entregue';

  @override
  String chatDeliveredOpens(String times) {
    return 'Entregue · abre $times';
  }

  @override
  String get chatOpened => 'Aberto';

  @override
  String get chatSeenLocked => 'Vista · bloqueada';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Vista $seen/$limit · bloqueada';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Vista $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit vistas · $left';
  }

  @override
  String get chatTapDownload => 'Toque para baixar';

  @override
  String get chatDownloadsOnline => 'Baixa quando você tiver conexão';

  @override
  String chatLoadingPct(String percent) {
    return 'Carregando… $percent%';
  }

  @override
  String get chatLoading => 'Carregando…';

  @override
  String get chatTapView => 'Toque para ver';

  @override
  String get chatTapViewPhoto => 'Toque para ver a foto';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString fotos não foram enviadas · toque para tentar de novo',
      one: '1 foto não foi enviada · toque nela para tentar de novo',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'Esperando a internet';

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
  String get chatRemove => 'Remover';

  @override
  String get chatStopSending => 'Parar de enviar';

  @override
  String chatTapRetry(String error) {
    return '$error · Toque para tentar de novo';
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
      'voice': '🎤 Mensagem de voz',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Mensagem excluída';

  @override
  String get chatSaved => 'Salva';

  @override
  String get chatSeen => 'Vista';

  @override
  String chatTtlTip(String label) {
    return 'Mensagens temporárias: $label';
  }

  @override
  String get chatCancelReply => 'Cancelar resposta';

  @override
  String get chatSendSnapTip => 'Enviar um snap que some';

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
  String get chatSaveToPhone => 'Salvar no celular';

  @override
  String get chatKept =>
      'As mensagens ficam salvas. Toque para que elas sumam.';

  @override
  String get chatGoViewed =>
      'As mensagens somem depois de vistas e com o chat fechado.';

  @override
  String chatGoAfter(String label) {
    return 'As mensagens somem depois de $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Oi, meu bem 💜';

  @override
  String get chatStarterThinking => 'Pensando em você 🥰';

  @override
  String get chatStarterDay => 'Como está o seu dia?';

  @override
  String get chatStarterHeyFriend => 'E aí? 👋';

  @override
  String get chatStarterGuess => 'Adivinha o que aconteceu 😄';

  @override
  String chatSayHi(String name) {
    return 'Diga oi para $name';
  }

  @override
  String get chatOnlyTwo => 'Só vocês dois. Ninguém mais pode ver este chat.';

  @override
  String get chatNewest => 'Mensagens mais recentes';

  @override
  String get snapNoCamera => 'Este celular não tem câmera';

  @override
  String get snapAllowCamera =>
      'Permita a câmera nas Configurações para enviar um snap';

  @override
  String get snapAllowMic =>
      'Permita o microfone nas Configurações para enviar um snap';

  @override
  String get snapCameraFailed => 'Não foi possível iniciar a câmera';

  @override
  String get snapTapStart => 'Toque para começar, toque de novo para parar';

  @override
  String get commonOpenSettings => 'Abrir Configurações';

  @override
  String get commonClose => 'Fechar';

  @override
  String snapSeconds(String seconds) {
    return 'Snap de $seconds s';
  }

  @override
  String get snapStop => 'Parar gravação';

  @override
  String get snapStart => 'Começar gravação';

  @override
  String get snapSwitch => 'Trocar câmera';

  @override
  String get snapTapStop => 'Toque para parar';

  @override
  String snapTapRecord(String seconds) {
    return 'Toque para gravar, até $seconds segundos';
  }

  @override
  String get photoCamera => 'Câmera';

  @override
  String get photoGallery => 'Galeria';

  @override
  String get photoStaysHint => 'Fica no chat como qualquer outra mensagem.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name pode abrir $times e depois ela é bloqueada. Não dá para salvar, e você saberá se houver captura de tela.';
  }

  @override
  String get photoNoLimit => 'Sem limite';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vezes',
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
  String get snapSendTitle => 'Enviar um snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name pode assistir $times e depois ele some. Não dá para salvar, e você saberá se houver captura de tela.';
  }

  @override
  String get snapSend => 'Enviar snap';

  @override
  String get snapOpenFailed => 'Não foi possível abrir. Tente de novo.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap de $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Foto de $name';
  }

  @override
  String get snapLast => 'Última vez, depois some';

  @override
  String get photoLast => 'Última vez, depois bloqueia 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'restam $countString visualizações depois desta',
      one: 'resta 1 visualização depois desta',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · toque para fechar';
  }

  @override
  String get voiceCancel => 'Cancelar gravação';

  @override
  String get voiceSend => 'Enviar mensagem de voz';

  @override
  String get voiceFailed => 'Não foi possível reproduzir essa mensagem de voz';

  @override
  String get voicePause => 'Pausar';

  @override
  String get voicePlay => 'Reproduzir mensagem de voz';

  @override
  String voiceSpeed(String speed) {
    return 'Velocidade de reprodução $speed';
  }

  @override
  String get cameraOffTitle => 'A câmera está desativada para o Duosy';

  @override
  String get cameraOffBody =>
      'Ative a câmera para o Duosy nas Configurações para tirar uma foto.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name reagiu com $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name também reagiu com $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'Remover a reação $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'Reagir com $emoji';
  }

  @override
  String get replyLove => 'Amei 😍';

  @override
  String get replyMissFriend => 'Saudade 🤗';

  @override
  String get replyMissCouple => 'Saudade 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Me liga? 📞';

  @override
  String get replyAww => 'Own 🥺';

  @override
  String get replySame => 'Eu também! ✨';

  @override
  String get sendQueued =>
      'Sem conexão. Vai ser enviado sozinho quando a conexão voltar 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Enviado para $name $emoji';
  }

  @override
  String get replyFromSecret => 'De uma admiração secreta 🕵️';

  @override
  String replyFrom(String name) {
    return 'De $name';
  }

  @override
  String get replyNothing => 'Nada ainda';

  @override
  String get replyNothingHint =>
      'Quando você receber algo, vai aparecer aqui e no seu widget.';

  @override
  String get replyQuick => 'Resposta rápida';

  @override
  String get replyHeart => 'Enviar um coração';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Besties',
      'Love': 'Amor',
      'Fun': 'Diversão',
      'Cozy': 'Aconchego',
      'other': 'Da estação',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Outra foto';

  @override
  String get sendAnotherHint => 'As figurinhas e a legenda ficam.';

  @override
  String get sendLocationBuild =>
      'A localização não está pronta nesta versão — pare o app e execute de novo.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Não foi possível abrir a câmera ou a localização ($error).';
  }

  @override
  String get sendLocationNotFound =>
      'Não encontramos sua localização. Tente de novo.';

  @override
  String get sendAnonymous =>
      'Enviado em segredo 🕵️ Revele em Memórias quando quiser';

  @override
  String sendDone(String name, String emoji) {
    return 'Enviado para o widget de $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Você enviou $countString hoje';
  }

  @override
  String sendLimitAd(String number) {
    return 'Tenha envios ilimitados com o Duosy Plus — para vocês dois. Ou assista a um anúncio curto e ganhe +$number hoje.';
  }

  @override
  String get sendLimitTomorrow =>
      'Tenha envios ilimitados com o Duosy Plus — para vocês dois. Ou envie mais amanhã.';

  @override
  String sendWatchAd(String number) {
    return 'Assistir a um anúncio: +$number';
  }

  @override
  String sendUnlocked(String number) {
    return '+$number envios liberados para hoje';
  }

  @override
  String get sendSaveMemories => 'Salvar também em Memórias';

  @override
  String get sendSecret => 'Enviar em segredo 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name só vai saber que foi você quando você revelar';
  }

  @override
  String sendToWidget(String name) {
    return 'Enviar para o widget de $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Restam $left de $total hoje';
  }

  @override
  String get sendNote => 'Nota';

  @override
  String get sendDoodle => 'Desenho';

  @override
  String get sendLocation => 'Localização';

  @override
  String get sendPhotoHint =>
      'Use dois dedos para ajustar, arraste para mover, toque duas vezes para encaixar ou preencher';

  @override
  String get sendStickerHint =>
      'Arraste as figurinhas para mover, use dois dedos para ajustar, segure para remover';

  @override
  String get sendShareMoment => 'Compartilhe um momento';

  @override
  String get sendRotate => 'Girar';

  @override
  String get sendAddSticker => 'Adicionar figurinha';

  @override
  String get sendOtherPhoto => 'Escolher outra foto';

  @override
  String get sendPenSize => 'Tamanho da caneta';

  @override
  String get sendEraser => 'Borracha';

  @override
  String get sendDrawOver => 'Desenhar sobre uma foto';

  @override
  String get sendRemovePhoto => 'Remover foto';

  @override
  String get sendWhere => 'Mostre onde você está';

  @override
  String get sendWhereHint =>
      'Tire uma foto — colocamos nela seu lugar e a hora.';

  @override
  String get sendOpenCamera => 'Abrir câmera';

  @override
  String get sendUpdateLocation => 'Atualizar localização';

  @override
  String get sendRetake => 'Tirar outra foto';

  @override
  String get sendFinding => 'Buscando sua localização…';

  @override
  String get sendNoLocation => 'Localização indisponível';

  @override
  String get sendHere => 'Aqui agora';

  @override
  String get sendPenColour => 'Cor da caneta';

  @override
  String get sendCaption => 'Adicionar legenda';

  @override
  String get sendWriteSweet => 'Escreva algo fofo…';

  @override
  String sendBackground(String name) {
    return 'Fundo $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Redonda',
      'serif': 'Serifa',
      'other': 'Mono',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Memórias';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Foto',
      'note': 'Nota',
      'doodle': 'Desenho',
      'location': 'Localização',
      'other': 'Memória',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha amei isso 😂';

  @override
  String get memStart => 'Seu álbum começa aqui';

  @override
  String get memStartBody =>
      'Tudo o que vocês enviam fica salvo aqui, mês a mês.';

  @override
  String get memSend => 'Enviar algo';

  @override
  String get memAdmirer => 'Uma admiração secreta 🕵️';

  @override
  String get commonShare => 'Compartilhar';

  @override
  String get memTakeBack => 'Recolher';

  @override
  String get memTakeBackTitle => 'Recolher isto?';

  @override
  String memTakeBackBody(String name) {
    return 'Some para vocês dois e do widget de $name.';
  }

  @override
  String get memTakenBack => 'Recolhido';

  @override
  String get memNotFound => 'Não encontrado';

  @override
  String get memYouRevealed => 'Você se revelou 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Sua admiração secreta era $name 💘';
  }

  @override
  String get memGuess => 'De uma admiração secreta… algum palpite? 👀';

  @override
  String get memSentSecret => 'Enviado em segredo · Revele que foi você';

  @override
  String get memRevealTitle => 'Revelar que foi você?';

  @override
  String memRevealBody(String name) {
    return '$name vai descobrir que isto veio de você.';
  }

  @override
  String get memReveal => 'Revelar';

  @override
  String get memRevealed => 'Revelado! 💘';

  @override
  String get calTitle => 'Nosso calendário';

  @override
  String get commonAdd => 'Adicionar';

  @override
  String get calComingUp => 'Em breve';

  @override
  String get calTodayBang => 'Hoje!';

  @override
  String get calNothing => 'Nada planejado';

  @override
  String get calNothingHint => 'Toque para planejar algo juntos 💫';

  @override
  String get calPlanSomething => 'Planejar algo';

  @override
  String get calPrevMonth => 'Mês anterior';

  @override
  String get calNextMonth => 'Próximo mês';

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
  String get calDeleteTitle => 'Excluir?';

  @override
  String calDeleteBody(String title) {
    return '“$title” será removido para vocês dois.';
  }

  @override
  String calUntilIn(String date) {
    return 'até $date';
  }

  @override
  String get calAllDay => 'Dia inteiro';

  @override
  String get calAllDayIn => 'dia inteiro';

  @override
  String get calEveryYearIn => 'todo ano';

  @override
  String get calOnlineIn => 'online';

  @override
  String get calInPersonIn => 'pessoalmente';

  @override
  String calDaysShort(String days) {
    return '$days d';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Excluir $title';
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
      other: 'dias',
      one: 'dia',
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
  String get remindAtTime => 'Na hora';

  @override
  String get remindOnDay => 'No dia';

  @override
  String get remindAtTimeIn => 'na hora';

  @override
  String get remindOnDayIn => 'no dia';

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
      other: '$countString dias antes às $time',
      one: 'No dia anterior às $time',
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
      other: '$countString dias antes às $time',
      one: 'no dia anterior às $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when às $clock';
  }

  @override
  String get remindTitle => 'Avisar antes';

  @override
  String remindNow(String when, String again) {
    return 'Agora: $when, e de novo $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Vocês dois recebem uma notificação, e de novo $again.';
  }

  @override
  String get remindCustom => 'Personalizado';

  @override
  String remindWholeDays(String when) {
    return 'Os avisos de dia inteiro são em dias completos: $when';
  }

  @override
  String get calPickEmoji => 'Escolha um emoji';

  @override
  String get calPickEmojiHint => 'Aparece no calendário e na contagem';

  @override
  String get calPlanWhat => 'Qual é o plano?';

  @override
  String get calChangeEmoji => 'Mudar o emoji';

  @override
  String get calPlaceOnline => 'Link da chamada ou app (opcional)';

  @override
  String get calPlace => 'Onde (opcional)';

  @override
  String get calSetNotes => 'Notas';

  @override
  String get calSetYearly => 'Todo ano';

  @override
  String get calSetCountdown => 'Contagem';

  @override
  String get calMoreDate => 'Notas, repetição, contagem';

  @override
  String get calMoreAll => 'Lugar, notas, repetição, contagem';

  @override
  String get calNameFirst => 'Primeiro dê um nome';

  @override
  String get calHintDate => 'Jantar no Luigi';

  @override
  String get calHintTrip => 'Viagem a Paris';

  @override
  String get calHintCall => 'Ligação longa';

  @override
  String get calHintBirthday => 'Aniversário da Sam';

  @override
  String get calHintOther => 'O que vai rolar?';

  @override
  String get calAddOurs => 'Adicionar ao nosso calendário';

  @override
  String get commonEdit => 'Editar';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Planejar um rolê',
      'other': 'Planejar um encontro',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Adicionar ao calendário';

  @override
  String get calPassed => 'Isso já passou. Toque para mudar.';

  @override
  String calTheirsNote(String theirs) {
    return 'São $theirs. Os avisos chegam para os dois no mesmo momento.';
  }

  @override
  String get calInPerson => 'Pessoalmente';

  @override
  String get calOnline => 'Online';

  @override
  String get calRemindUs => 'Avisar a gente';

  @override
  String get calAlarm => 'Tocar como alarme';

  @override
  String get calAlarmHint => 'Os dois celulares tocam até alguém parar';

  @override
  String calRings(String when) {
    return 'Seus celulares tocam $when, mesmo sem internet.';
  }

  @override
  String calNotified(String when) {
    return 'Vocês dois recebem uma notificação $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Vocês dois recebem uma notificação $when, e de novo $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'No dia, às $clock, também abre nas duas telas, sem som.';
  }

  @override
  String get calOpensTime => 'Na hora, também abre nas duas telas, sem som.';

  @override
  String get calMore => 'Mais opções';

  @override
  String get calRepeats => 'Repete todo ano';

  @override
  String get calRepeatsHint => 'Aniversários, datas especiais';

  @override
  String get calShowCountdown => 'Mostrar como contagem';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'O plano grátis inclui $countString contagens',
      one: 'O plano grátis inclui 1 contagem',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint =>
      'Em destaque no Início e no widget de contagem';

  @override
  String get calNotesHint => 'Notas (opcional)';

  @override
  String get remindTooClose =>
      'Está muito perto: vocês dois serão avisados no dia';

  @override
  String get remindPassed => 'Isso já passou';

  @override
  String get remindHelpOn => 'Avisar a gente no dia';

  @override
  String get remindHelpAt => 'Avisar a gente às';

  @override
  String get remindErrBefore => 'Escolha uma hora antes do evento';

  @override
  String get remindErrMax => 'Escolha até 60 dias antes';

  @override
  String get remindErrPassed => 'Essa hora já passou';

  @override
  String get remindErrMidnight => 'Escolha uma hora depois da meia-noite';

  @override
  String get remindAskDays => 'Quantos dias antes vocês querem o aviso?';

  @override
  String get remindAskLong => 'Quanto tempo antes vocês querem o aviso?';

  @override
  String get remindLongHint => 'Quanto tempo antes';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'minutos',
      'hours': 'horas',
      'other': 'dias',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Escolha até 60 dias';

  @override
  String get remindOrDay => 'Ou escolha um dia e hora';

  @override
  String get remindOrDate => 'Ou escolha uma data e hora';

  @override
  String get commonSet => 'Definir';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Encontro',
      'hangout': 'Rolê',
      'meetup': 'Reencontro',
      'trip': 'Viagem',
      'call': 'Ligação',
      'birthday': 'Aniversário',
      'anniversary': 'Nossa data',
      'other': 'Outro',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'Quando é?';

  @override
  String get whenTime => 'Com horário';

  @override
  String get whenDays => 'Vários dias';

  @override
  String whenFrom(String date) {
    return 'De $date';
  }

  @override
  String whenUntil(String date) {
    return 'Até $date';
  }

  @override
  String get whenHour => 'Hora';

  @override
  String get whenMinute => 'Minuto';

  @override
  String get opensReady => 'Pronta para abrir';

  @override
  String opensWhen(String when) {
    return 'Abre $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Abre para $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'em $minutes min';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'em $countString dias',
      one: 'em 1 dia',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'hoje às $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'amanhã às $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day às $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time no horário da sua pessoa';
  }

  @override
  String get photoAdd => 'Adicionar uma foto';

  @override
  String get photoChange => 'Trocar foto';

  @override
  String get capsuleFailed => 'Não foi possível abrir esta. Tente mais tarde.';

  @override
  String get lettersTitle => 'Cartas do futuro';

  @override
  String get lettersEmpty => 'Escreva para o futuro';

  @override
  String lettersEmptyBody(String name) {
    return 'Sele uma carta, uma foto ou uma promessa para $name. Ela abre no dia que você escolher: um aniversário, uma viagem ou uma terça-feira qualquer.';
  }

  @override
  String get lettersWrite => 'Escrever uma carta';

  @override
  String lettersForYou(String name) {
    return 'Para você, de $name';
  }

  @override
  String letterFrom(String name) {
    return 'Uma carta de $name';
  }

  @override
  String letterFor(String name) {
    return 'Uma carta para $name';
  }

  @override
  String letterOpened(String date) {
    return 'Aberta em $date';
  }

  @override
  String get lettersByYou => 'Escritas por você';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name leu em $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Entregue — esperando $name abrir';
  }

  @override
  String get letterTitleMiss => 'Abra quando sentir minha falta';

  @override
  String get letterTitleSad => 'Abra quando a tristeza bater';

  @override
  String get letterTitleSleep => 'Abra quando não conseguir dormir';

  @override
  String get letterTitleFriends => 'Abra no aniversário da nossa amizade';

  @override
  String get letterTitleCouple => 'Abra no nosso aniversário';

  @override
  String get letterTitleLaugh => 'Abra quando precisar rir';

  @override
  String get letterTitleBirthday => 'Abra no seu aniversário';

  @override
  String get letterTomorrow => 'Amanhã';

  @override
  String get letterInWeek => 'Em uma semana';

  @override
  String get letterInMonth => 'Em um mês';

  @override
  String get letterInYear => 'Em um ano';

  @override
  String get letterOurFriends => 'Aniversário da amizade 👯';

  @override
  String get letterOurCouple => 'Nosso aniversário 💞';

  @override
  String get letterWhenHelp => 'Quando ela deve abrir?';

  @override
  String get letterFuture => 'Escolha um momento no futuro';

  @override
  String get letterChoose => 'Escolha quando ela abre';

  @override
  String letterSealed(String emoji, String when) {
    return 'Selada $emoji abre $when';
  }

  @override
  String get letterEnvelope => 'No envelope';

  @override
  String get letterYours => 'Sua carta';

  @override
  String letterDear(String name) {
    return 'Para $name,';
  }

  @override
  String get letterPhoto => 'Coloque uma foto dentro';

  @override
  String get letterWhen => 'Quando ela abre?';

  @override
  String get letterPickDate => 'Escolher uma data';

  @override
  String get letterSeal => 'Selar a carta';

  @override
  String letterSealHint(String name) {
    return '$name vai ver o envelope, mas não o que há dentro, até abrir.';
  }

  @override
  String get letterTitle => 'Carta';

  @override
  String get letterGone => 'Esta carta não existe mais';

  @override
  String get letterGoneBody =>
      'Ela foi excluída, então não há nada para abrir aqui.';

  @override
  String get letterMe => 'Eu';

  @override
  String letterYoursFor(String name) {
    return 'Sua carta para $name';
  }

  @override
  String get letterDelete => 'Excluir carta';

  @override
  String get letterDeleteTitle => 'Excluir esta carta?';

  @override
  String letterDeleteBody(String name) {
    return '$name não vai receber.';
  }

  @override
  String get letterYou => 'você';

  @override
  String get letterShare => 'Compartilhar esta carta';

  @override
  String get letterNoPeek => 'Sem espiar! 🙈';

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
    return 'Selada até $date';
  }

  @override
  String letterToGo(String left) {
    return 'Faltam $left';
  }

  @override
  String letterWritten(String date) {
    return 'Escrita em $date';
  }

  @override
  String get letterOpen => 'Abrir a carta';

  @override
  String letterShareText(String emoji, String url) {
    return 'Uma carta que esperou o seu dia $emoji\nO Duosy é um app para casais e melhores amigos: escreva uma carta agora e ela abre no dia que você escolher. Experimente com a sua pessoa: $url';
  }

  @override
  String get letterSharePicture => 'Esta é a imagem que as pessoas vão ver';

  @override
  String get plusBanner =>
      'Envios ilimitados e mais com o Duosy Plus — para vocês dois ✨';

  @override
  String get todoNewList => 'Nova lista';

  @override
  String get todoEditList => 'Editar lista';

  @override
  String get todoNewListHint =>
      'Compras, viagem, casa… uma lista para cada coisa';

  @override
  String get todoEditListHint => 'Mude o nome ou escolha outro emoji';

  @override
  String get todoListExample => 'Compras, Viagem…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Salvar lista';

  @override
  String get todoDeleteList => 'Excluir lista';

  @override
  String commonDeleteNamed(String title) {
    return 'Excluir “$title”?';
  }

  @override
  String get todoDeleteListBody =>
      'As tarefas dela também são excluídas, para vocês dois.';

  @override
  String get todoTitle => 'Nossas tarefas';

  @override
  String get todoNewTask => 'Nova tarefa';

  @override
  String get todoEditTask => 'Editar tarefa';

  @override
  String get todoForWho => 'Para você, para sua pessoa ou para os dois';

  @override
  String get todoShowAll => 'Mostrar tudo';

  @override
  String get todoShowMine => 'Mostrar só as minhas';

  @override
  String get commonAll => 'Tudo';

  @override
  String get todoToDo => 'A fazer';

  @override
  String todoForYou(String num) {
    return '$num para você';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num em atraso';
  }

  @override
  String get todoAllDone => 'Tudo feito!';

  @override
  String todoLeft(String num) {
    return '$num a fazer';
  }

  @override
  String get todoTeamwork => 'Nada pendente aqui. Que bela dupla 💜';

  @override
  String get todoJustYours => 'Só as suas tarefas';

  @override
  String get todoTogether => 'Risquem da lista juntos';

  @override
  String get todoNoneYou => 'Nada para você!';

  @override
  String get todoNone => 'Nada a fazer!';

  @override
  String get todoNoneBody =>
      'Adicione uma tarefa para você, para sua pessoa ou para os dois.';

  @override
  String get todoBoth => 'Os dois';

  @override
  String get todoFirst => 'Adicione sua primeira tarefa';

  @override
  String get commonAllDoneHere => 'Tudo feito aqui';

  @override
  String get todoTicked => 'Tudo desta lista foi concluído';

  @override
  String todoDoneCount(String num) {
    return 'Feitas ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Em atraso · $date';
  }

  @override
  String todoDoneBy(String name) {
    return 'Feita por $name';
  }

  @override
  String get todoMarkUndone => 'Marcar como não feita';

  @override
  String get todoMarkDone => 'Marcar como feita';

  @override
  String get todoAdd => 'Adicionar uma tarefa';

  @override
  String get todoWeekend => 'Este fim de semana';

  @override
  String get todoWhat => 'O que precisa ser feito?';

  @override
  String get todoList => 'Lista';

  @override
  String get todoWho => 'Quem cuida disso?';

  @override
  String get commonWhen => 'Quando?';

  @override
  String get todoNoDate => 'Sem data';

  @override
  String get todoAddTask => 'Adicionar tarefa';

  @override
  String get todoDeleteTask => 'Excluir tarefa';

  @override
  String get wishTitle => 'Lista de desejos';

  @override
  String get wishTogether => 'Juntos';

  @override
  String get wishGifts => 'Presentes';

  @override
  String get wishIdeas => 'Ideias para testar';

  @override
  String get wishNothing => 'Nada aqui ainda';

  @override
  String get wishAddBelow => 'Adicione um com o botão abaixo';

  @override
  String get wishAllDone => 'Vocês fizeram juntos tudo desta lista';

  @override
  String wishTheirs(String name) {
    return '$name deseja';
  }

  @override
  String get wishHint => 'Dê uma indireta de que esta lista existe 😉';

  @override
  String get wishYours => 'Você deseja';

  @override
  String get wishAddLove => 'Adicione coisas que você adoraria ganhar';

  @override
  String wishOnlyYou(String name) {
    return 'Só você pode editar. $name vê a lista.';
  }

  @override
  String get wishDreamsDone => 'Todos os sonhos realizados!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ideias para testar',
      one: '1 ideia para testar',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Escolham uma e façam acontecer 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '$num feitas juntos até agora $emoji';
  }

  @override
  String get wishSecretTitle => 'Lista secreta de presentes 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name pode marcar em segredo um presente como “Eu dou este”. Você nunca vai ver quais.';
  }

  @override
  String get wishDream => 'Sonhem com coisas para fazer';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Restaurantes para testar, lugares para ir, ideias de rolê, experiências. Adicionem aqui e risquem da lista juntos.',
      'other': 'Restaurantes para testar, lugares para ir, ideias de encontro, experiências. Adicionem aqui e risquem da lista juntos.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Adicionar um desejo';

  @override
  String get wishOrStart => 'Ou comece com…';

  @override
  String wishDoneTogether(String num) {
    return 'Feitos juntos ($num)';
  }

  @override
  String get wishClaimed => 'Você vai dar este 🤫';

  @override
  String get wishClaim => 'Eu dou este';

  @override
  String get wishGot => 'Ganhei 🎉';

  @override
  String get wishDone => 'Feito ✓';

  @override
  String get wishIGot => 'Já ganhei';

  @override
  String get wishWeDid => 'Conseguimos!';

  @override
  String get commonOpenLink => 'Abrir link';

  @override
  String get wishAddGift => 'Pedir um presente';

  @override
  String get wishDeleteTitle => 'Excluir este desejo?';

  @override
  String get commonRemovedBoth => 'Será removido para vocês dois.';

  @override
  String get wishNewGift => 'Novo presente desejado';

  @override
  String get wishNew => 'Novo desejo';

  @override
  String get wishGiftIdea => 'Ideia de presente';

  @override
  String get wishEdit => 'Editar desejo';

  @override
  String get wishKind => 'De que tipo?';

  @override
  String get wishGiftForMe => 'Presente para mim';

  @override
  String get wishOnlyYouTitle => 'Só você pode editar';

  @override
  String wishCanSay(String name) {
    return '$name pode dizer em segredo “Eu dou este”.';
  }

  @override
  String get wishWhatGift => 'O que você adoraria ganhar?';

  @override
  String get wishWhichRestaurant => 'Qual restaurante?';

  @override
  String get wishWhereTo => 'Para onde?';

  @override
  String get wishWhatIsIt => 'O que é?';

  @override
  String get wishNotes => 'Notas (tamanho, cor, por quê…)';

  @override
  String get wishLink => 'Link (opcional)';

  @override
  String get wishPrice => 'Preço (opcional)';

  @override
  String get wishAddTo => 'Adicionar à lista de desejos';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Que tipo de rolê?',
      'other': 'Que tipo de encontro?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Escolha uma ideia ou planeje a sua';

  @override
  String get dateGoalHangout => 'Sua meta de rolês';

  @override
  String get dateGoalDate => 'Sua meta de encontros';

  @override
  String get dateOftenHangout => 'Com que frequência vocês querem se ver?';

  @override
  String get dateOftenDate =>
      'Com que frequência vocês querem uma noite a dois?';

  @override
  String get datePerWeek => 'Por semana';

  @override
  String get datePerMonth => 'Por mês';

  @override
  String get dateFewer => 'Menos';

  @override
  String get dateMore => 'Mais';

  @override
  String get dateSaveGoal => 'Salvar meta';

  @override
  String get dateRemoveGoal => 'Remover meta';

  @override
  String get dateHangouts => 'Rolês';

  @override
  String get dateNight => 'Noite a dois';

  @override
  String get dateThisMonth => 'este mês';

  @override
  String get dateHangoutsIn => 'rolês';

  @override
  String get dateDatesIn => 'encontros';

  @override
  String get dateSoFar => 'encontros até agora';

  @override
  String get dateAvg => 'nota média';

  @override
  String get dateHow => 'Como foi?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Avaliem o rolê, só para vocês dois',
      'other': 'Avaliem o encontro, só para vocês dois',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Calendário';

  @override
  String get dateOurHangouts => 'Nossos rolês';

  @override
  String get dateOurDates => 'Nossos encontros';

  @override
  String get datePlanHangout => 'Planejar um rolê';

  @override
  String get datePlanDate => 'Planejar um encontro';

  @override
  String get dateSetHangout => 'Definir uma meta de rolês';

  @override
  String get dateSetDate => 'Definir uma meta de encontros';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout':
          'Por exemplo, um rolê por semana. A gente acompanha com vocês.',
      'other':
          'Por exemplo, um encontro por semana. A gente acompanha com vocês.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Definir meta';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Meta do mês alcançada! $emoji',
      'other': 'Meta da semana alcançada! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Mais $n planejados este mês',
      'other': 'Mais $n planejados esta semana',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Faltam $n este mês',
      'other': 'Faltam $n esta semana',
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
      other: '$countString rolês por mês',
      one: '1 rolê por mês',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString rolês por semana',
      one: '1 rolê por semana',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString encontros por mês',
      one: '1 encontro por mês',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString encontros por semana',
      one: '1 encontro por semana',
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
      other: '$countString corações',
      one: '1 coração',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Parece que foi ótimo $emoji';
  }

  @override
  String get dateNoted => 'Obrigado! Anotado para a próxima';

  @override
  String get dateNoneHangout => 'Nenhum rolê planejado ainda';

  @override
  String get dateNoneDate => 'Nenhum encontro planejado ainda';

  @override
  String get datePutIn => 'Escolha uma ideia e coloque no calendário 💫';

  @override
  String get dateFromWish => 'Da sua lista de desejos';

  @override
  String get dateIdeas => 'Ideias';

  @override
  String get dateOwn => 'Minha própria ideia';

  @override
  String get surTitle => 'Surpreenda';

  @override
  String surFor(String name) {
    return 'Surpreenda $name';
  }

  @override
  String get surForYou => 'Para você';

  @override
  String get surUnwrapped => 'Desembrulhadas';

  @override
  String get surSent => 'Enviadas por você';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name desembrulhou $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Entregue em $date';
  }

  @override
  String surArrives(String when) {
    return 'Chega de surpresa $when';
  }

  @override
  String get surCallOffTitle => 'Cancelar esta surpresa?';

  @override
  String surCallOffBody(String name) {
    return 'Ela não vai chegar. $name nunca soube que vinha.';
  }

  @override
  String get surCallOff => 'Cancelar surpresa';

  @override
  String get surCalledOff => 'Cancelada';

  @override
  String surSentYou(String name) {
    return '$name te enviou uma surpresa!';
  }

  @override
  String get surTap => 'Toque para desembrulhar';

  @override
  String surFrom(String name, String emoji) {
    return 'De $name $emoji';
  }

  @override
  String get surHeartBack => 'Enviar um coração de volta';

  @override
  String get surScheduled => 'Agendada 🤫 Ninguém vai desconfiar';

  @override
  String get surSentToast => 'Surpresa enviada 🎁';

  @override
  String surNoteFor(String name) {
    return 'Uma nota secreta para $name…';
  }

  @override
  String get surPickPhoto => 'Escolher uma foto';

  @override
  String get surMessage => 'Adicione uma mensagem (opcional)';

  @override
  String get surCompliment => 'Escreva um elogio';

  @override
  String get surOrPick => 'Ou escolha um';

  @override
  String get surNow => 'Agora mesmo';

  @override
  String get surThem => 'Surpreender';

  @override
  String surRandom(String name) {
    return 'Chega em um momento aleatório das próximas 24 horas. $name não vai saber quando.';
  }

  @override
  String surStraight(String name) {
    return '$name recebe na hora.';
  }

  @override
  String get surSchedule => 'Agendar a surpresa';

  @override
  String get surSend => 'Enviar a surpresa';

  @override
  String get timeFriends => 'Linha do tempo da amizade';

  @override
  String get timeLove => 'Linha do tempo do amor';

  @override
  String get timeFriendsHint =>
      'Adicione os momentos que importam: o dia em que se conheceram, a primeira viagem, as noites que ainda fazem vocês rirem. Os dois podem adicionar e editar.';

  @override
  String get timeLoveHint =>
      'Adicione os momentos que importam: a primeira conversa, o primeiro encontro, viagens, o dia em que tudo mudou. Os dois podem adicionar e editar.';

  @override
  String get timeAdd => 'Adicionar um momento';

  @override
  String get timeDelete => 'Excluir este momento?';

  @override
  String get commonGoneBoth => 'Some para vocês dois.';

  @override
  String get timeEdit => 'Editar momento';

  @override
  String get timeNew => 'Novo momento';

  @override
  String get timeWhat => 'O que aconteceu?';

  @override
  String get timeStory => 'A história (opcional)';

  @override
  String get timeAddOurs => 'Adicionar à nossa linha do tempo';

  @override
  String get timeTapDate => 'Toque para mudar a data';

  @override
  String get togTitle => 'Juntos';

  @override
  String get togQuestion => 'Pergunta do dia';

  @override
  String get togNewEvery => 'Uma pergunta nova toda manhã';

  @override
  String get togRevealedAnswers => 'Revelado — vejam as duas respostas';

  @override
  String commonWaitingFor(String name) {
    return 'Esperando $name';
  }

  @override
  String get togKnowMe => 'Quanto você me conhece?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jogos esperando você',
      one: '1 jogo esperando você',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Responda sobre você, $name adivinha';
  }

  @override
  String get togAdmirer => 'Admiração secreta';

  @override
  String togAdmirerBody(String name) {
    return 'Envie a $name uma nota ou foto em segredo e revele depois';
  }

  @override
  String get togPast => 'Perguntas anteriores';

  @override
  String get commonSeeAll => 'Ver tudo';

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
      other: '$countString mensagens novas de $name',
      one: '1 mensagem nova de $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody =>
      'Mensagens, fotos e notas de voz, só para vocês dois';

  @override
  String get togNightRitual => 'Ritual de boa-noite';

  @override
  String get togBothSaid => 'Os dois deram boa-noite 💫';

  @override
  String togSaidTurn(String name) {
    return '$name deu boa-noite. Sua vez!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Mensagens de boa-noite, melhores momentos e um abraço',
      'other': 'Mensagens de boa-noite, melhores momentos e um beijo',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 motivos por que te amo';

  @override
  String get reasonsSpecial => '100 motivos por que você é especial';

  @override
  String togNewReason(String name) {
    return 'Um novo motivo de $name está esperando!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num de 100 de $name · um abre por dia';
  }

  @override
  String get togLetters => 'Cartas do futuro';

  @override
  String get togLetterOpened => 'Uma carta acabou de abrir para você!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cartas seladas esperando você',
      one: '1 carta selada esperando você',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Escreva algo que $name possa abrir depois';
  }

  @override
  String get togToUnwrap => 'Você tem uma surpresa para desembrulhar!';

  @override
  String get togSurBody => 'Notas secretas, fotos, elogios e presentes';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Primeira conversa, primeira viagem, cada grande momento',
      'other': 'Primeira conversa, primeiro encontro, cada grande momento',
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
      other: '$countString momentos até agora',
      one: '1 momento até agora',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Cantinho da amizade';

  @override
  String get shrineLove => 'Cantinho do amor';

  @override
  String togShrineBuilt(String name) {
    return '$name fez um cantinho para você ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Um espacinho dedicado a $name';
  }

  @override
  String get alwaysTitle => 'Sempre comigo';

  @override
  String get togCalendar => 'Nosso calendário';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Rolês, viagens, aniversários e contagens',
      'other': 'Encontros, viagens, aniversários e contagens',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'hoje';

  @override
  String get lowTomorrow => 'amanhã';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'em $countString dias',
      one: 'em 1 dia',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n até agora este mês',
      'other': '$goal · $n até agora esta semana',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'A seguir: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Planeje um rolê com $name, pessoalmente ou online',
      'other': 'Planeje um encontro com $name, pessoalmente ou online',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => 'Listas em comum para tarefas, viagens e planos';

  @override
  String togOpen(String num) {
    return '$num pendentes';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num pendentes · $num2 para você';
  }

  @override
  String get insightsTitle => 'Nossos números';

  @override
  String get togInsightsBody => 'Conquistas, humores e quem faz o quê';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Presentes, restaurantes, viagens e ideias de rolê',
      'other': 'Presentes, restaurantes, viagens e ideias de encontro',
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
      other: '$countString desejos para realizar',
      one: '1 desejo para realizar',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'A planta de vocês';

  @override
  String togStreak(String num, String num2) {
    return '🔥 Sequência de $num dias · recorde $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensagens novas',
      one: '1 mensagem nova',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'De $name';
  }

  @override
  String get togReadLetter => 'Leia sua carta';

  @override
  String togLetterFrom(String name) {
    return 'Uma de $name acabou de abrir';
  }

  @override
  String get togUnwrap => 'Desembrulhe sua surpresa';

  @override
  String get togIsToday => 'É hoje';

  @override
  String get togYourTurn => 'Sua vez de jogar';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jogos com $name esperando',
      one: '1 jogo com $name esperando',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Responda à pergunta de hoje';

  @override
  String get togNightBack => 'Retribua o boa-noite';

  @override
  String togAlready(String name) {
    return '$name já deu';
  }

  @override
  String get togOpenReason => 'Abra o motivo de hoje';

  @override
  String togNewOne(String name) {
    return 'Um novo de $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tarefas para você',
      one: '1 tarefa para você',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Na lista de vocês';

  @override
  String togSayMiss(String name) {
    return 'Conte quanta saudade você tem de $name';
  }

  @override
  String get togSecond => 'Leva um segundo';

  @override
  String get togForToday => 'Para hoje';

  @override
  String get togPlay => 'Jogar';

  @override
  String get togLove => 'Amor';

  @override
  String get togPlan => 'Planejar';

  @override
  String get togBothPick => 'Cada um escolhe quanto e vocês revelam juntos';

  @override
  String get togWhoMore => 'Revelado — veja quem sente mais saudade';

  @override
  String togWaitDots(String name) {
    return 'Esperando $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name respondeu. Sua vez!';
  }

  @override
  String get togHowMiss => 'Quanta saudade você tem de mim?';

  @override
  String get togCollect => 'As perguntas respondidas ficam aqui.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $countString dias',
      one: 'Sequência de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Comecem uma sequência';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Recorde $best · restam $countString protetores',
      one: 'Recorde $best · resta 1 protetor',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Enviem algo hoje, os dois, para começar';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Um protetor cobriu $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a e $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, coberto por um protetor';
  }

  @override
  String plantStreak(String num) {
    return '🔥 Sequência de $num dias';
  }

  @override
  String get plantBest => 'Melhor sequência';

  @override
  String get plantStage => 'Fase';

  @override
  String get plantFreezes => 'Protetores restantes';

  @override
  String get plantToday => 'Hoje';

  @override
  String get plantYou => 'Você participou';

  @override
  String plantThem(String name) {
    return '$name participou';
  }

  @override
  String get plantCounts =>
      'Enviar algo, um toque de coração ou responder à pergunta do dia: tudo conta. Um dia conta quando os dois participam antes da meia-noite.';

  @override
  String get plantFreezesTitle => 'Protetores de sequência';

  @override
  String plantRefills(String date) {
    return 'Renovam em $date';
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
          'Vocês têm $countString protetores por mês$extra. Se um dia passar em branco, um é usado sozinho e a sequência continua. Os que sobram não acumulam.',
      one:
          'Vocês têm 1 protetor por mês$extra. Se um dia passar em branco, um é usado sozinho e a sequência continua. Os que sobram não acumulam.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 com o Plus)';

  @override
  String get plantGetMore => 'Mais protetores com o Plus';

  @override
  String get plantMilestones => 'Conquistas';

  @override
  String get commonYear1 => '1 ano';

  @override
  String plantYears(String num) {
    return '🌸 $num anos';
  }

  @override
  String get plantHow => 'Como a planta funciona?';

  @override
  String get plantThirsty =>
      'A planta está com sede. Participem os dois hoje para reanimá-la 💧';

  @override
  String get plantBloomKeep =>
      'Florida por completo 🌸 Continuem a sequência juntos';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ano $year em flor: faltam $countString dias 🌸',
      one: 'Ano $year em flor: falta 1 dia 🌸',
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
      other: 'Faltam $countString dias para a próxima fase: $stage',
      one: 'Falta 1 dia para a próxima fase: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'ontem';

  @override
  String plantEnded(String num, String day) {
    return 'A sequência de $num dias terminou $day';
  }

  @override
  String get plantEndedBody =>
      'Não restava nenhum protetor. A planta mantém o tamanho e a melhor sequência está salva. Participem os dois hoje para reanimá-la.';

  @override
  String plantCovered(String day) {
    return 'Um protetor cobriu $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Ninguém perdeu nada: a sequência de $num dias está a salvo.';
  }

  @override
  String get plantTodayCounts => 'Hoje conta!';

  @override
  String plantComeBack(String num) {
    return 'Voltem amanhã para chegar a $num dias.';
  }

  @override
  String get plantBothNeed => 'Os dois ainda precisam participar.';

  @override
  String plantTheyIn(String name) {
    return '$name já participou. Sua vez!';
  }

  @override
  String plantYouIn(String name) {
    return 'Você já participou. Falta $name.';
  }

  @override
  String get plantRevive => 'Reanimem a planta hoje';

  @override
  String get plantStart => 'Comecem a sequência hoje';

  @override
  String plantTimeLeft(String time) {
    return 'Restam $time hoje';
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
    return '$who Sem protetores: se hoje passar em branco, a sequência termina.';
  }

  @override
  String plantSafe(String who) {
    return '$who Se hoje passar em branco, um protetor é usado sozinho.';
  }

  @override
  String get plantG1 => 'Participem todos os dias, os dois';

  @override
  String plantG1b(String name) {
    return 'Envie uma foto, nota ou áudio, toque no coração ou responda à pergunta do dia. Um dia conta quando você E $name fizerem uma dessas coisas antes da meia-noite.';
  }

  @override
  String get plantG2 => 'A sequência cresce um por dia';

  @override
  String get plantG2b =>
      'Fazer mais no mesmo dia não soma mais. Um dia juntos = +1.';

  @override
  String get plantG3 => 'A planta cresce nas conquistas';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 e 100 dias, e depois a flor completa com 1 ano (365 dias). Ela nunca encolhe.';

  @override
  String get plantG4 => 'Um lembrete às 20h';

  @override
  String get plantG4b =>
      'Se a sequência está ativa e alguém ainda não participou, essa pessoa recebe um lembrete gentil.';

  @override
  String get plantG5 => 'Perderam um dia? Um protetor salva';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Um protetor é usado sozinho e a sequência continua (só não cresce naquele dia). Vocês têm 3 protetores por mês. Eles renovam no dia 1º e não acumulam.',
      'other': 'Um protetor é usado sozinho e a sequência continua (só não cresce naquele dia). Vocês têm 1 protetor (3 com o Plus) por mês. Eles renovam no dia 1º e não acumulam.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Sem protetores? A planta fica com sede';

  @override
  String get plantG6b =>
      'A sequência volta a 0 e a planta murcha. Ela nunca morre e mantém o tamanho, e a melhor sequência fica salva. Participem juntos no dia seguinte para reanimá-la. Ela volta a crescer quando a nova sequência chegar à próxima conquista.';

  @override
  String get plantG7 => 'Depois de um ano: anos em flor';

  @override
  String get plantG7b =>
      'Com 365 dias, a planta está florida por completo. Continuem, e cada ano a mais juntos vale um ano em flor: 2 anos com 730 dias, 3 anos com 1.095 dias e assim por diante. Vocês dois recebem uma notificação em cada um.';

  @override
  String get plantHowTitle => 'Como a planta funciona';

  @override
  String get plantHowBody => 'Vocês cuidam dela juntos, um dia de cada vez.';

  @override
  String get commonGotIt => 'Entendi';

  @override
  String plantThirstyStage(String stage) {
    return '💧 Com sede: $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Florida por completo · ano $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Fase $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Palpite: $guess';
  }

  @override
  String get gameAnswer5 => 'Responda a 5 perguntas sobre você';

  @override
  String gameSwap(String name) {
    return '$name tenta adivinhar suas respostas. Depois vocês trocam!';
  }

  @override
  String get gameStart => 'Começar um novo jogo';

  @override
  String get gameMine => 'Minhas perguntas';

  @override
  String get gameWriteOwn => 'Escreva as suas';

  @override
  String gameWritten(String num) {
    return '$num escritas';
  }

  @override
  String get gameSchedule => 'Agenda';

  @override
  String get gameNone => 'Nenhum jogo ainda.';

  @override
  String get gameAboutYou => 'Sobre você';

  @override
  String gameAbout(String name) {
    return 'Sobre $name';
  }

  @override
  String get gameYourTurn => 'Sua vez';

  @override
  String get gameScores => 'Suas pontuações';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString jogos',
      one: '1 jogo',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num perfeitos';
  }

  @override
  String gameYouKnow(String name) {
    return 'Você conhece $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name conhece você';
  }

  @override
  String get gameSAnswer => 'Responda sobre você';

  @override
  String gameSWaitAnswer(String name) {
    return 'Esperando $name responder';
  }

  @override
  String gameSGuess(String name) {
    return 'Adivinhe as respostas de $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'Esperando $name adivinhar';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Pontuação $num/$total';
  }

  @override
  String get gameSExpired => 'Expirou · ninguém jogou por 2 dias';

  @override
  String get gameSYou => 'Você cancelou';

  @override
  String gameSThey(String name) {
    return '$name cancelou';
  }

  @override
  String get commonOff => 'Desativado';

  @override
  String get commonSoon => 'Em breve';

  @override
  String get commonTomorrow => 'Amanhã';

  @override
  String gameNext(String when) {
    return 'A seguir: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'A seguir: $when · sobre você';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'A seguir: $when · sobre $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Quanto você me conhece? Acertei $num/$total sobre $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Quanto você me conhece? $name acertou $num/$total sobre mim. $verdict';
  }

  @override
  String get gameSent => 'Enviado ao chat';

  @override
  String get gameCancelTitle => 'Cancelar este jogo?';

  @override
  String get gameCancelBody =>
      'Ninguém pontua. Dá para começar outro quando quiser.';

  @override
  String get gameCancel => 'Cancelar jogo';

  @override
  String get gameKeep => 'Continuar jogando';

  @override
  String get gameNotFound => 'Jogo não encontrado';

  @override
  String get gameNotFoundBody => 'Pode ser de uma conexão anterior.';

  @override
  String get gameExpired => 'Este jogo expirou';

  @override
  String get gameCancelled => 'Jogo cancelado';

  @override
  String get commonSending => 'Enviando…';

  @override
  String get gameGuessesSent => 'Palpites enviados';

  @override
  String get gameGetting => 'Calculando sua pontuação…';

  @override
  String get gameAllAnswered => 'Tudo respondido';

  @override
  String get gameSendThem => 'Envie ou volte para mudar a última.';

  @override
  String get gameSendMine => 'Enviar minhas respostas';

  @override
  String get gameChangeLast => 'Mudar minha última resposta';

  @override
  String gameAsked(String name) {
    return '$name te perguntou ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return 'O que $name diria?';
  }

  @override
  String get gamePrev => 'Pergunta anterior';

  @override
  String gameLeaveGuess(String name) {
    return 'Você pode sair, o jogo continua aberto. Avisamos quando $name terminar os palpites.';
  }

  @override
  String get gameLeaveTurn =>
      'Você pode sair, o jogo continua aberto. Avisamos quando for sua vez de adivinhar.';

  @override
  String get gameLeave => 'Sair por enquanto';

  @override
  String gameV1(String emoji) {
    return 'Almas gêmeas! $emoji';
  }

  @override
  String get gameV2 => 'Quase perfeito ✨';

  @override
  String get gameV3 => 'Bem perto 😊';

  @override
  String get gameV4 => 'Dá para aprender mais 😅';

  @override
  String get gameV5 => 'Hora de uma conversa profunda 🙈';

  @override
  String get gameYouScored => 'Você acertou';

  @override
  String gameTheyScored(String name) {
    return '$name acertou';
  }

  @override
  String get gameAnswers => 'As respostas';

  @override
  String get gameShare => 'Compartilhar resultado';

  @override
  String gameShareText(String link) {
    return 'Quanto a gente se conhece? Jogamos no Duosy, um app para casais e melhores amigos. Experimente com a sua pessoa: $link';
  }

  @override
  String get gameToChat => 'Enviar ao chat';

  @override
  String get gameAgain => 'Jogar de novo — sua vez de responder';

  @override
  String get gsWhich => 'Quais perguntas?';

  @override
  String get gsGuesses => 'Sua pessoa adivinha suas respostas.';

  @override
  String get gs5of100 => '5 das nossas 100 perguntas, novas a cada vez';

  @override
  String get gsWriteFirst => 'Primeiro escreva suas próprias perguntas';

  @override
  String get gsUpTo5 => 'Escolha até 5 das suas. As nossas completam o resto';

  @override
  String get gs2plus3 => '2 suas + 3 nossas';

  @override
  String get gsWriteOne => 'Primeiro escreva uma pergunta sua';

  @override
  String gsPickUpTo(String num) {
    return 'Escolha até $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num escolhidas · $num2 nossas para completar 5';
  }

  @override
  String get gsPicked5 => '5 escolhidas · todas suas';

  @override
  String get gsPickOne => 'Escolha pelo menos uma';

  @override
  String get gsStart => 'Começar jogo';

  @override
  String get gsNew => 'Nova pergunta';

  @override
  String get gsAskSelf => 'Pergunte sobre você';

  @override
  String gsAskSelfBody(String name) {
    return 'Escreva perguntas que só você sabe responder. $name adivinha em um jogo.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Só você vê estas perguntas. $name as encontra em um jogo.';
  }

  @override
  String get gsTapTrue => 'Agora toque na resposta verdadeira para você';

  @override
  String get gsWriteQ => 'Escreva a pergunta';

  @override
  String get gsFillAll => 'Preencha todas as opções';

  @override
  String get gsTapAnswer => 'Toque na resposta verdadeira para você';

  @override
  String get gsDelete => 'Excluir esta pergunta?';

  @override
  String get gsDeleteBody => 'Ela não vai mais aparecer nos jogos.';

  @override
  String get gsEdit => 'Editar pergunta';

  @override
  String get gsIdea => 'Precisa de uma ideia? Toque em uma';

  @override
  String get gsQuestion => 'Pergunta';

  @override
  String get gsOptions => 'Opções · toque na verdadeira para você';

  @override
  String gsHasToGuess(String name) {
    return '$name tem que adivinhar.';
  }

  @override
  String get gsAddOption => 'Adicionar opção';

  @override
  String get gsAdd => 'Adicionar pergunta';

  @override
  String get gsPickDay => 'Escolha pelo menos um dia';

  @override
  String gsWillArrive(String days, String time) {
    return 'Os jogos vão chegar $days às $time';
  }

  @override
  String get gsOff => 'Agenda desativada';

  @override
  String get gsTitle => 'Agenda de jogos';

  @override
  String get gsAuto => 'Enviar jogos automaticamente';

  @override
  String gsTurns(String name) {
    return 'Em turnos: sobre você, depois sobre $name.';
  }

  @override
  String get gsDays => 'Dias';

  @override
  String get gsEveryDay => 'Todos os dias';

  @override
  String get gsTime => 'Hora';

  @override
  String get commonChange => 'Mudar';

  @override
  String get gsQuestions => 'Perguntas';

  @override
  String get gs5short => '5 das nossas 100 perguntas';

  @override
  String get gsEach =>
      'As próprias perguntas de cada um (as nossas, se não houver)';

  @override
  String get gs2their => '2 próprias + 3 nossas';

  @override
  String get gsWaits => 'Um novo jogo espera o último terminar.';

  @override
  String get gsMyAnswer => 'Esta é a minha resposta';

  @override
  String gsOption(String num) {
    return 'Opção $num';
  }

  @override
  String get gsRemoveOption => 'Remover opção';

  @override
  String get missTitle => 'Saudômetro';

  @override
  String get missPast => 'Dias anteriores';

  @override
  String missHow(String name) {
    return 'Quanta saudade você tem de $name hoje?';
  }

  @override
  String missAlready(String name) {
    return '$name já respondeu 👀 Sua vez!';
  }

  @override
  String missSecret(String name) {
    return 'Sua resposta fica em segredo até $name responder também';
  }

  @override
  String get missLock => 'Confirmar minha resposta';

  @override
  String missLocked(String num, String emoji) {
    return 'Confirmado: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'Esperando $name responder. Vocês verão os resultados ao mesmo tempo.';
  }

  @override
  String missSync(String emoji) {
    return 'Em perfeita sintonia $emoji A saudade é igual dos dois lados.';
  }

  @override
  String missWin(String name) {
    return 'Você ganhou esta rodada — sua saudade de $name é maior 🥺';
  }

  @override
  String missTheyMore(String name) {
    return '$name está com mais saudade de você hoje 🥺';
  }

  @override
  String get missIn => 'Os resultados chegaram!';

  @override
  String get missTomorrow => 'Volte amanhã para outra rodada';

  @override
  String missPillYou(String num, String emoji) {
    return 'Você $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'Ano $num';
  }

  @override
  String qDay(String num) {
    return 'Dia $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Dia $num de $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Ano $num · Dia $num2 de $total';
  }

  @override
  String qCount(String num) {
    return '$num perguntas';
  }

  @override
  String get qUpdated => 'Resposta atualizada';

  @override
  String qShare(String emoji, String link) {
    return 'Nossa pergunta do dia no Duosy $emoji\nÉ um app para casais e melhores amigos: uma pergunta nova por dia, e vocês veem as respostas quando os dois respondem. Experimente com a sua pessoa: $link';
  }

  @override
  String get qChangePack => 'Trocar pacote de perguntas';

  @override
  String get qStillOpen => 'AINDA ABERTA DE ONTEM';

  @override
  String get qOfDay => 'PERGUNTA DO DIA';

  @override
  String qEarlier(String name) {
    return '$name respondeu a esta antes — responda para liberar';
  }

  @override
  String qAnswered(String name) {
    return '$name respondeu — responda para liberar';
  }

  @override
  String get qHint => 'Sua resposta… só é revelada quando os dois respondem';

  @override
  String get qUpdate => 'Atualizar minha resposta';

  @override
  String get qEditMine => 'Editar minha resposta';

  @override
  String qNudge(String name) {
    return 'Lembrar $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'Lembrete enviado a $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Você reagiu $emoji';
  }

  @override
  String get qShareCard => 'Compartilhar este cartão';

  @override
  String get qStayOpen =>
      'As perguntas sem resposta ficam abertas por alguns dias.';

  @override
  String get qArrives => 'Uma pergunta nova chega toda manhã.';

  @override
  String qReact(String emoji) {
    return 'Reagir $emoji';
  }

  @override
  String get qNoPast => 'Nenhuma pergunta anterior ainda';

  @override
  String get qNoPastBody =>
      'Respondam juntos todo dia para montar sua coleção.';

  @override
  String get q18 => 'Você tem 18 anos ou mais?';

  @override
  String get q18Body => 'O pacote Picante tem perguntas para adultos.';

  @override
  String get q18Ok => 'Tenho mais de 18';

  @override
  String qConfirmToo(String name) {
    return '$name também precisa confirmar';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack é para adultos, então os dois confirmam que têm mais de 18. Vamos pedir que $name escolha também.';
  }

  @override
  String qAsk(String name) {
    return 'Pedir a $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Pedido enviado a $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name confirmou. Escolha $pack de novo.';
  }

  @override
  String qNight(String name) {
    return 'É noite para $name. Tente de novo na manhã de lá.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Você já pediu a $name hoje.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack começa na próxima pergunta';
  }

  @override
  String qPackOn(String pack) {
    return 'Pacote $pack selecionado';
  }

  @override
  String get qPacks => 'Pacotes de perguntas';

  @override
  String get qPacksBody => 'Que tipo de perguntas vocês recebem';

  @override
  String get gnTitle => 'Boa noite';

  @override
  String get gnSweet => 'Bons sonhos para vocês dois 💫';

  @override
  String get gnTime => 'Hora de dar boa-noite';

  @override
  String get gnBoth => 'Vocês dois deram boa-noite hoje.';

  @override
  String gnShare(String name) {
    return 'Conte a $name a melhor parte do seu dia.';
  }

  @override
  String get gnEarly =>
      'O ritual é para a noite, mas você pode dar boa-noite antes.';

  @override
  String gnNotYet(String name) {
    return '$name ainda não deu boa-noite';
  }

  @override
  String gnWaiting(String name) {
    return 'Esperando o boa-noite de $name…';
  }

  @override
  String get gnPast => 'Noites anteriores';

  @override
  String get gnP1 => 'Bons sonhos 💤';

  @override
  String get gnP2 => 'Boa noite, meu bem 🌙';

  @override
  String get gnP3 => 'Boa noite, te amo 🌙';

  @override
  String get gnP4 => 'Que chegue logo amanhã ✨';

  @override
  String get gnP5 => 'Durma bem 🧸';

  @override
  String get gnMic => 'Permita o microfone para gravar uma nota de voz';

  @override
  String get gnNoRecord => 'Não foi possível começar a gravar';

  @override
  String get gnSent => 'Boa-noite enviado 🌙';

  @override
  String get gnYours => 'Seu boa-noite';

  @override
  String gnFor(String name) {
    return 'Mensagem de boa-noite para $name';
  }

  @override
  String get gnBest => 'Melhor momento do meu dia';

  @override
  String get gnSmile => 'Algo que te fez sorrir hoje';

  @override
  String get gnRemoveVoice => 'Remover nota de voz';

  @override
  String get gnVoice => 'Nota de voz';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Abraço incluído $emoji',
      'other': 'Beijo incluído $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Incluir um abraço de boa-noite',
      'other': 'Incluir um beijo de boa-noite',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Dar boa-noite';

  @override
  String get gnBestMoment => '✨ Melhor momento';

  @override
  String get rsByYou => 'Escritos por você';

  @override
  String get rsNone => 'Nenhum motivo ainda';

  @override
  String rsNoneBody(String name) {
    return 'Quando $name escrever motivos para você, um vai abrir aqui por dia.';
  }

  @override
  String get rsSoFar => 'Seus motivos até agora';

  @override
  String rsOf(String num, String total) {
    return '$num de $total motivos';
  }

  @override
  String rsMore(String name) {
    return '$name tem mais para escrever ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num esperando · o próximo $when';
  }

  @override
  String rsHere(String num) {
    return 'O motivo nº $num chegou!';
  }

  @override
  String get rsTap => 'Toque para abrir';

  @override
  String get rsI1 => 'O jeito como você…';

  @override
  String get rsI2 => 'Você sempre…';

  @override
  String get rsI3 => 'Eu amo quando você…';

  @override
  String get rsI4 => 'Você me faz sentir…';

  @override
  String get rsI5 => 'Ninguém mais consegue…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when para $name $emoji';
  }

  @override
  String get rsFirst => 'Escreva seu primeiro motivo';

  @override
  String rsFirstBody(String name) {
    return 'Adicione quantos quiser, até 100. $name recebe um toda manhã.';
  }

  @override
  String get rsAdd => 'Adicionar um motivo';

  @override
  String get rsDelete => 'Excluir este motivo?';

  @override
  String rsDeleteBody(String name) {
    return '$name não vai receber.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$num de $total escritos · $name leu $num2';
  }

  @override
  String rsRead(String name) {
    return '$name leu ✓';
  }

  @override
  String get rsDelivered => 'Entregue, ainda não lido';

  @override
  String rsNumber(String num) {
    return 'Motivo nº $num';
  }

  @override
  String get rsWhy => 'Por que essa pessoa é especial?';

  @override
  String get rsAddBtn => 'Adicionar motivo';

  @override
  String shFor(String name) {
    return 'Para $name';
  }

  @override
  String shMade(String name) {
    return 'Feito para você por $name';
  }

  @override
  String shBestie(String name) {
    return 'Para $name, minha melhor amizade';
  }

  @override
  String shWithLove(String name) {
    return 'Para $name, com amor';
  }

  @override
  String shNotBuilt(String name) {
    return '$name ainda não fez o seu cantinho';
  }

  @override
  String get shBuildHint =>
      'Faça um primeiro. Quem sabe a indireta funciona 😉';

  @override
  String get shBuild => 'Fazer o cantinho';

  @override
  String get shFavTitle => 'Uma coisa favorita';

  @override
  String get shFavSub => 'O que é?';

  @override
  String shFav(String thing) {
    return 'Coisa favorita: $thing';
  }

  @override
  String shTheirFav(String thing) {
    return 'Coisa favorita dela: $thing';
  }

  @override
  String get shWriteHere => 'Escreva aqui';

  @override
  String get shMessage => 'Uma mensagem para sua pessoa';

  @override
  String get shHeart => 'Algo que vem do coração';

  @override
  String get shName => 'Dê um nome ao cantinho';

  @override
  String get shRemovePhoto => 'Remover esta foto?';

  @override
  String get shLeaves => 'Ela sai do cantinho.';

  @override
  String get commonRemove => 'Remover';

  @override
  String get commonPhotos => 'Fotos';

  @override
  String shAddUpTo(String num) {
    return 'Adicione até $num fotos da sua pessoa';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num de $total fotos';
  }

  @override
  String get shFavs => 'Coisas favoritas';

  @override
  String get shFavsBody => 'Música, comida, lugar favorito…';

  @override
  String get shMessages => 'Mensagens';

  @override
  String get shMessagesBody => 'Deixe mensagenzinhas para ler quando quiser';

  @override
  String get shMemories => 'Memórias em comum';

  @override
  String get shMemoriesBody => 'Fixe as memórias favoritas que vocês enviaram';

  @override
  String get shLongPress =>
      'Segure qualquer item para removê-lo. Sua pessoa vê este cantinho na aba “De você”.';

  @override
  String get shNoPhotos => 'Nenhuma foto ainda';

  @override
  String get shNoMessages => 'Nenhuma mensagem ainda';

  @override
  String get shNoPinned => 'Nenhuma memória fixada ainda';

  @override
  String get commonRename => 'Renomear';

  @override
  String shTheme(String name) {
    return 'Tema $name';
  }

  @override
  String get shPin => 'Fixar uma memória';

  @override
  String get shPinBody => 'Escolha uma que vocês enviaram';

  @override
  String get shNoMemories => 'Nenhuma memória ainda';

  @override
  String get inOnDuosy => 'no Duosy';

  @override
  String get inTogether => 'juntos';

  @override
  String get inFriendship => 'de amizade';

  @override
  String get tallyTogether => 'juntos';

  @override
  String get tallyFriends => 'de amizade';

  @override
  String get inWeeks => 'Tempo juntos, semana a semana';

  @override
  String get inWho => 'Quem faz o quê';

  @override
  String get inMood => 'Humor, últimas 2 semanas';

  @override
  String get inNumbers => 'Em números';

  @override
  String get inMoments => 'Momentos marcantes';

  @override
  String inStreak(String num, String num2) {
    return 'Sequência de $num dias · recorde $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString toques de coração',
      one: '1 toque de coração',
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
  String get inConnected => 'Conectados no Duosy';

  @override
  String get inFirstPhoto => 'Primeira foto';

  @override
  String get inSendOne => 'Envie uma!';

  @override
  String get in7 => 'Sequência de 7 dias';

  @override
  String get in30 => 'Sequência de 30 dias';

  @override
  String get in100 => 'Sequência de 100 dias';

  @override
  String get inYear => 'Um ano inteiro';

  @override
  String get inBloom => 'Florida por completo!';

  @override
  String get in100Mem => '100 memórias em comum';

  @override
  String get inFirstHang => 'Primeiro rolê planejado e feito';

  @override
  String get inFirstDate => 'Primeiro encontro planejado e feito';

  @override
  String get inPlanOne => 'Planeje um';

  @override
  String get inFirstLetter => 'Primeira carta aberta';

  @override
  String get inWriteOne => 'Escreva uma';

  @override
  String get in25 => '25 motivos revelados';

  @override
  String get in50 => '50 perguntas do dia';

  @override
  String inReached(String num, String total) {
    return '$num de $total alcançadas';
  }

  @override
  String get inOffline =>
      'Isto precisa de internet. Verifique a conexão e toque para tentar de novo.';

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
      other: '$countString coisas compartilhadas em 8 semanas',
      one: '1 coisa compartilhada em 8 semanas',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Fotos, notas, mensagens, cartas, boas-noites e tarefas feitas',
      'other': 'Fotos, notas, mensagens, bilhetes de amor, boas-noites e tarefas feitas',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Fotos e notas';

  @override
  String get inW2 => 'Mensagens do chat';

  @override
  String get inW3 => 'Motivos, cartas e surpresas';

  @override
  String get inW4 => 'Boas-noites';

  @override
  String get inW5 => 'Tarefas feitas';

  @override
  String get inWNone => 'Comecem a compartilhar e vejam aqui quem faz o quê.';

  @override
  String get inMoodNone =>
      'Defina seu humor todo dia e as tendências aparecem aqui 😊';

  @override
  String inCommonYou(String mood) {
    return 'Seu humor mais comum: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'O humor mais comum de $name: $mood';
  }

  @override
  String get inN1 => 'fotos, notas e desenhos';

  @override
  String get inN2 => 'toques de coração';

  @override
  String get inN3 => 'toques de amor';

  @override
  String get inN4 => 'perguntas respondidas juntos';

  @override
  String get inN5 => 'pontuação média nos jogos';

  @override
  String inN6(String name) {
    return 'saudômetro (você · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · média $avg ❤️';
  }

  @override
  String get inN7 => 'noites em que os dois deram boa-noite';

  @override
  String get inN8 => 'motivos, cartas e surpresas';

  @override
  String get inMomentsNone =>
      'Reajam às fotos e adicionem momentos à linha do tempo para vê-los aqui.';

  @override
  String get clSpeaker => 'Alto-falante';

  @override
  String get clPhone => 'Celular';

  @override
  String get clHeadphones => 'Fones';

  @override
  String clBusy(String name) {
    return '$name está em outra chamada';
  }

  @override
  String clLeft(String time) {
    return 'Restam $time hoje';
  }

  @override
  String get clGoChat => 'Ir ao chat (a chamada continua)';

  @override
  String clOffline(String name) {
    return 'O celular de $name pode estar sem conexão';
  }

  @override
  String clMuted(String name) {
    return '$name silenciou o microfone';
  }

  @override
  String get clWeakYou => 'Sua conexão está fraca';

  @override
  String clWeak(String name) {
    return 'A conexão de $name está fraca';
  }

  @override
  String get clSettings => 'Abrir configurações';

  @override
  String get clPath => 'Permissões › Microfone › Permitir';

  @override
  String get clUnmute => 'Ativar som';

  @override
  String get clMute => 'Silenciar';

  @override
  String get clEnd => 'Encerrar';

  @override
  String get haOff =>
      'As notificações do Duosy estão desativadas, então as chamadas não tocam. Ative-as e as chamadas aparecem por cima.';

  @override
  String get haFull =>
      'O Android precisa da sua permissão para mostrar chamadas por cima da tela e na tela de bloqueio. Ative “Permitir notificações em tela cheia” para o Duosy.';

  @override
  String get haQuiet =>
      'As chamadas estão definidas para chegar em silêncio. Em “Chamadas recebidas”, ative a janela pop-up (ou defina como Urgente).';

  @override
  String get haFloat =>
      'Neste celular, apps novos só abrem janelas quando você permite. Em “Chamadas recebidas”, ative “Notificações flutuantes” / “Banners” (e a tela de bloqueio) para as chamadas aparecerem por cima.';

  @override
  String get haFine =>
      'As chamadas já devem aparecer por cima. Se alguma não apareceu, veja “Chamadas recebidas” nas configurações de notificação do Duosy.';

  @override
  String get haTitle => 'Deixe as chamadas aparecerem';

  @override
  String get haHint =>
      'Abra Configurações › Notificações › Duosy › Chamadas recebidas';

  @override
  String ocSemantics(String name, String status) {
    return 'Chamada com $name, $status. Toque para voltar à chamada.';
  }

  @override
  String get ocTap => 'Toque para voltar';

  @override
  String get pwCalls => '1 hora de chamadas por dia';

  @override
  String get pwPhotos => 'Fotos, notas e desenhos ilimitados';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Todos os pacotes de perguntas — conversa profunda, à distância, picante',
      'other': 'Todos os pacotes de perguntas — conversa profunda, à distância',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Contagens ilimitadas';

  @override
  String get pwMemories => 'Todas as memórias, para sempre';

  @override
  String get pwThemes => 'Todos os temas de widget e pacotes de figurinhas';

  @override
  String get pwFreezes => '3 protetores de sequência por mês';

  @override
  String get pwH1 => 'Ouçam um ao outro todo dia';

  @override
  String get pwH2 => 'Mantenham o amor fluindo';

  @override
  String get pwH3 => 'Contem os dias para tudo';

  @override
  String get pwH4 => 'Guardem cada memória';

  @override
  String get pwH5 => 'Liberem todos os pacotes de perguntas';

  @override
  String get pwH6 => 'Deixe o widget com a sua cara';

  @override
  String pwWelcome(String name) {
    return 'Boas-vindas ao Duosy Plus ✨ — $name também tem';
  }

  @override
  String pwOne(String name) {
    return 'Uma assinatura para você e $name.';
  }

  @override
  String get pwYearly => 'Anual';

  @override
  String get pwPerYear => '/ ano';

  @override
  String pwNote(String price) {
    return '$price / mês · economize 50%';
  }

  @override
  String get pwBest => 'Melhor preço';

  @override
  String get pwMonthly => 'Mensal';

  @override
  String get pwPerMonth => '/ mês';

  @override
  String get pwCancel => 'Cancele quando quiser';

  @override
  String pwHave(String name, String emoji) {
    return 'Você e $name têm o Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Gerenciar assinatura';

  @override
  String get pwDemoTurnOff => 'Demo: desativar Plus';

  @override
  String get pwSubscribe => 'Assinar';

  @override
  String pwPriceYear(String price) {
    return '$price/ano. Cancele quando quiser no Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/mês. Cancele quando quiser no Google Play.';
  }

  @override
  String get pwRestoring => 'Restaurando compras…';

  @override
  String get pwRestore => 'Restaurar compras';

  @override
  String get pwOn => 'O Plus está ativo';

  @override
  String get lkOffPin => 'Digite seu PIN para desativar o bloqueio';

  @override
  String get lkOff => 'O bloqueio do app está desativado';

  @override
  String get lkOn => 'O bloqueio do app está ativado';

  @override
  String get lkNow => 'Digite seu PIN atual';

  @override
  String get lkChanged => 'PIN alterado';

  @override
  String get lkTitle => 'Bloqueio do app';

  @override
  String get lkLock => 'Bloquear o Duosy';

  @override
  String get lkAsk => 'Pedir um PIN para abrir neste celular';

  @override
  String get lkFinger => 'Digital ou rosto';

  @override
  String get lkQuicker => 'Mais rápido que o PIN, que continua valendo';

  @override
  String get lkChange => 'Mudar PIN';

  @override
  String get lkAgain => 'Pedir de novo depois de sair';

  @override
  String get lkRight => 'Na hora';

  @override
  String get lkWidgets =>
      'Os widgets e as notificações continuam aparecendo na tela inicial e na de bloqueio. Esqueceu o PIN? Entrar de novo desativa o bloqueio.';

  @override
  String lkTooMany(String time) {
    return 'Tentativas demais. Tente de novo em $time.';
  }

  @override
  String get lkWrong => 'Esse não é o seu PIN';

  @override
  String get lkChoose => 'Escolha um PIN';

  @override
  String get lkOnce => 'Digite mais uma vez';

  @override
  String get lk4 => '4 números que você vai lembrar';

  @override
  String get lkSure => 'Para ter certeza';

  @override
  String get lkNoMatch => 'Não coincidem. Escolha um PIN de novo.';

  @override
  String get lkOpen => 'Abrir o Duosy';

  @override
  String get lkLocked => 'O Duosy está bloqueado';

  @override
  String get lkEnter => 'Digite seu PIN';

  @override
  String get lkForgot => 'Esqueceu o PIN?';

  @override
  String get lkForgotYour => 'Esqueceu seu PIN?';

  @override
  String get lkForgotBody =>
      'Saia e entre de novo com sua conta. Isso desativa o bloqueio, e nada do que vocês compartilharam se perde.';

  @override
  String lkTyped(String num, String total) {
    return '$num de $total números digitados';
  }

  @override
  String get lkUseFinger => 'Usar digital ou rosto';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString segundos',
      one: 'um segundo',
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
  String get tallyDay1 => 'Dia 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias $what',
      one: 'dia $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Planta na fase $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Planta na fase $num, murcha';
  }

  @override
  String get relToCouple => 'Mudar para casal?';

  @override
  String get relToFriends => 'Mudar para melhores amigos?';

  @override
  String relSwitchBody(String name) {
    return 'Isso muda para vocês dois: as cores, os pacotes de perguntas e como o app fala de vocês. $name também vai ver a mudança.';
  }

  @override
  String get relSwitch => 'Mudar';

  @override
  String get relNowCouple => 'Agora vocês são um casal 💑';

  @override
  String get relNowFriends => 'Agora vocês são melhores amigos 👯';

  @override
  String get relTogetherSince => 'Juntos desde';

  @override
  String get relFriendsSince => 'Amigos desde';

  @override
  String get relDateSaved => 'Data salva';

  @override
  String get relAnniversary => 'Nosso aniversário';

  @override
  String get relFriendiversary => 'Aniversário da amizade';

  @override
  String get relAdded => 'Adicionado às suas contagens 📅';

  @override
  String get relTitle => 'Relação';

  @override
  String relYouAnd(String name) {
    return 'Você e $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'juntos desde hoje',
      'other': 'amigos desde hoje',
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
      other: 'juntos há $countString dias',
      one: 'juntos há 1 dia',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'amigos há $countString dias',
      one: 'amigos há 1 dia',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'conexão em $date';
  }

  @override
  String get relType => 'Tipo de relação';

  @override
  String get relCouple => 'Casal';

  @override
  String get relBestFriends => 'Melhores amigos';

  @override
  String relShared(String name) {
    return 'Compartilhado com $name. Define as cores, os pacotes de perguntas e como o Duosy fala de vocês.';
  }

  @override
  String relIsMy(String name) {
    return 'Para mim, $name é…';
  }

  @override
  String relNotPicked(String name) {
    return '$name ainda não escolheu o que você é para ele ou ela.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name te chama de $label $emoji';
  }

  @override
  String get relNickname => 'Apelido';

  @override
  String get relTheirNick => 'Apelido da sua pessoa';

  @override
  String get relRemoveNick => 'Remover apelido';

  @override
  String get relNickRemoved => 'Apelido removido';

  @override
  String get relNickSaved => 'Apelido salvo';

  @override
  String get relSaveNick => 'Salvar apelido';

  @override
  String get relOnlyYou =>
      'Só você vê. Substitui o nome no seu app e no seu widget.';

  @override
  String get relAddDate => 'Adicione a data em que começaram';

  @override
  String get relRemoveDate => 'Remover data';

  @override
  String get relDateRemoved => 'Data removida';

  @override
  String get relCountAnn => 'Contar os dias para o nosso aniversário';

  @override
  String get relCountFr => 'Contar os dias para o aniversário da amizade';

  @override
  String relConnectedOn(String date) {
    return 'Conectados no Duosy em $date.';
  }

  @override
  String get relConnection => 'Conexão';

  @override
  String relUnpairQ(String name) {
    return 'Desconectar de $name?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Suas memórias, perguntas, contagens e a planta são excluídas após 7 dias. Até lá, vocês dois ainda podem exportar tudo ou se conectar de novo para manter tudo. $name vai receber um aviso.';
  }

  @override
  String get relUnpair => 'Desconectar';

  @override
  String relUnpairFrom(String name) {
    return 'Desconectar de $name';
  }

  @override
  String get relUnpairWhat =>
      'Exclui suas memórias, perguntas, contagens e a planta';

  @override
  String get ppProfile => 'Perfil';

  @override
  String get ppNot => 'Sem conexão';

  @override
  String get ppNotBody => 'Conecte-se com sua pessoa para ver o perfil dela.';

  @override
  String get ppPhoto => 'Foto do perfil';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji Para você: $label';
  }

  @override
  String ppCallsYou(String label) {
    return 'Te chama de $label';
  }

  @override
  String get ppCoupleChip => '💞 Casal';

  @override
  String get ppFriendsChip => '✨ Melhores amigos';

  @override
  String get ppMessage => 'Mensagem';

  @override
  String get ppCall => 'Ligar';

  @override
  String get ppSnap => 'Enviar um snap';

  @override
  String get ppLove => 'Enviar amor';

  @override
  String ppHow(String name) {
    return 'Como $name está';
  }

  @override
  String get ppNoMood => 'Sem humor hoje';

  @override
  String get ppNotSet => 'Ainda não definiu';

  @override
  String ppSet(String when) {
    return 'Definido $when';
  }

  @override
  String get ppYouTwo => 'Vocês dois';

  @override
  String ppSince(String date) {
    return 'Desde $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'Sequência de $num dias · recorde $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'Sequência de $num dias · a melhor até agora';
  }

  @override
  String ppLast(String date) {
    return 'Juntos pela última vez: $date';
  }

  @override
  String get ppNick => 'Apelido e como vocês se chamam';

  @override
  String get ppInSettings => 'Nas configurações da relação';

  @override
  String get ppSameTime => 'Mesmo horário que você';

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
    return '$span à sua frente';
  }

  @override
  String ppBehind(String span) {
    return '$span atrás de você';
  }

  @override
  String ppIts(String time) {
    return 'Lá são $time';
  }

  @override
  String ppStatus(String when) {
    return 'Status · $when';
  }

  @override
  String mdSee(String name) {
    return '$name já pode ver';
  }

  @override
  String get mdTitle => 'Humor e status';

  @override
  String mdTheirs(String name, String mood) {
    return 'Humor de $name: $mood';
  }

  @override
  String get mdHow => 'Como você se sente?';

  @override
  String get mdStatus => 'Status';

  @override
  String get mdUpTo => 'O que você está fazendo?';

  @override
  String get commonClear => 'Limpar';

  @override
  String mdShare(String name) {
    return 'Compartilhar com $name';
  }

  @override
  String get alWhen => 'Quando vocês se viram pela última vez?';

  @override
  String alSaved(String emoji) {
    return 'Salvo $emoji';
  }

  @override
  String alTell(String name) {
    return 'Diga ao Duosy quando você viu $name pela última vez e o widget conta o tempo para você.';
  }

  @override
  String alLast(String when) {
    return 'Último encontro $when';
  }

  @override
  String alNow(String emoji) {
    return 'Estamos juntos agora $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Aproveitem cada minuto $emoji';
  }

  @override
  String get alPick => 'Escolher quando nos vimos';

  @override
  String get alShows => 'O que ele mostra';

  @override
  String get alS1 => 'Uma foto diferente das suas memórias a cada dia';

  @override
  String alS2(String name) {
    return 'Uma frase fofa do dia ou a última mensagem rápida de $name';
  }

  @override
  String get alS3 => 'Há quanto tempo vocês não se veem';

  @override
  String get wdAdd => 'Adicionar à tela inicial';

  @override
  String get alPath =>
      'Segure a tela inicial → Widgets → Duosy → Sempre comigo';

  @override
  String alChip(String emoji) {
    return '$emoji Sempre comigo';
  }

  @override
  String get asNever => 'Último encontro?';

  @override
  String asNow(String emoji) {
    return 'Juntos agora $emoji';
  }

  @override
  String asHours(String num) {
    return 'Se viram há $num h';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString dias desde a última vez',
      one: '1 dia desde a última vez',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title está na sua tela inicial $emoji';
  }

  @override
  String get wdTheme => 'Tema';

  @override
  String wdUnlock(String name) {
    return 'Liberar $name com o Plus';
  }

  @override
  String get wdAd => 'Assista a um anúncio para testar por 24 h';

  @override
  String wdTrying(String name, String emoji) {
    return 'Testando $name por 24 horas $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Usar $name nos meus widgets';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Seus widgets agora são $name $emoji';
  }

  @override
  String get wdHelp => 'Ajuda com os widgets';

  @override
  String wdOnYour(String name) {
    return '$name, na sua tela inicial';
  }

  @override
  String get wdTapSizes =>
      'Toque em um widget para ver os tamanhos, ou em + para adicionar';

  @override
  String get wdLatest => 'Última foto';

  @override
  String get wdLove => 'Foto de amor';

  @override
  String wdLatestBody(String name) {
    return 'A última foto, nota ou desenho de $name';
  }

  @override
  String get wdCountdown => 'Contagem';

  @override
  String get wdCountBody => 'Os dias até vocês se verem';

  @override
  String get wdStreakPlant => 'Planta da sequência';

  @override
  String get wdLovePlant => 'Planta do amor';

  @override
  String get wdPlantBody => 'A planta e a sequência de vocês';

  @override
  String get wdAlwaysBody => 'Uma memória, uma frase fofa, o tempo longe';

  @override
  String get wdAdded => 'Adicionado';

  @override
  String wdSizes(String num) {
    return '$num tamanhos';
  }

  @override
  String wdIsAdded(String title) {
    return '$title adicionado';
  }

  @override
  String wdAddNamed(String title) {
    return 'Adicionar $title';
  }

  @override
  String wdWaiting(String name) {
    return 'Esperando a primeira foto de $name';
  }

  @override
  String get wdAddDate => 'Adicionar uma data';

  @override
  String get wdToday => 'Hoje!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias para $title',
      one: 'dia para $title',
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
      other: 'dias',
      one: 'dia',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Dia 1';

  @override
  String get wdThinking => 'Pensando em você 💭';

  @override
  String get wdNextUp => '🎉 A seguir';

  @override
  String get wdNextDate => '💕 Próximo encontro';

  @override
  String get wdOurStreak => '🌱 Nossa planta';

  @override
  String get wdOurLove => '🌱 Nossa planta do amor';

  @override
  String get wdStartStreak => 'Comecem a sequência hoje 🌱';

  @override
  String get wdNeeds => 'Precisa de carinho 💧';

  @override
  String get wdAtSize =>
      'Adicionado neste tamanho. Segure-o para redimensionar.';

  @override
  String wdAddedSize(String size) {
    return 'Adicionado: $size. Segure e arraste as bordas.';
  }

  @override
  String get wdAnother => 'Adicionar outro';

  @override
  String get wdHow => 'Como adicionar';

  @override
  String wdDrop(String title) {
    return '“$title” no lugar';
  }

  @override
  String get wdSetMet => 'Definir quando se viram';

  @override
  String get ugTime => 'Hora de atualizar';

  @override
  String get ugBody =>
      'Esta versão do Duosy é antiga demais para acompanhar sua pessoa. Atualize para continuar — tudo o que vocês compartilharam está a salvo.';

  @override
  String get ugUpdate => 'Atualizar o Duosy';

  @override
  String get uiLoading => 'Carregando';

  @override
  String get uiOffline =>
      'Sem internet · O que você enviar sai quando a conexão voltar';

  @override
  String get uiOnline => 'Conexão de volta';

  @override
  String get uiHide => 'Ocultar isto';

  @override
  String get uiNotNow => 'Agora não';

  @override
  String uiOf(String num, String total) {
    return '$num de $total concluídos';
  }

  @override
  String get wdOnHomeShort => 'Na sua tela inicial';

  @override
  String get appTagline => 'Um app para casais e besties';

  @override
  String get ntPerson => 'Sua pessoa';

  @override
  String ntCallWith(String name) {
    return 'Chamada com $name';
  }

  @override
  String get ntMissedCall => 'Chamada perdida';

  @override
  String get ntCallBack => 'Retornar';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString mensagens novas',
      one: '1 mensagem nova',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Admiração secreta 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name te enviou uma nota',
      'doodle': '$name te enviou um desenho',
      'location': '$name te enviou onde está',
      'other': '$name te enviou uma foto',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Uma admiração secreta te enviou uma nota 🕵️',
      'doodle': 'Uma admiração secreta te enviou um desenho 🕵️',
      'location': 'Uma admiração secreta te enviou onde está 🕵️',
      'other': 'Uma admiração secreta te enviou uma foto 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Já está na sua tela inicial';

  @override
  String get ntTapOneBack => 'Toque para enviar uma de volta';

  @override
  String get ntTapBack => 'Toque de volta para essa pessoa saber.';

  @override
  String get ntRevealed => 'Respostas reveladas! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Veja o que $name disse sobre “$question”';
  }

  @override
  String get ntMissRevealed => 'Saudômetro revelado 🥺';

  @override
  String ntMissHow(String name) {
    return 'Quanta saudade você tem de $name?';
  }

  @override
  String get ntMissWho => 'Veja quem sente mais saudade';

  @override
  String ntMissAnswered(String name) {
    return '$name já respondeu. Responda para ver 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Um novo motivo de $name $emoji';
  }

  @override
  String get ntReasonReady => 'O motivo de hoje está pronto. Toque para ler.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Uma carta de $name acabou de abrir $emoji';
  }

  @override
  String get ntRead => 'Toque para ler';

  @override
  String ntSurprise(String name) {
    return '$name te enviou uma surpresa 🎁';
  }

  @override
  String get ntUnwrap => 'Toque para desembrulhar';

  @override
  String ntGoodnight(String name) {
    return '$name deu boa-noite 🌙';
  }

  @override
  String get ntSweet => 'Bons sonhos para vocês dois 💫';

  @override
  String get ntSayBack => 'Retribua o boa-noite';

  @override
  String ntGuessed(String name) {
    return '$name terminou de adivinhar 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name te enviou um jogo — sua vez!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name terminou — sua vez!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Acertou $num/$total. Veja os resultados';
  }

  @override
  String get ntGameHow => 'Quanto você conhece a sua pessoa?';

  @override
  String ntBegan(String time) {
    return 'Isto começou às $time';
  }

  @override
  String get ntOnline => 'Online';

  @override
  String get ntInPerson => 'Pessoalmente';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Hora do rolê!',
      'romantic': 'Hora do seu encontro!',
      'meetup': 'Hora de se ver!',
      'trip': 'Hora da sua viagem!',
      'call': 'Hora da sua ligação!',
      'birthday': 'Hoje é aniversário!',
      'anniversary': 'É o aniversário de vocês!',
      'other': 'Chegou a hora!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Hoje tem rolê!',
      'romantic': 'Seu encontro é hoje!',
      'meetup': 'Hoje vocês se veem!',
      'trip': 'Sua viagem começa hoje!',
      'call': 'Sua ligação é hoje!',
      'birthday': 'Hoje é aniversário!',
      'anniversary': 'É o aniversário de vocês!',
      'other': 'É hoje!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'em $date';
  }

  @override
  String get adSponsored => 'Patrocinado';

  @override
  String adRewardCountdown(String seconds) {
    return 'Anúncio de teste — sua recompensa será liberada em $seconds s';
  }

  @override
  String get adSkipNoReward => 'Pular (sem recompensa)';

  @override
  String get pwDemoNoCharge => 'Modo demo: sem cobrança real.';

  @override
  String get pwDemoNothingRestore =>
      'Não há compras para restaurar no modo demo';

  @override
  String get widgetHelpSamsungBattery =>
      'Configurações → Apps → Duosy → Bateria → Sem restrições';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Configurações → Apps → Gerenciar apps → Duosy → Inicialização automática: Ativada';

  @override
  String get widgetHelpXiaomiBattery => 'Economia de bateria → Sem restrições';

  @override
  String get widgetHelpOppoBattery =>
      'Configurações → Bateria → Duosy → Permitir atividade em segundo plano';

  @override
  String get widgetHelpOppoAutostart =>
      'Configurações → Apps → Duosy → Inicialização automática: Ativada';

  @override
  String get widgetHelpVivoBattery =>
      'Configurações → Bateria → Consumo em segundo plano → Duosy: Permitir';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Gerenciador de apps → Inicialização automática → Duosy: Ativada';

  @override
  String get widgetHelpPixelBattery =>
      'Configurações → Apps → Duosy → Uso da bateria pelo app → Sem restrições';

  @override
  String get startupTitle => 'Vamos tentar de novo';

  @override
  String get startupErrorBody =>
      'Não foi possível iniciar o Duosy. Tente novamente.';

  @override
  String get startupTimeoutBody =>
      'O Duosy está demorando mais que o esperado para iniciar. Tente novamente.';

  @override
  String get diagTitle => 'Estado dos widgets';

  @override
  String get diagIntro => 'Veja o que pode atrasar os widgets da tela inicial.';

  @override
  String get diagLastUpdate => 'Última atualização dos dados';

  @override
  String get diagNever => 'Nenhuma atualização registrada ainda';

  @override
  String get diagSyncHint =>
      'Salvos neste celular; a tela inicial pode atualizar depois.';

  @override
  String get diagPending => 'Envios pendentes';

  @override
  String get diagQueueHint =>
      'Os envios salvos aguardam internet. Tente reenviar as mensagens com falha no Chat.';

  @override
  String get diagNotifications => 'Permissão de notificações';

  @override
  String get diagAllowed => 'Permitidas';

  @override
  String get diagBlocked => 'Bloqueadas';

  @override
  String get diagUnknown => 'Não foi possível verificar';

  @override
  String get diagBattery => 'Atividade em segundo plano';

  @override
  String get diagBatteryRestricted => 'Uso em segundo plano restrito';

  @override
  String get diagBatterySaver => 'Economia de bateria ativada';

  @override
  String get diagBatteryExempt => 'Sem otimização de bateria';

  @override
  String get diagBatteryOptimized => 'Otimização de bateria ativa';

  @override
  String get diagBatteryHint =>
      'As configurações de bateria ou início automático do celular ainda podem atrasar as atualizações.';

  @override
  String get diagRefresh => 'Verificar novamente';

  @override
  String get diagChecking => 'Verificando…';

  @override
  String get diagSettingsFailed =>
      'Não foi possível abrir as configurações. Veja a ajuda para seu celular.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending aguardando · $failed com falha';
  }

  @override
  String get metricsTitle => 'Uso e desempenho';

  @override
  String get metricsBody =>
      'Medição opcional pelo Firebase de conexão, widgets e velocidade. Usa um ID da instância do app, nunca mensagens, fotos, nome ou código de convite. Desativada por padrão; altere quando quiser.';

  @override
  String get metricsSaveFailed =>
      'Não foi possível salvar sua escolha. Tente novamente.';

  @override
  String get previewTitle => 'Prévia das notificações';

  @override
  String get previewHint =>
      'Neste celular, bloqueado ou desbloqueado. Os modos privados ocultam fotos e bolhas de chat. O Android pode ocultar mais. Widgets e telas de alarme são separados.';

  @override
  String get previewFull => 'Conteúdo completo';

  @override
  String get previewFullHint => 'Mostra o remetente, o texto e as fotos.';

  @override
  String get previewName => 'Só o nome';

  @override
  String get previewNameHint =>
      'Mostra o nome com uma mensagem genérica. Sem remetente conhecido, mostra Duosy.';

  @override
  String get previewGeneric => 'Mensagem genérica';

  @override
  String get previewGenericHint =>
      'Mostra Duosy e uma mensagem genérica, sem nome, texto privado ou foto.';

  @override
  String get previewSaving => 'Salvando…';

  @override
  String get previewSaveFailed =>
      'Não foi possível salvar. Conecte-se à internet e tente novamente.';

  @override
  String get ntPrivatePreview => 'Abra o Duosy para ver sua notificação.';

  @override
  String get libraryTitle => 'Pesquisar na conversa';

  @override
  String get libraryRefresh => 'Atualizar';

  @override
  String get librarySearch => 'Pesquisar mensagens e legendas';

  @override
  String get libraryAll => 'Tudo';

  @override
  String get libraryStarred => 'Com estrela';

  @override
  String get libraryText => 'Texto';

  @override
  String get libraryPhotos => 'Fotos';

  @override
  String get libraryVoice => 'Voz';

  @override
  String get libraryPrivateHint =>
      'As estrelas são sincronizadas em privado com a tua conta. Não preservam mensagens temporárias.';

  @override
  String get libraryHint =>
      'A pesquisa decorre neste dispositivo. Carrega mensagens antigas para pesquisar mais atrás.';

  @override
  String get libraryError => 'Não foi possível carregar mensagens. Atualiza.';

  @override
  String get libraryStarEmpty => 'Não há mensagens com estrela disponíveis.';

  @override
  String get libraryEmpty => 'Sem resultados no histórico carregado.';

  @override
  String get libraryOffline =>
      'A mostrar o histórico em cache. Liga-te e atualiza para obter resultados atuais.';

  @override
  String get libraryStop => 'Parar';

  @override
  String get libraryOlder => 'Pesquisar mensagens antigas';

  @override
  String get librarySearching => 'A pesquisar mensagens antigas…';

  @override
  String get libraryUnstar => 'Remover estrela';

  @override
  String get libraryStar => 'Marcar com estrela privada';

  @override
  String get libraryStarFailed =>
      'Não foi possível atualizar a estrela. Tenta novamente.';

  @override
  String get libraryUnavailable =>
      'Esta mensagem ou conversa já não está disponível.';
}
