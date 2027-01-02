// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get navHome => '홈';

  @override
  String get navTogether => '함께';

  @override
  String get navSend => '보내기';

  @override
  String get navSendHint => '짝꿍 위젯으로 보내기';

  @override
  String get navMemories => '추억';

  @override
  String get navMe => '나';

  @override
  String get commonCancel => '취소';

  @override
  String get commonOk => '확인';

  @override
  String get commonSomethingWrong => '문제가 생겼어요. 다시 시도해 주세요.';

  @override
  String get commonOn => '켜짐';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일',
      one: '$countString일',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => '짝꿍';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': '이 편지를 버릴까요?',
      'surprise': '이 서프라이즈를 버릴까요?',
      'changes': '변경 내용을 버릴까요?',
      'question': '이 질문을 버릴까요?',
      'other': '버릴까요?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => '여기에 쓴 내용이 사라져요.';

  @override
  String get discardOk => '버리기';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': '여자친구',
      'boyfriend': '남자친구',
      'partner': '애인',
      'wife': '아내',
      'husband': '남편',
      'fiance': '약혼자',
      'best_friend': '절친',
      'bff': 'BFF',
      'bestie': '베프',
      'sibling': '형제자매',
      'other': '애인',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => '연결되지 않음';

  @override
  String meIsYour(String name, String label) {
    return '$name님은 나의 $label';
  }

  @override
  String meCoupleWith(String name) {
    return '$name님과 커플';
  }

  @override
  String meFriendsWith(String name) {
    return '$name님과 절친';
  }

  @override
  String get meSinceToday => '오늘부터';

  @override
  String meSinceDate(String date) {
    return '$date부터';
  }

  @override
  String get meSetMood => '기분 설정하기';

  @override
  String meAddStatus(String name) {
    return '$name님이 볼 상태 메시지 추가';
  }

  @override
  String get meWidgets => '위젯';

  @override
  String get meWidgetsThemes => '내 위젯과 테마';

  @override
  String get widgetHelpTitle => '위젯이 업데이트되지 않나요?';

  @override
  String get settingsTitle => '설정';

  @override
  String mePartnerProfile(String name) {
    return '$name님의 프로필';
  }

  @override
  String get settingsRelationship => '우리 관계';

  @override
  String get meInsights => '우리의 기록';

  @override
  String get meNotificationsAppearance => '알림 및 화면';

  @override
  String get privacyTitle => '개인정보 및 데이터';

  @override
  String get helpTitle => '도움말 및 의견';

  @override
  String get signOut => '로그아웃';

  @override
  String get meDemoMode => '데모 모드 (이 기기에서만)';

  @override
  String get meEditProfile => '프로필 수정';

  @override
  String get mePlusActive => 'Duosy Plus 사용 중';

  @override
  String get mePlusGet => 'Duosy Plus 시작하기';

  @override
  String mePlusShared(String name) {
    return '$name님과 함께 사용 중';
  }

  @override
  String get mePlusPitch => '무제한 보내기, 모든 팩, 모든 추억을 두 사람 모두에게';

  @override
  String get settingsRelationshipRow => '관계 종류, 호칭, 기념일';

  @override
  String get settingsCouple => '커플';

  @override
  String get settingsBestFriends => '절친';

  @override
  String get settingsNicknameFriends => '별명, 친구가 된 날';

  @override
  String get settingsNicknameCouple => '별명, 사귀기 시작한 날';

  @override
  String get settingsNotifications => '알림';

  @override
  String get settingsTaps => '\"생각나\" 탭';

  @override
  String get settingsDailyQuestion => '오늘의 질문';

  @override
  String get settingsChat => '채팅과 잘 자 인사';

  @override
  String get settingsReminders => '식물과 캘린더 알림';

  @override
  String get settingsPhotos => '사진, 메모, 낙서';

  @override
  String get settingsPhotosHint => '항상 위젯으로 도착해요. 소리는 Android 설정에서 바꿀 수 있어요.';

  @override
  String get settingsAlwaysOn => '항상 켜짐';

  @override
  String get settingsQuietHours => '방해 금지 시간';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · 위젯은 조용히 업데이트돼요';
  }

  @override
  String get settingsQuietOff => '밤에는 알림을 멈춰요';

  @override
  String get settingsFrom => '시작';

  @override
  String get settingsTo => '종료';

  @override
  String get settingsQuietStartSame => '종료와 다른 시작 시간을 골라 주세요';

  @override
  String get settingsQuietEndSame => '시작과 다른 종료 시간을 골라 주세요';

  @override
  String get settingsAllowNotifications => '알림 허용';

  @override
  String get settingsAndroidPermission => 'Android 권한';

  @override
  String get settingsNotificationsOn => '알림이 켜져 있어요';

  @override
  String get settingsNotificationsOff => '알림이 꺼져 있어요. 언제든지 여기서 켤 수 있어요.';

  @override
  String get settingsTurnOnAllow => 'Duosy의 \"알림 허용\"을 켜 주세요';

  @override
  String get settingsEnableInAndroid => 'Android 설정에서 알림을 켜 주세요';

  @override
  String get settingsCallPopup => '수신 전화 팝업';

  @override
  String get settingsCallPopupHint => '전화가 화면 위에 표시되게 해요';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSheetHint => '이 휴대폰의 Duosy 언어예요. 짝꿍의 언어는 그대로예요.';

  @override
  String get settingsLanguagePhone => '휴대폰과 동일';

  @override
  String get settingsAppearance => '화면 모드';

  @override
  String get settingsThemeSystem => '시스템';

  @override
  String get settingsThemeLight => '라이트';

  @override
  String get settingsThemeDark => '다크';

  @override
  String get settingsTextSize => '글자 크기는 Android 글꼴 크기 설정을 따라요.';

  @override
  String get signOutTitle => '로그아웃할까요?';

  @override
  String get signOutBody => '다시 로그인할 때까지 위젯에 \"Duosy를 열어 연결하기\"가 표시돼요.';

  @override
  String get deleteTitle => '계정을 삭제할까요?';

  @override
  String get deleteBody => '프로필, 보낸 모든 것, 연결이 영구적으로 삭제돼요. 되돌릴 수 없어요.';

  @override
  String get deleteOk => '영구 삭제';

  @override
  String get deleteProgress => '계정을 삭제하는 중… 몇 분 걸릴 수 있어요.';

  @override
  String get exportBusy => '아직 내보내는 중이에요. 준비되면 열려요.';

  @override
  String get exportStarted => '내보내는 중… 몇 분 걸릴 수 있어요. 준비되면 열려요.';

  @override
  String get exportEmpty => '아직 내보낼 것이 없어요';

  @override
  String get exportShareText => 'Duosy 추억 내보내기';

  @override
  String get privacyOnPhone => '이 휴대폰';

  @override
  String get privacyAppLock => '앱 잠금';

  @override
  String get privacyAppLockHint => 'Duosy를 열 때 PIN을 물어봐요';

  @override
  String get privacyYourMemories => '내 추억';

  @override
  String get privacyExport => '우리 추억 내보내기';

  @override
  String get privacyExportHint => '사진과 JSON 파일';

  @override
  String privacyUnpair(String name) {
    return '$name님과 연결 끊기';
  }

  @override
  String get privacyUnpairHint => '함께한 추억은 7일 후에 삭제돼요';

  @override
  String privacyUnpairTitle(String name) {
    return '$name님과 연결을 끊을까요?';
  }

  @override
  String privacyUnpairBody(String name) {
    return '함께한 추억, 질문, 디데이, 식물은 7일 후에 삭제돼요. 그때까지는 두 사람 모두 내보내거나, 다시 서로 연결해 모두 지킬 수 있어요. $name님에게 알림이 가요.';
  }

  @override
  String get privacyUnpairOk => '연결 끊기';

  @override
  String get privacyAccount => '계정';

  @override
  String get privacyDelete => '내 계정 삭제';

  @override
  String get privacyDeleteHint => '보낸 모든 것까지 영구적으로 삭제';

  @override
  String get privacyLegal => '약관';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get privacyTerms => '이용약관';

  @override
  String get privacyByDesign => '처음부터 비공개';

  @override
  String privacyPromise(String name) {
    return '공개 프로필도, 검색도, 낯선 사람도 없어요. 공유한 것은 나와 $name님만 볼 수 있어요. 사진의 위치 정보는 지워져요. 데이터는 전송과 저장 중에 암호화돼요 (종단간 암호화는 아니에요).';
  }

  @override
  String get privacyNoStrangers => '낯선 사람 없음';

  @override
  String get privacyNoLocation => '사진 위치 정보 없음';

  @override
  String get privacyEncrypted => '암호화';

  @override
  String get helpCommon => '자주 묻는 질문';

  @override
  String get helpFastQ => '사진은 얼마나 빨리 도착하나요?';

  @override
  String get helpFastA =>
      '보통 몇 초 안에 도착해요. 배터리를 아끼려고 백그라운드 작업을 늦추는 휴대폰도 있어요. \"위젯이 업데이트되지 않나요?\"를 확인해 주세요.';

  @override
  String get helpPlusQ => 'Duosy Plus는 함께 쓸 수 있나요?';

  @override
  String get helpPlusA =>
      '네. 구독 하나로 두 사람 모두 쓸 수 있어요. 연결을 끊으면 Plus는 구매한 사람에게 남아요.';

  @override
  String get helpConnectQ => '어떻게 연결하나요?';

  @override
  String get helpConnectA =>
      '한 사람이 \"짝꿍 초대하기\"를 눌러 6자리 코드(또는 링크)를 보내요. 다른 사람은 \"코드가 있어요\"를 누르고 입력해요. 코드가 확인되면 바로 연결돼요. 커플인지 절친인지는 초대한 사람이 골라요. 관계 종류는 나중에 설정 → 우리 관계에서 바꿀 수 있어요.';

  @override
  String get helpStreakQ => '연속 기록은 어떻게 쌓이나요?';

  @override
  String get helpStreakA =>
      '무언가 보내기, 하트 누르기, 오늘의 질문에 답하기. 두 사람 모두 하나라도 하면 하루가 쌓여요.';

  @override
  String get helpChangeQ => '짝꿍을 바꿀 수 있나요?';

  @override
  String get helpChangeA => '개인정보 및 데이터에서 연결을 끊은 뒤 새로운 사람을 초대하세요.';

  @override
  String get helpTouch => '문의하기';

  @override
  String get helpReport => '문제 신고';

  @override
  String get helpReportHint => '무엇이 잘못됐는지 알려 주세요';

  @override
  String get helpRate => 'Duosy 평가하기';

  @override
  String get helpRateHint => '저희가 성장하는 데 큰 힘이 돼요';

  @override
  String get helpHeroTitle => '무엇을 도와드릴까요?';

  @override
  String get helpHeroBody => '아래에서 빠른 답을 찾거나 메시지를 보내 주세요. 모두 읽고 있어요.';

  @override
  String get widgetHelpRefresh => '지금 위젯 새로고침';

  @override
  String get widgetHelpRefreshed => '위젯을 새로고침했어요';

  @override
  String get widgetHelpStuck =>
      '아직도 안 되나요? 위젯을 지웠다가 다시 추가하거나 휴대폰을 다시 시작해 보세요. Duosy를 열면 위젯은 항상 새로고침돼요.';

  @override
  String get widgetHelpNote =>
      '배터리를 아끼려고 백그라운드 앱을 멈추는 휴대폰이 있어서 위젯이 늦어질 수 있어요. 대부분의 기기는 이 방법으로 해결돼요:';

  @override
  String get chatHeads => '채팅 헤드';

  @override
  String get chatHeadsOff => '메신저처럼 메시지가 다른 앱 위에 떠요';

  @override
  String get chatHeadsOn => '메시지가 다른 앱 위에 떠요 · 눌러서 채팅';

  @override
  String get chatHeadsBlocked => 'Duosy 버블이 꺼져 있어요 · \"허용\"을 누르세요';

  @override
  String get chatHeadsAllow => '허용';

  @override
  String get bubbleNotPaired => '먼저 Duosy를 열어 짝꿍과 연결하세요 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      '설정 → 배터리 → 백그라운드 사용 제한 → \"절전 앱\"에서 Duosy 빼기';

  @override
  String get widgetHelpXiaomiLock => '최근 앱에서 Duosy를 길게 누르기 → 잠그기';

  @override
  String get widgetHelpHuaweiManual =>
      '설정 → 배터리 → 앱 실행 → Duosy → 수동으로 관리, 세 가지 모두 켜기';

  @override
  String get widgetHelpPixel => 'Google Pixel 및 기타';

  @override
  String get homeFindWidgets => '위젯은 \"나\" 탭에 있어요';

  @override
  String homeLatestFrom(String name) {
    return '$name님의 최신 소식';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString개 전송 대기 중 · 다시 온라인이 되면 보내져요';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': '사진을 보내지 못했어요',
      'note': '메모를 보내지 못했어요',
      'doodle': '낙서를 보내지 못했어요',
      'voice_message': '음성 메시지를 보내지 못했어요',
      'heart_tap': '하트를 보내지 못했어요',
      'letter': '편지를 보내지 못했어요',
      'surprise': '서프라이즈를 보내지 못했어요',
      'answer': '답을 보내지 못했어요',
      'snap': '스냅을 보내지 못했어요',
      'tap': '탭을 보내지 못했어요',
      'other': '메시지를 보내지 못했어요',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString개를 보내지 못했어요';
  }

  @override
  String get homeMorning => '좋은 아침';

  @override
  String get homeHey => '안녕';

  @override
  String get homeEvening => '좋은 저녁';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name님의 기분: $mood';
  }

  @override
  String homeReady(String name) {
    return '$name님과 좋은 하루 보낼 준비 됐나요?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': '행복해요',
      'Loved': '사랑받아요',
      'Sleepy': '졸려요',
      'Sick': '아파요',
      'Stressed': '스트레스',
      'Excited': '신나요',
      'Sad': '슬퍼요',
      'Busy': '바빠요',
      'Calm': '차분해요',
      'Hungry': '배고파요',
      'Cold': '추워요',
      'Tired': '피곤해요',
      'other': '행복해요',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => '연속 기록';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일',
      one: '일',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => '식물';

  @override
  String get homePlantWilted => '사랑이 필요해요';

  @override
  String get homePlantOf => '/ 8단계';

  @override
  String get homeCountdown => '디데이';

  @override
  String get homeNextUp => '다음 일정';

  @override
  String get homeNextDate => '다음 데이트';

  @override
  String get homeToday => '오늘';

  @override
  String get homeAddOne => '추가하기';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일 남음',
      one: '일 남음',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return '나와 $name님';
  }

  @override
  String get homeSendPhoto => '사진 보내기';

  @override
  String homeSendPhotoHint(String name) {
    return '$name님의 홈 화면에 도착해요';
  }

  @override
  String get homeAnswerToday => '오늘의 질문에 답하기';

  @override
  String get homeNewQuestion => '매일 아침 새로운 질문';

  @override
  String get homeSendTap => '하트 보내기';

  @override
  String get homeSendTapHint => '\"생각나\"를 전하는 부드러운 진동';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name님이 느낄 거예요 $emoji';
  }

  @override
  String get homeProgress => '오늘의 진행 상황';

  @override
  String get homeAllDone => '모두 완료 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString개 남음';
  }

  @override
  String homeNext(String title) {
    return '다음: $title';
  }

  @override
  String get homeRituals => '오늘의 우리 루틴';

  @override
  String get homeWidgetNudge => 'Duosy 위젯을 홈 화면에 추가하면 아무것도 놓치지 않아요';

  @override
  String homeWaitingPhoto(String name) {
    return '$name님의 첫 사진을 기다리는 중';
  }

  @override
  String get homeSendFirst => '먼저 보내 보는 건 어때요?';

  @override
  String get homeSecret => '비밀 팬';

  @override
  String homeLatestSpoken(String name, String caption) {
    return '$name님의 최신 소식. $caption. 열어서 답장하기';
  }

  @override
  String get homeReply => '답장';

  @override
  String homeTapSent(String label, String emoji) {
    return '\"$label\" 보냄 $emoji';
  }

  @override
  String get homeHeartTap => '하트 탭';

  @override
  String get homeLoveTap => '러브 탭';

  @override
  String homeThinkingOf(String name) {
    return '$name님이 생각나나요?';
  }

  @override
  String get homeTapHint => '하트를 누르거나 짧은 메시지를 보내세요';

  @override
  String homeTapSpoken(String name) {
    return '$name님에게 \"생각나\" 보내기';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': '하트',
      'thinking': '생각나',
      'miss': '보고 싶어',
      'hug': '포옹',
      'kiss': '뽀뽀',
      'proud': '자랑스러워',
      'love': '사랑해',
      'other': '하트',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name님이 계속 나를 생각하고 있어요',
      'miss': '$name님이 나를 정말 보고 싶어 해요',
      'hug': '$name님이 따뜻한 포옹을 보냈어요',
      'kiss': '$name님이 뽀뽀를 보냈어요',
      'proud': '$name님이 나를 정말 자랑스러워해요',
      'love': '$name님이 나를 사랑해요',
      'other': '$name님이 나를 생각하고 있어요',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => '둘 다 답했어요. 눌러서 보기! 👀';

  @override
  String homeWaitingFor(String name) {
    return '$name님을 기다리는 중…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name님이 답했어요. 이제 내 차례!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return '답하면 $name님의 답을 볼 수 있어요';
  }

  @override
  String get homeQuestionOfDay => '오늘의 질문';

  @override
  String get homeChat => '채팅';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '채팅, 안 읽은 메시지 $countString개';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name님이 잘 자라고 인사했어요 💤';
  }

  @override
  String get homeGoodnight => '잘 자 인사';

  @override
  String get homeGoodnightHint => '오늘 가장 좋았던 순간을 나눠요';

  @override
  String homeLetterOpened(String name) {
    return '$name님의 편지가 방금 열렸어요';
  }

  @override
  String homeSurprise(String name) {
    return '$name님이 서프라이즈를 보냈어요';
  }

  @override
  String homeReason(String name) {
    return '$name님의 오늘의 이유가 도착했어요';
  }

  @override
  String get homeTapOpen => '눌러서 열기';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '눌러서 열기 · $countString개 더 있어요';
  }

  @override
  String get homeOnThisDay => '그날의 오늘';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString년 전',
      one: '$countString년 전',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => '방금';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString분 전';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString시간 전';
  }

  @override
  String get agoYesterday => '어제';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString일 전';
  }

  @override
  String get popupShow => '일정을 화면에 표시';

  @override
  String get popupShowHint => '시간이 되면 잠금 화면에서도 일정이 저절로 열려요. 눌러서 허용하세요.';

  @override
  String get popupAlarms => '알람 허용';

  @override
  String get popupAlarmsHint => '이 휴대폰에서 일정이 제시간에 열리고 울려요. 눌러서 허용하세요.';

  @override
  String get popupLater => '나중에 캘린더에서 켤 수 있어요';

  @override
  String get popupAlarmTitle => '알람이 울릴 때 화면에서 보기';

  @override
  String get popupMissTitle => '놓치지 마세요';

  @override
  String get popupAlarmBody => '휴대폰이 잠겨 있어도 화면에 열려서, 끄거나 나중에 다시 울리게 할 수 있어요.';

  @override
  String get popupMissBody =>
      '시간이 되면 다른 앱 위나 잠금 상태에서도 Duosy가 화면에 열려요. 소리는 나지 않아요.';

  @override
  String get popupOverlayStep =>
      '이제 휴대폰 설정이 열려요. Duosy를 찾아 \"다른 앱 위에 표시\"를 켠 다음 돌아오세요.';

  @override
  String get popupExactTitle => '제시간에';

  @override
  String get popupExactBody =>
      '일정이 1분도 어긋나지 않고 열리고 울려요. 이제 휴대폰 설정이 열려요. Duosy의 \"알람 및 리마인더 설정 허용\"을 켠 다음 돌아오세요.';

  @override
  String get popupOpenSettings => '설정 열기';

  @override
  String get popupNoSettings => '설정을 열 수 없어요. 직접 설정을 열고 앱 목록에서 Duosy를 찾아 주세요.';

  @override
  String get introBadge => '커플과 절친의 위젯';

  @override
  String get introHomeTitle => '짝꿍의 홈 화면에 바로';

  @override
  String get introHomeBody => '사진, 메모, 낙서를 보내면 짝꿍의 위젯에 바로 도착해요.';

  @override
  String get introTwoTitle => '커플과 절친을 위해';

  @override
  String get introTwoBody => '디데이, 연속 기록, 함께 키우는 식물, 매일의 질문. 둘을 위해 만들었어요.';

  @override
  String get introPrivateTitle => '둘만의 비공개 공간';

  @override
  String get introPrivateBody => '낯선 사람도, 공개 프로필도 없어요. 나와 짝꿍뿐이에요.';

  @override
  String get introSkip => '건너뛰기';

  @override
  String get introStart => '시작하기';

  @override
  String get introNext => '다음';

  @override
  String get introNewNote => '새 메모';

  @override
  String get introThinking => '네가\n생각나';

  @override
  String get introSent => '보냄';

  @override
  String get introCountdown => '디데이';

  @override
  String get introDaysToGo => '일 남음';

  @override
  String get introStreak => '연속 기록';

  @override
  String get introDaysRow => '일 연속';

  @override
  String get introPlant => '우리 식물';

  @override
  String get introWatered => '오늘\n물 줬어요';

  @override
  String get introQuestion => '오늘의 질문';

  @override
  String get introQuestionSample => '오늘 무엇 때문에 웃었나요?';

  @override
  String get emailTypeFirst => '먼저 이메일을 입력한 다음 \"비밀번호를 잊으셨나요?\"를 누르세요';

  @override
  String get emailResetSent => '그 이메일로 만든 계정이 있으면 링크를 보냈어요. 스팸함도 확인해 보세요.';

  @override
  String get commonBack => '뒤로';

  @override
  String get emailCreateTitle => '계정 만들기';

  @override
  String get emailSignInTitle => '이메일로 로그인';

  @override
  String get emailCreateHint => '이메일 확인 링크를 보내 드려요. 바로 시작할 수 있어요.';

  @override
  String get emailSignInHint =>
      '전에 Google로 로그인했나요? 뒤로 가서 \"Google로 계속하기\"를 누르세요.';

  @override
  String get emailEmail => '이메일';

  @override
  String get emailPassword => '비밀번호';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString자 이상';
  }

  @override
  String get emailShow => '표시';

  @override
  String get emailHide => '숨기기';

  @override
  String get emailCreate => '계정 만들기';

  @override
  String get emailSignIn => '로그인';

  @override
  String get emailBusy => '계정을 준비하는 중이에요. 1분 정도 걸릴 수 있어요.';

  @override
  String get emailHave => '계정이 있나요? 로그인';

  @override
  String get emailNew => '처음이신가요? 계정 만들기';

  @override
  String get emailForgot => '비밀번호를 잊으셨나요?';

  @override
  String get welcomeAddGoogle => 'Google 계정 추가';

  @override
  String get welcomeAddGoogleBody =>
      '이 휴대폰에 아직 Google 계정이 없어요. 휴대폰 설정에서 추가한 다음 돌아와서 \"Google로 계속하기\"를 누르세요.';

  @override
  String get welcomeAddAccount => '계정 추가';

  @override
  String get welcomeOpenSettings => '설정 › 계정 › 계정 추가 › Google을 여세요';

  @override
  String get welcomeTitle => '가장 좋아하는 사람을\n내 홈 화면에서\n바로';

  @override
  String get welcomeBody =>
      '사진, 메모, 낙서를 보내면 몇 초 만에 짝꿍 위젯에 나타나요. 커플과 절친을 위한 앱이에요.';

  @override
  String get welcomeGoogle => 'Google로 계속하기';

  @override
  String get welcomeDemo => '데모 모드: 계정은 이 기기에만 남고, 가상의 짝꿍이 함께해요.';

  @override
  String get welcomeAgree => '계속하면 ';

  @override
  String get welcomeTerms => '이용약관';

  @override
  String get welcomeAnd => ' 및 ';

  @override
  String get welcomePrivacy => '개인정보 처리방침';

  @override
  String get welcomeAge => '에 동의하게 돼요. 만 18세 이상만 이용할 수 있어요.';

  @override
  String get welcomeEmail => '이메일로 로그인 또는 가입';

  @override
  String get welcomeMissYou => '보고 싶어!';

  @override
  String get profileName => '이름';

  @override
  String get profileHint => '예: 지민';

  @override
  String get profileSave => '저장';

  @override
  String get profileTitle => '짝꿍이 뭐라고 부르면 좋을까요?';

  @override
  String get profileShows => '짝꿍의 위젯에 표시돼요.';

  @override
  String get profileContinue => '계속';

  @override
  String get profileDelete => '계정 삭제';

  @override
  String get profilePhoto => '사진 바꾸기';

  @override
  String get profileTapPhoto => '사진을 눌러 바꾸기';

  @override
  String get profileAge => '만 18세 이상임을 확인합니다';

  @override
  String connectedTitle(String name) {
    return '$name님과 연결됐어요!';
  }

  @override
  String get connectedBody => '이제 Duosy 위젯을 추가하면 짝꿍의 사진이 홈 화면에 바로 도착해요.';

  @override
  String get connectedSetUp => '내 위젯 설정하기';

  @override
  String askNotifyTitle(String name) {
    return '$name님이 나를 생각할 때 알려 드려요';
  }

  @override
  String askNotifyBody(String name) {
    return '$name님의 소식만 알려 드려요: 새 사진, 하트, 질문 공개, 우리 식물. 언제든지 세세하게 바꿀 수 있어요.';
  }

  @override
  String get askNotifyOn => '알림 켜기';

  @override
  String get commonNotNow => '나중에';

  @override
  String get askNotifySample => '새 사진 📸';

  @override
  String get pairWho => '누구와 연결할까요?';

  @override
  String get pairWhoHint => 'Duosy는 딱 둘만의 앱이에요. 나중에 바꿀 수 있어요.';

  @override
  String get pairPartner => '내 애인';

  @override
  String get pairPartnerHint => '커플 모드 — 사랑의 메모, 설레는 질문, 기념일';

  @override
  String get pairFriend => '내 절친';

  @override
  String get pairFriendHint => '절친 모드 — 우리끼리 농담, 절친 질문, 여행';

  @override
  String pairSaveMemories(String name) {
    return '$name님과의 추억을 저장하세요';
  }

  @override
  String pairDeletedAfter(String date) {
    return '$date 이후에 삭제돼요. 그 전에 사진과 답을 내보내세요.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return '$date 이후에 삭제돼요. 그 전에 사진과 답을 내보내거나, $name님과 다시 연결해 모두 되찾으세요.';
  }

  @override
  String get pairExport => '추억 내보내기';

  @override
  String get pairTheyAre => '짝꿍은 나의… (선택)';

  @override
  String get pairHow => '한 사람이 초대 코드를 보내고, 다른 사람이 입력하면 돼요. 그러면 바로 연결돼요.';

  @override
  String get pairInvite => '짝꿍 초대하기';

  @override
  String get pairHaveCode => '코드가 있어요';

  @override
  String pairInviteYour(String label) {
    return '초대하기: $label';
  }

  @override
  String get pairInviteHint => '이 코드(또는 링크)를 보내세요. 짝꿍이 Duosy에 입력하면 연결돼요.';

  @override
  String get pairInviteFailed => '초대 코드를 만들지 못했어요';

  @override
  String get commonTryAgain => '다시 시도';

  @override
  String get pairYourCode => '내 코드';

  @override
  String pairCodeSpoken(String code) {
    return '초대 코드 $code';
  }

  @override
  String get pairCodeCopied => '코드를 복사했어요';

  @override
  String get pairCopyCode => '코드 복사';

  @override
  String get pairNewCode => '새 코드 받기';

  @override
  String get pairShareLink => '초대 링크 공유';

  @override
  String pairShareText(String link, String code) {
    return 'Duosy에서 만나 👋 서로의 홈 화면으로 이것저것 보낼 수 있어: $link (코드 $code)';
  }

  @override
  String get pairWaiting => '짝꿍을 기다리는 중…';

  @override
  String get pairDemoJoin => '데모 모드: 몇 초 뒤에 가상의 짝꿍이 들어와요.';

  @override
  String get pairEnterCode => '짝꿍의 코드 입력';

  @override
  String get pairDemoCode => '데모 모드: 아무 6자리나 입력하면 가상의 짝꿍과 연결돼요.';

  @override
  String get pairFindCode => '짝꿍의 Duosy 앱 \"짝꿍 초대하기\"에서 확인할 수 있어요.';

  @override
  String get pairInviteCode => '초대 코드';

  @override
  String get pairConnect => '연결하기';

  @override
  String get pairExpired => '만료된 코드예요';

  @override
  String get pairExpiresMinute => '1분 후 만료';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString분 후 만료';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString시간 후 만료';
  }

  @override
  String tutorialSpoken(String name) {
    return 'Duosy 위젯에 $name님의 사진이 있는 휴대폰 홈 화면';
  }

  @override
  String get tutorialSentPhoto => '사진을 보냈어요';

  @override
  String get tutorialNow => '지금';

  @override
  String get tutorialPutBefore => '이제 ';

  @override
  String get tutorialPutAfter => ' 위젯을 홈 화면에 놓으세요';

  @override
  String get tutorialSetBefore => '완료! ';

  @override
  String get tutorialSetAfter => ' 위젯이 홈 화면에 있어요';

  @override
  String get tutorialSetBody => '이제 짝꿍이 보내는 모든 것이 그곳에 나타나요. 앱을 열 필요도 없어요.';

  @override
  String get tutorialPutBody => '위젯은 Duosy의 심장이에요. 짝꿍이 보내는 모든 것이 바로 여기에 나타나요.';

  @override
  String get tutorialOrPlace => '직접 놓을 수도 있어요';

  @override
  String get tutorialHow => '추가하는 방법';

  @override
  String get tutorialBigger => '사진을 더 크게 보고 싶나요?';

  @override
  String get tutorialBiggerHint => '위젯을 길게 누르고 가장자리를 끌어 주세요.';

  @override
  String get tutorialAdd => '홈 화면에 추가';

  @override
  String get commonDone => '완료';

  @override
  String get tutorialLater => '나중에 할게요';

  @override
  String get stepHold => '길게 누르기';

  @override
  String get stepHoldHint => '홈 화면의 빈 곳을';

  @override
  String get stepFind => '찾기';

  @override
  String get stepFindHint => '위젯에서 \"Duosy\"를';

  @override
  String get stepDrop => '놓기';

  @override
  String get stepDropHint => '사진 위젯을 원하는 자리에';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': '본 후',
      'day': '24시간',
      'week': '7일',
      'month': '1개월',
      'year': '1년',
      'other': '안 함',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': '본 후',
      'day': '24시간',
      'week': '7일',
      'month': '1개월',
      'year': '1년',
      'other': '꺼짐',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': '본 후',
      'day': '24시간',
      'week': '7일',
      'month': '1개월',
      'year': '1년',
      'other': '꺼짐',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (기본값)';
  }

  @override
  String get chatYou => '나';

  @override
  String get chatTtlTitle => '사라지는 메시지';

  @override
  String get chatTtlFirst =>
      '새 메시지는 보낸 뒤 이 시간이 지나면 두 사람 모두에게서 사라져요. 한번 설정하면 나만 바꿀 수 있어요.';

  @override
  String get chatTtlMine =>
      '새 메시지는 보낸 뒤 이 시간이 지나면 두 사람 모두에게서 사라져요. 나만 바꿀 수 있어요.';

  @override
  String chatTtlTheirs(String name) {
    return '$name님이 설정해서 $name님만 바꿀 수 있어요. 하나를 골라 $name님에게 부탁해 보세요.';
  }

  @override
  String get chatTtlViewedHint => '본 후: 메시지를 보고 채팅을 닫으면 사라져요.';

  @override
  String chatTtlAsked(String name) {
    return '$name님에게 부탁했어요. $name님이 수락하면 바뀌어요.';
  }

  @override
  String get chatSendPhoto => '사진 보내기';

  @override
  String chatSendPhotoHint(String name) {
    return '$name님과의 채팅에 표시돼요.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$limit번 중 $countString번 열어 봄',
      one: '$limit번 중 1번 열어 봄',
      zero: '아직 열지 않음 (최대 $limit번)',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => '이 스냅은 사라졌어요';

  @override
  String get chatPhotoLocked => '이미 본 사진이에요. 잠겼어요 🔒';

  @override
  String get chatSavedPhotos => '사진에 저장했어요';

  @override
  String get chatMicOff => '음성 메시지를 보내려면 마이크를 켜 주세요';

  @override
  String get chatRecordFailed => '녹음을 시작할 수 없어요';

  @override
  String get chatHoldLonger => '조금 더 길게 눌러서 녹음하세요';

  @override
  String get chatSavedToast => '저장했어요. 이 메시지는 사라지지 않아요';

  @override
  String chatUnsaved(String what) {
    return '저장을 취소했어요. $what';
  }

  @override
  String chatGoesIn(String label) {
    return '사라지는 때: $label';
  }

  @override
  String get chatGoesSeen => '상대가 보면 사라져요';

  @override
  String get chatStays => '삭제할 때까지 남아 있어요';

  @override
  String chatDownloadNote(String name) {
    return '사진을 다운로드하면 $name님이 알 수 있어요';
  }

  @override
  String get chatReply => '답장';

  @override
  String get chatCopy => '복사';

  @override
  String get chatDownload => '다운로드';

  @override
  String get chatSave => '저장';

  @override
  String get chatUnsave => '저장 취소';

  @override
  String get chatDelete => '삭제';

  @override
  String get chatCopied => '복사했어요';

  @override
  String get chatMoreReactions => '다른 반응';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '메시지 $countString개를 삭제할까요?';
  }

  @override
  String get chatRemoveLine => '이 줄을 지울까요?';

  @override
  String get chatDeleteOne => '이 메시지를 삭제할까요?';

  @override
  String get chatRemoveForMe => '나에게서만 지우기';

  @override
  String get chatDeleteForMe => '나에게서만 삭제';

  @override
  String chatStillHasMany(String name) {
    return '$name님에게는 남아 있어요';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name님에게는 남아 있어요';
  }

  @override
  String get chatDeleteBoth => '두 사람 모두에게서 삭제';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '메시지 $countString개를 나에게서 삭제했어요';
  }

  @override
  String get chatDeletedOne => '나에게서 삭제했어요';

  @override
  String get chatUndo => '실행 취소';

  @override
  String get chatStopChoosing => '선택 그만하기';

  @override
  String get chatDeleteMessages => '메시지 삭제';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '삭제 ($countString)';
  }

  @override
  String get chatTyping => '입력 중…';

  @override
  String get chatJustTwo => '우리 둘만';

  @override
  String get chatAudioCall => '음성 통화';

  @override
  String get chatOpenInDuosy => 'Duosy에서 열기';

  @override
  String get chatReplyingSelf => '나에게 답장';

  @override
  String chatReplyingTo(String name) {
    return '$name님에게 답장';
  }

  @override
  String chatMessageHint(String name) {
    return '$name님에게 메시지';
  }

  @override
  String get chatRecordVoice => '음성 메시지 녹음';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {'snap': '스냅', 'other': '사진'});
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': '내 $what 화면을 캡처했어요',
      'mineTheirs': '$name님의 $what 화면을 캡처했어요',
      'theirsOwn': '$name님이 본인의 $what 화면을 캡처했어요',
      'other': '$name님이 내 $what 화면을 캡처했어요',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': '내 $what 화면을 녹화했어요',
      'mineTheirs': '$name님의 $what 화면을 녹화했어요',
      'theirsOwn': '$name님이 본인의 $what 화면을 녹화했어요',
      'other': '$name님이 내 $what 화면을 녹화했어요',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': '내 사진을 저장했어요',
      'mineTheirs': '$name님의 사진을 저장했어요',
      'theirsOwn': '$name님이 본인의 사진을 저장했어요',
      'other': '$name님이 내 사진을 저장했어요',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '화면을 캡처했어요',
      'recording': '화면을 녹화했어요',
      'saved': '사진을 저장했어요',
      'ttlOff': '자동 삭제를 껐어요',
      'ttlAskOff': '자동 삭제를 꺼 달라고 부탁했어요',
      'other': '자동 삭제를 그대로 두었어요',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name님이 화면을 캡처했어요',
      'recording': '$name님이 화면을 녹화했어요',
      'saved': '$name님이 사진을 저장했어요',
      'ttlOff': '$name님이 자동 삭제를 껐어요',
      'ttlAskOff': '$name님이 자동 삭제를 꺼 달라고 부탁했어요',
      'other': '$name님이 자동 삭제를 그대로 두었어요',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return '자동 삭제를 설정했어요: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name님이 자동 삭제를 설정했어요: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return '자동 삭제를 부탁했어요: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name님이 자동 삭제를 부탁했어요: $choice';
  }

  @override
  String get chatCallNotConnected => '통화가 연결되지 않았어요';

  @override
  String get chatCallNoAnswer => '통화 · 응답 없음';

  @override
  String get chatCallMissed => '부재중 전화';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name님이 통화를 거절했어요';
  }

  @override
  String get chatCallYouDeclined => '통화를 거절했어요';

  @override
  String chatCallYou(String length) {
    return '내가 건 전화 · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name님이 건 전화 · $length';
  }

  @override
  String get chatUpdateApp => '보려면 앱을 업데이트하세요';

  @override
  String get chatCallAgain => '다시 걸기';

  @override
  String get chatCallBack => '전화 걸기';

  @override
  String get chatView => '보기';

  @override
  String get chatTtlChanged => '✓ 변경됨';

  @override
  String chatTtlTheyKept(String name) {
    return '$name님이 그대로 두었어요';
  }

  @override
  String get chatTtlYouKept => '그대로 두었어요';

  @override
  String chatTtlTheyOff(String name) {
    return '$name님이 껐어요';
  }

  @override
  String get chatTtlYouOff => '껐어요';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name님의 선택: $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return '나의 선택: $choice';
  }

  @override
  String get chatTtlReplaced => '변경됨';

  @override
  String get chatDecline => '거절';

  @override
  String get chatAccept => '수락';

  @override
  String chatWaitingFor(String name) {
    return '$name님을 기다리는 중';
  }

  @override
  String get chatNotChanged => '변경되지 않음';

  @override
  String get chatSnap => '스냅';

  @override
  String get chatPhoto => '사진';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString번 더 볼 수 있어요',
      one: '$countString번 더 볼 수 있어요',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => '보내는 중…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString번',
      one: '$countString번',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => '전송됨';

  @override
  String chatDeliveredOpens(String times) {
    return '전송됨 · $times 열 수 있어요';
  }

  @override
  String get chatOpened => '열어 봄';

  @override
  String get chatSeenLocked => '봤음 · 잠김';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return '$limit번 중 $seen번 봄 · 잠김';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return '$limit번 중 $seen번 봄 · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$limit번 중 $seen번 · $left';
  }

  @override
  String get chatTapDownload => '눌러서 다운로드';

  @override
  String get chatDownloadsOnline => '온라인이 되면 다운로드돼요';

  @override
  String chatLoadingPct(String percent) {
    return '불러오는 중… $percent%';
  }

  @override
  String get chatLoading => '불러오는 중…';

  @override
  String get chatTapView => '눌러서 보기';

  @override
  String get chatTapViewPhoto => '눌러서 사진 보기';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $countString장을 보내지 못했어요 · 눌러서 다시 시도',
      one: '사진 $countString장을 보내지 못했어요 · 눌러서 다시 시도',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => '인터넷을 기다리는 중';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '사진 $countString장 보내는 중…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return '$total장 중 $number번째 보내는 중…';
  }

  @override
  String get chatRemove => '삭제';

  @override
  String get chatStopSending => '보내기 중지';

  @override
  String chatTapRetry(String error) {
    return '$error · 눌러서 다시 시도';
  }

  @override
  String get chatWaiting => '대기 중…';

  @override
  String chatPreparing(String percent) {
    return '준비 중… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return '보내는 중… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 음성 · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 사진',
      'voice': '🎤 음성 메시지',
      'other': '🎥 스냅',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 삭제된 메시지';

  @override
  String get chatSaved => '저장됨';

  @override
  String get chatSeen => '읽음';

  @override
  String chatTtlTip(String label) {
    return '사라지는 메시지: $label';
  }

  @override
  String get chatCancelReply => '답장 취소';

  @override
  String get chatSendSnapTip => '사라지는 스냅 보내기';

  @override
  String callLengthSec(String s) {
    return '$s초';
  }

  @override
  String callLengthMin(String m) {
    return '$m분';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m분 $s초';
  }

  @override
  String callLengthHr(String h) {
    return '$h시간';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h시간 $m분';
  }

  @override
  String get chatSaveToPhone => '휴대폰에 저장';

  @override
  String get chatKept => '메시지가 보관돼요. 누르면 사라지게 할 수 있어요.';

  @override
  String get chatGoViewed => '메시지를 보고 채팅을 닫으면 사라져요.';

  @override
  String chatGoAfter(String label) {
    return '메시지가 $label 후에 사라져요.';
  }

  @override
  String get chatStarterHeyCouple => '있잖아 💜';

  @override
  String get chatStarterThinking => '네 생각 중이야 🥰';

  @override
  String get chatStarterDay => '오늘 하루 어때?';

  @override
  String get chatStarterHeyFriend => '뭐 해 👋';

  @override
  String get chatStarterGuess => '무슨 일 있었게? 😄';

  @override
  String chatSayHi(String name) {
    return '$name님에게 인사해 보세요';
  }

  @override
  String get chatOnlyTwo => '둘만의 채팅이에요. 다른 사람은 아무도 볼 수 없어요.';

  @override
  String get chatNewest => '최신 메시지';

  @override
  String get snapNoCamera => '이 휴대폰에는 카메라가 없어요';

  @override
  String get snapAllowCamera => '스냅을 보내려면 설정에서 카메라를 허용하세요';

  @override
  String get snapAllowMic => '스냅을 보내려면 설정에서 마이크를 허용하세요';

  @override
  String get snapCameraFailed => '카메라를 시작할 수 없어요';

  @override
  String get snapTapStart => '눌러서 시작, 다시 눌러서 정지';

  @override
  String get commonOpenSettings => '설정 열기';

  @override
  String get commonClose => '닫기';

  @override
  String snapSeconds(String seconds) {
    return '$seconds초 스냅';
  }

  @override
  String get snapStop => '녹화 정지';

  @override
  String get snapStart => '녹화 시작';

  @override
  String get snapSwitch => '카메라 전환';

  @override
  String get snapTapStop => '눌러서 정지';

  @override
  String snapTapRecord(String seconds) {
    return '눌러서 녹화, 최대 $seconds초';
  }

  @override
  String get photoCamera => '카메라';

  @override
  String get photoGallery => '갤러리';

  @override
  String get photoStaysHint => '다른 메시지처럼 채팅에 남아 있어요.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name님이 $times 열 수 있고, 그다음엔 잠겨요. 저장할 수 없고, 화면을 캡처하면 알려 드려요.';
  }

  @override
  String get photoNoLimit => '제한 없음';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '번',
      one: '번',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return '$times 보기';
  }

  @override
  String get photoSend => '사진 보내기';

  @override
  String get snapSendTitle => '스냅 보내기';

  @override
  String snapSendHint(String name, String times) {
    return '$name님이 $times 볼 수 있고, 그다음엔 사라져요. 저장할 수 없고, 화면을 캡처하면 알려 드려요.';
  }

  @override
  String get snapSend => '스냅 보내기';

  @override
  String get snapOpenFailed => '열 수 없어요. 다시 시도해 주세요.';

  @override
  String snapFrom(String name) {
    return '🎥 $name님의 스냅';
  }

  @override
  String photoFrom(String name) {
    return '📷 $name님의 사진';
  }

  @override
  String get snapLast => '마지막이에요. 그다음엔 사라져요';

  @override
  String get photoLast => '마지막이에요. 그다음엔 잠겨요 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이번 이후 $countString번 더 볼 수 있어요',
      one: '이번 이후 $countString번 더 볼 수 있어요',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · 눌러서 닫기';
  }

  @override
  String get voiceCancel => '녹음 취소';

  @override
  String get voiceSend => '음성 메시지 보내기';

  @override
  String get voiceFailed => '음성 메시지를 재생할 수 없어요';

  @override
  String get voicePause => '일시정지';

  @override
  String get voicePlay => '음성 메시지 재생';

  @override
  String voiceSpeed(String speed) {
    return '재생 속도 $speed';
  }

  @override
  String get cameraOffTitle => 'Duosy의 카메라가 꺼져 있어요';

  @override
  String get cameraOffBody => '사진을 찍으려면 설정에서 Duosy의 카메라를 켜 주세요.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name님의 반응 $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name님도 반응했어요 $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return '반응 $emoji 취소';
  }

  @override
  String reactWith(String emoji) {
    return '$emoji 반응하기';
  }

  @override
  String get replyLove => '너무 좋아 😍';

  @override
  String get replyMissFriend => '보고 싶다 🤗';

  @override
  String get replyMissCouple => '보고 싶어 💕';

  @override
  String get replyHaha => 'ㅋㅋㅋ 😂';

  @override
  String get replyCallMe => '전화할래? 📞';

  @override
  String get replyAww => '감동이야 🥺';

  @override
  String get replySame => '나도! ✨';

  @override
  String get sendQueued => '인터넷 연결이 없어요. 다시 온라인이 되면 저절로 보내져요 📶';

  @override
  String replySent(String name, String emoji) {
    return '$name님에게 보냈어요 $emoji';
  }

  @override
  String get replyFromSecret => '비밀 팬이 보냄 🕵️';

  @override
  String replyFrom(String name) {
    return '$name님이 보냄';
  }

  @override
  String get replyNothing => '아직 아무것도 없어요';

  @override
  String get replyNothingHint => '짝꿍이 무언가 보내면 여기와 위젯에 나타나요.';

  @override
  String get replyQuick => '빠른 답장';

  @override
  String get replyHeart => '하트 보내기';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': '절친',
      'Love': '사랑',
      'Fun': '재미',
      'Cozy': '포근함',
      'other': '계절',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => '다른 사진';

  @override
  String get sendAnotherHint => '스티커와 문구는 그대로 남아요.';

  @override
  String get sendLocationBuild => '이 빌드에서는 위치를 쓸 수 없어요. 앱을 멈추고 다시 실행하세요.';

  @override
  String sendLocationOpenFailed(String error) {
    return '카메라나 위치를 열 수 없어요 ($error).';
  }

  @override
  String get sendLocationNotFound => '위치를 찾을 수 없어요. 다시 시도해 주세요.';

  @override
  String get sendAnonymous => '익명으로 보냈어요 🕵️ 원할 때 추억에서 밝힐 수 있어요';

  @override
  String sendDone(String name, String emoji) {
    return '$name님의 위젯으로 보냈어요 $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '오늘 $countString개를 보냈어요';
  }

  @override
  String sendLimitAd(String number) {
    return 'Duosy Plus로 두 사람 모두 무제한으로 보내세요. 아니면 짧은 광고를 보고 오늘 $number개 더 보내세요.';
  }

  @override
  String get sendLimitTomorrow =>
      'Duosy Plus로 두 사람 모두 무제한으로 보내세요. 아니면 내일 더 보낼 수 있어요.';

  @override
  String sendWatchAd(String number) {
    return '광고 보고 +$number개';
  }

  @override
  String sendUnlocked(String number) {
    return '오늘 +$number개를 더 보낼 수 있어요';
  }

  @override
  String get sendSaveMemories => '추억에도 저장';

  @override
  String get sendSecret => '비밀 팬으로 보내기 🕵️';

  @override
  String sendSecretHint(String name) {
    return '밝히기 전까지 $name님은 내가 보낸 줄 몰라요';
  }

  @override
  String sendToWidget(String name) {
    return '$name님의 위젯으로 보내기';
  }

  @override
  String sendLeftToday(String left, String total) {
    return '오늘 $total개 중 $left개 남음';
  }

  @override
  String get sendNote => '메모';

  @override
  String get sendDoodle => '낙서';

  @override
  String get sendLocation => '위치';

  @override
  String get sendPhotoHint => '두 손가락으로 크기 조절, 끌어서 이동, 두 번 눌러 맞추거나 채우기';

  @override
  String get sendStickerHint => '스티커는 끌어서 이동, 두 손가락으로 크기 조절, 길게 눌러 삭제';

  @override
  String get sendShareMoment => '순간 공유하기';

  @override
  String get sendRotate => '회전';

  @override
  String get sendAddSticker => '스티커 추가';

  @override
  String get sendOtherPhoto => '다른 사진 고르기';

  @override
  String get sendPenSize => '펜 굵기';

  @override
  String get sendEraser => '지우개';

  @override
  String get sendDrawOver => '사진 위에 그리기';

  @override
  String get sendRemovePhoto => '사진 삭제';

  @override
  String get sendWhere => '지금 어디인지 보여 주기';

  @override
  String get sendWhereHint => '사진을 찍으면 장소와 시간을 찍어 드려요.';

  @override
  String get sendOpenCamera => '카메라 열기';

  @override
  String get sendUpdateLocation => '위치 업데이트';

  @override
  String get sendRetake => '다시 찍기';

  @override
  String get sendFinding => '위치를 찾는 중…';

  @override
  String get sendNoLocation => '위치를 알 수 없어요';

  @override
  String get sendHere => '지금 여기';

  @override
  String get sendPenColour => '펜 색깔';

  @override
  String get sendCaption => '문구 추가';

  @override
  String get sendWriteSweet => '다정한 말을 써 보세요…';

  @override
  String sendBackground(String name) {
    return '배경 $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': '둥근 글꼴',
      'serif': '명조',
      'other': '고정폭',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => '추억';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '사진',
      'note': '메모',
      'doodle': '낙서',
      'location': '위치',
      'other': '추억',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'ㅋㅋ 이거 너무 좋아 😂';

  @override
  String get memStart => '우리의 추억 앨범은 여기서 시작돼요';

  @override
  String get memStartBody => '두 사람이 보낸 모든 것이 달마다 여기에 저장돼요.';

  @override
  String get memSend => '무언가 보내기';

  @override
  String get memAdmirer => '비밀 팬 🕵️';

  @override
  String get commonShare => '공유';

  @override
  String get memTakeBack => '되돌리기';

  @override
  String get memTakeBackTitle => '보낸 것을 되돌릴까요?';

  @override
  String memTakeBackBody(String name) {
    return '두 사람 모두와 $name님의 위젯에서 사라져요.';
  }

  @override
  String get memTakenBack => '되돌렸어요';

  @override
  String get memNotFound => '찾을 수 없어요';

  @override
  String get memYouRevealed => '정체를 밝혔어요 💘';

  @override
  String memAdmirerWas(String name) {
    return '비밀 팬은 $name님이었어요 💘';
  }

  @override
  String get memGuess => '비밀 팬이 보냈어요… 누굴까요? 👀';

  @override
  String get memSentSecret => '익명으로 보냄 · 나라고 밝히기';

  @override
  String get memRevealTitle => '정체를 밝힐까요?';

  @override
  String memRevealBody(String name) {
    return '내가 보냈다는 것을 $name님이 알게 돼요.';
  }

  @override
  String get memReveal => '밝히기';

  @override
  String get memRevealed => '밝혔어요! 💘';

  @override
  String get calTitle => '우리 캘린더';

  @override
  String get commonAdd => '추가';

  @override
  String get calComingUp => '다가오는 일정';

  @override
  String get calTodayBang => '오늘!';

  @override
  String get calNothing => '일정이 없어요';

  @override
  String get calNothingHint => '눌러서 함께할 일정을 만들어 보세요 💫';

  @override
  String get calPlanSomething => '일정 만들기';

  @override
  String get calPrevMonth => '이전 달';

  @override
  String get calNextMonth => '다음 달';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일정 $countString개',
      one: '일정 $countString개',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$name님에게는 $time';
  }

  @override
  String get calDeleteTitle => '삭제할까요?';

  @override
  String calDeleteBody(String title) {
    return '\"$title\" 일정이 두 사람 모두에게서 삭제돼요.';
  }

  @override
  String calUntilIn(String date) {
    return '$date까지';
  }

  @override
  String get calAllDay => '하루 종일';

  @override
  String get calAllDayIn => '하루 종일';

  @override
  String get calEveryYearIn => '매년';

  @override
  String get calOnlineIn => '온라인';

  @override
  String get calInPersonIn => '직접 만나서';

  @override
  String calDaysShort(String days) {
    return '$days일';
  }

  @override
  String calDeleteNamed(String title) {
    return '$title 삭제';
  }

  @override
  String get unitMin => '분';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '시간',
      one: '시간',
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
      other: '일',
      one: '일',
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
      other: '주',
      one: '주',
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
      other: '$countString분',
      one: '$countString분',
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
      other: '$countString시간',
      one: '$countString시간',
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
      other: '$countString주',
      one: '$countString주',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => '정각에';

  @override
  String get remindOnDay => '당일';

  @override
  String get remindAtTimeIn => '정각에';

  @override
  String get remindOnDayIn => '당일';

  @override
  String remindBefore(String span) {
    return '$span 전';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일 전 $time',
      one: '$countString일 전 $time',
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
      other: '$countString일 전 $time',
      one: '$countString일 전 $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when $clock';
  }

  @override
  String get remindTitle => '미리 알림';

  @override
  String remindNow(String when, String again) {
    return '지금 설정: $when, 그리고 $again 한 번 더.';
  }

  @override
  String remindBoth(String again) {
    return '두 사람 모두 알림을 받고, $again 한 번 더 받아요.';
  }

  @override
  String get remindCustom => '직접 설정';

  @override
  String remindWholeDays(String when) {
    return '종일 일정의 알림은 하루 단위예요: $when';
  }

  @override
  String get calPickEmoji => '이모지 고르기';

  @override
  String get calPickEmojiHint => '캘린더와 디데이에 표시돼요';

  @override
  String get calPlanWhat => '어떤 계획인가요?';

  @override
  String get calChangeEmoji => '이모지 바꾸기';

  @override
  String get calPlaceOnline => '통화 링크나 앱 (선택)';

  @override
  String get calPlace => '장소 (선택)';

  @override
  String get calSetNotes => '메모';

  @override
  String get calSetYearly => '매년';

  @override
  String get calSetCountdown => '디데이';

  @override
  String get calMoreDate => '메모, 반복, 디데이';

  @override
  String get calMoreAll => '장소, 메모, 반복, 디데이';

  @override
  String get calNameFirst => '먼저 이름을 정해 주세요';

  @override
  String get calHintDate => '이탈리아 식당에서 저녁';

  @override
  String get calHintTrip => '제주도 여행';

  @override
  String get calHintCall => '긴 통화';

  @override
  String get calHintBirthday => '지민이 생일';

  @override
  String get calHintOther => '무슨 일인가요?';

  @override
  String get calAddOurs => '우리 캘린더에 추가';

  @override
  String get commonEdit => '수정';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '만날 계획 세우기',
      'other': '데이트 계획 세우기',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => '캘린더에 추가';

  @override
  String get calPassed => '이미 지난 시간이에요. 눌러서 바꾸세요.';

  @override
  String calTheirsNote(String theirs) {
    return '짝꿍 시간으로 $theirs. 알림은 두 사람에게 동시에 가요.';
  }

  @override
  String get calInPerson => '직접 만나서';

  @override
  String get calOnline => '온라인';

  @override
  String get calRemindUs => '알림 받기';

  @override
  String get calAlarm => '알람으로 울리기';

  @override
  String get calAlarmHint => '끌 때까지 두 휴대폰이 울려요';

  @override
  String calRings(String when) {
    return '$when 두 휴대폰이 울려요. 인터넷이 없어도 괜찮아요.';
  }

  @override
  String calNotified(String when) {
    return '$when 두 사람 모두 알림을 받아요.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return '$when 두 사람 모두 알림을 받고, $again 한 번 더 받아요.';
  }

  @override
  String calOpensDay(String clock) {
    return '당일 $clock에 두 사람의 화면에도 소리 없이 열려요.';
  }

  @override
  String get calOpensTime => '시간이 되면 두 사람의 화면에도 소리 없이 열려요.';

  @override
  String get calMore => '옵션 더 보기';

  @override
  String get calRepeats => '매년 반복';

  @override
  String get calRepeatsHint => '생일, 기념일';

  @override
  String get calShowCountdown => '디데이로 표시';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '무료 요금제에는 디데이 $countString개가 포함돼요',
      one: '무료 요금제에는 디데이 $countString개가 포함돼요',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => '홈과 디데이 위젯에 크게 표시돼요';

  @override
  String get calNotesHint => '메모 (선택)';

  @override
  String get remindTooClose => '시간이 너무 가까워요. 두 사람 모두 당일에 알림을 받아요';

  @override
  String get remindPassed => '이미 지났어요';

  @override
  String get remindHelpOn => '알림 받을 날';

  @override
  String get remindHelpAt => '알림 받을 시간';

  @override
  String get remindErrBefore => '일정보다 앞선 시간을 골라 주세요';

  @override
  String get remindErrMax => '60일 전까지만 고를 수 있어요';

  @override
  String get remindErrPassed => '이미 지난 시간이에요';

  @override
  String get remindErrMidnight => '자정 이후의 시간을 골라 주세요';

  @override
  String get remindAskDays => '며칠 전에 두 사람에게 알려 드릴까요?';

  @override
  String get remindAskLong => '얼마나 전에 두 사람에게 알려 드릴까요?';

  @override
  String get remindLongHint => '얼마나 전';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': '분',
      'hours': '시간',
      'other': '일',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => '60일까지만 고를 수 있어요';

  @override
  String get remindOrDay => '또는 요일과 시간 고르기';

  @override
  String get remindOrDate => '또는 날짜와 시간 고르기';

  @override
  String get commonSet => '설정';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': '데이트',
      'hangout': '놀기',
      'meetup': '만남',
      'trip': '여행',
      'call': '통화',
      'birthday': '생일',
      'anniversary': '기념일',
      'other': '기타',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => '언제인가요?';

  @override
  String get whenTime => '시간 정하기';

  @override
  String get whenDays => '여러 날';

  @override
  String whenFrom(String date) {
    return '$date부터';
  }

  @override
  String whenUntil(String date) {
    return '$date까지';
  }

  @override
  String get whenHour => '시';

  @override
  String get whenMinute => '분';

  @override
  String get opensReady => '열 수 있어요';

  @override
  String opensWhen(String when) {
    return '$when에 열려요';
  }

  @override
  String opensForWhen(String name, String when) {
    return '$name님에게 $when에 열려요';
  }

  @override
  String opensMin(String minutes) {
    return '$minutes분 후';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일 후',
      one: '$countString일 후',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return '오늘 $time';
  }

  @override
  String opensTomorrow(String time) {
    return '내일 $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day $time';
  }

  @override
  String timeTheirs(String time) {
    return '짝꿍 시간으로 $time';
  }

  @override
  String get photoAdd => '사진 추가';

  @override
  String get photoChange => '사진 바꾸기';

  @override
  String get capsuleFailed => '열 수 없어요. 나중에 다시 시도해 주세요.';

  @override
  String get lettersTitle => '미래에서 온 편지';

  @override
  String get lettersEmpty => '미래로 편지 쓰기';

  @override
  String lettersEmptyBody(String name) {
    return '$name님을 위한 편지, 사진, 약속을 봉해 두세요. 내가 고른 날에 열려요. 기념일도, 여행 날도, 평범한 화요일도 좋아요.';
  }

  @override
  String get lettersWrite => '편지 쓰기';

  @override
  String lettersForYou(String name) {
    return '$name님이 나에게';
  }

  @override
  String letterFrom(String name) {
    return '$name님의 편지';
  }

  @override
  String letterFor(String name) {
    return '$name님에게 쓰는 편지';
  }

  @override
  String letterOpened(String date) {
    return '$date에 열어 봄';
  }

  @override
  String get lettersByYou => '내가 쓴 편지';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name님이 $date에 읽었어요 $emoji';
  }

  @override
  String letterDelivered(String name) {
    return '전송됨 — $name님이 열기를 기다리는 중';
  }

  @override
  String get letterTitleMiss => '내가 보고 싶을 때 열어 봐';

  @override
  String get letterTitleSad => '슬플 때 열어 봐';

  @override
  String get letterTitleSleep => '잠이 안 올 때 열어 봐';

  @override
  String get letterTitleFriends => '우리 우정 기념일에 열어 봐';

  @override
  String get letterTitleCouple => '우리 기념일에 열어 봐';

  @override
  String get letterTitleLaugh => '웃고 싶을 때 열어 봐';

  @override
  String get letterTitleBirthday => '생일에 열어 봐';

  @override
  String get letterTomorrow => '내일';

  @override
  String get letterInWeek => '일주일 후';

  @override
  String get letterInMonth => '한 달 후';

  @override
  String get letterInYear => '1년 후';

  @override
  String get letterOurFriends => '우리 우정 기념일 👯';

  @override
  String get letterOurCouple => '우리 기념일 💞';

  @override
  String get letterWhenHelp => '언제 열릴까요?';

  @override
  String get letterFuture => '미래의 순간을 골라 주세요';

  @override
  String get letterChoose => '열리는 날을 골라 주세요';

  @override
  String letterSealed(String emoji, String when) {
    return '봉했어요 $emoji $when에 열려요';
  }

  @override
  String get letterEnvelope => '봉투에 적을 말';

  @override
  String get letterYours => '내 편지';

  @override
  String letterDear(String name) {
    return '$name에게';
  }

  @override
  String get letterPhoto => '안에 사진 넣기';

  @override
  String get letterWhen => '언제 열리나요?';

  @override
  String get letterPickDate => '날짜 고르기';

  @override
  String get letterSeal => '편지 봉하기';

  @override
  String letterSealHint(String name) {
    return '열릴 때까지 $name님은 봉투만 볼 수 있고, 안에 든 것은 볼 수 없어요.';
  }

  @override
  String get letterTitle => '편지';

  @override
  String get letterGone => '이 편지는 사라졌어요';

  @override
  String get letterGoneBody => '삭제되어서 열 수 있는 것이 없어요.';

  @override
  String get letterMe => '나';

  @override
  String letterYoursFor(String name) {
    return '$name님에게 쓴 내 편지';
  }

  @override
  String get letterDelete => '편지 삭제';

  @override
  String get letterDeleteTitle => '이 편지를 삭제할까요?';

  @override
  String letterDeleteBody(String name) {
    return '$name님에게 전해지지 않아요.';
  }

  @override
  String get letterYou => '나';

  @override
  String get letterShare => '이 편지 공유하기';

  @override
  String get letterNoPeek => '몰래 보기 없기! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n일';
  }

  @override
  String letterLeftHours(String n) {
    return '$n시간';
  }

  @override
  String letterLeftMin(String n) {
    return '$n분';
  }

  @override
  String letterSealedUntil(String date) {
    return '$date까지 봉인';
  }

  @override
  String letterToGo(String left) {
    return '$left 남음';
  }

  @override
  String letterWritten(String date) {
    return '$date에 씀';
  }

  @override
  String get letterOpen => '편지 열기';

  @override
  String letterShareText(String emoji, String url) {
    return '오늘을 기다려 온 편지 $emoji\nDuosy는 커플과 절친을 위한 앱이에요. 지금 편지를 쓰면 내가 고른 날에 열려요. 소중한 사람과 함께해 보세요: $url';
  }

  @override
  String get letterSharePicture => '사람들에게는 이 그림이 보여요';

  @override
  String get plusBanner => 'Duosy Plus로 두 사람 모두 무제한으로 보내고 더 많은 것을 누리세요 ✨';

  @override
  String get todoNewList => '새 목록';

  @override
  String get todoEditList => '목록 수정';

  @override
  String get todoNewListHint => '장보기, 여행 준비, 집안일… 하나씩 목록으로';

  @override
  String get todoEditListHint => '이름이나 이모지를 바꿀 수 있어요';

  @override
  String get todoListExample => '장보기, 여행 준비…';

  @override
  String get commonEmoji => '이모지';

  @override
  String get todoSaveList => '목록 저장';

  @override
  String get todoDeleteList => '목록 삭제';

  @override
  String commonDeleteNamed(String title) {
    return '\"$title\" 삭제할까요?';
  }

  @override
  String get todoDeleteListBody => '목록 안의 할 일도 두 사람 모두에게서 삭제돼요.';

  @override
  String get todoTitle => '우리 할 일';

  @override
  String get todoNewTask => '새 할 일';

  @override
  String get todoEditTask => '할 일 수정';

  @override
  String get todoForWho => '나, 짝꿍, 또는 우리 둘을 위해';

  @override
  String get todoShowAll => '모두 보기';

  @override
  String get todoShowMine => '내 것만 보기';

  @override
  String get commonAll => '전체';

  @override
  String get todoToDo => '할 일';

  @override
  String todoForYou(String num) {
    return '내 할 일 $num';
  }

  @override
  String todoOverdueCount(String num) {
    return '기한 지남 $num';
  }

  @override
  String get todoAllDone => '모두 끝!';

  @override
  String todoLeft(String num) {
    return '할 일 $num';
  }

  @override
  String get todoTeamwork => '남은 게 없어요. 멋진 팀워크 💜';

  @override
  String get todoJustYours => '내 할 일만';

  @override
  String get todoTogether => '함께 하나씩 끝내요';

  @override
  String get todoNoneYou => '내 할 일이 없어요!';

  @override
  String get todoNone => '할 일이 없어요!';

  @override
  String get todoNoneBody => '나, 짝꿍, 또는 우리 둘을 위한 할 일을 추가하세요.';

  @override
  String get todoBoth => '둘 다';

  @override
  String get todoFirst => '첫 할 일 추가하기';

  @override
  String get commonAllDoneHere => '여긴 모두 끝났어요';

  @override
  String get todoTicked => '이 목록의 할 일을 모두 마쳤어요';

  @override
  String todoDoneCount(String num) {
    return '완료 ($num)';
  }

  @override
  String todoOverdue(String date) {
    return '기한 지남 · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$name님이 완료';
  }

  @override
  String get todoMarkUndone => '완료 취소';

  @override
  String get todoMarkDone => '완료로 표시';

  @override
  String get todoAdd => '할 일 추가';

  @override
  String get todoWeekend => '이번 주말';

  @override
  String get todoWhat => '무엇을 해야 하나요?';

  @override
  String get todoList => '목록';

  @override
  String get todoWho => '누가 하나요?';

  @override
  String get commonWhen => '언제?';

  @override
  String get todoNoDate => '날짜 없음';

  @override
  String get todoAddTask => '할 일 추가';

  @override
  String get todoDeleteTask => '할 일 삭제';

  @override
  String get wishTitle => '위시리스트';

  @override
  String get wishTogether => '함께';

  @override
  String get wishGifts => '선물';

  @override
  String get wishIdeas => '해 보고 싶은 것';

  @override
  String get wishNothing => '아직 아무것도 없어요';

  @override
  String get wishAddBelow => '아래 버튼으로 추가하세요';

  @override
  String get wishAllDone => '이 목록의 모든 것을 함께 해냈어요';

  @override
  String wishTheirs(String name) {
    return '$name님의 위시';
  }

  @override
  String get wishHint => '이 목록이 있다고 슬쩍 알려 주세요 😉';

  @override
  String get wishYours => '나의 위시';

  @override
  String get wishAddLove => '받고 싶은 것을 추가하세요';

  @override
  String wishOnlyYou(String name) {
    return '나만 수정할 수 있어요. $name님은 목록을 볼 수 있어요.';
  }

  @override
  String get wishDreamsDone => '꿈을 모두 이뤘어요!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '해 볼 아이디어 $countString개',
      one: '해 볼 아이디어 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => '하나를 골라 이뤄 보세요 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return '지금까지 함께 $num개 완료 $emoji';
  }

  @override
  String get wishSecretTitle => '비밀 선물 목록 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name님은 몰래 \"내가 선물할게\"라고 표시할 수 있어요. 어떤 선물인지는 알 수 없어요.';
  }

  @override
  String get wishDream => '하고 싶은 일을 꿈꿔 보세요';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '가 보고 싶은 식당, 장소, 놀 아이디어, 경험. 여기에 추가하고 함께 이뤄 가요.',
      'other': '가 보고 싶은 식당, 장소, 데이트 아이디어, 경험. 여기에 추가하고 함께 이뤄 가요.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => '위시 추가';

  @override
  String get wishOrStart => '또는 이렇게 시작해요…';

  @override
  String wishDoneTogether(String num) {
    return '함께 완료 ($num)';
  }

  @override
  String get wishClaimed => '내가 선물할 거예요 🤫';

  @override
  String get wishClaim => '내가 선물할게';

  @override
  String get wishGot => '준비했어요 🎉';

  @override
  String get wishDone => '완료 ✓';

  @override
  String get wishIGot => '받았어요';

  @override
  String get wishWeDid => '우리가 해냈어요!';

  @override
  String get commonOpenLink => '링크 열기';

  @override
  String get wishAddGift => '받고 싶은 선물 추가';

  @override
  String get wishDeleteTitle => '이 위시를 삭제할까요?';

  @override
  String get commonRemovedBoth => '두 사람 모두에게서 삭제돼요.';

  @override
  String get wishNewGift => '새 선물 위시';

  @override
  String get wishNew => '새 위시';

  @override
  String get wishGiftIdea => '선물 아이디어';

  @override
  String get wishEdit => '위시 수정';

  @override
  String get wishKind => '어떤 종류인가요?';

  @override
  String get wishGiftForMe => '내가 받을 선물';

  @override
  String get wishOnlyYouTitle => '나만 수정할 수 있어요';

  @override
  String wishCanSay(String name) {
    return '$name님은 몰래 \"내가 선물할게\"를 고를 수 있어요.';
  }

  @override
  String get wishWhatGift => '무엇을 받고 싶나요?';

  @override
  String get wishWhichRestaurant => '어느 식당인가요?';

  @override
  String get wishWhereTo => '어디로 갈까요?';

  @override
  String get wishWhatIsIt => '무엇인가요?';

  @override
  String get wishNotes => '메모 (크기, 색, 이유…)';

  @override
  String get wishLink => '링크 (선택)';

  @override
  String get wishPrice => '가격 (선택)';

  @override
  String get wishAddTo => '위시리스트에 추가';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '어떻게 놀까요?',
      'other': '어떤 데이트인가요?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => '아이디어를 고르거나 직접 계획하세요';

  @override
  String get dateGoalHangout => '만남 목표';

  @override
  String get dateGoalDate => '데이트 목표';

  @override
  String get dateOftenHangout => '얼마나 자주 만나고 싶나요?';

  @override
  String get dateOftenDate => '얼마나 자주 데이트하고 싶나요?';

  @override
  String get datePerWeek => '주마다';

  @override
  String get datePerMonth => '달마다';

  @override
  String get dateFewer => '줄이기';

  @override
  String get dateMore => '늘리기';

  @override
  String get dateSaveGoal => '목표 저장';

  @override
  String get dateRemoveGoal => '목표 삭제';

  @override
  String get dateHangouts => '만남';

  @override
  String get dateNight => '데이트';

  @override
  String get dateThisMonth => '이번 달';

  @override
  String get dateHangoutsIn => '만남';

  @override
  String get dateDatesIn => '데이트';

  @override
  String get dateSoFar => '지금까지의 데이트';

  @override
  String get dateAvg => '평균 평점';

  @override
  String get dateHow => '어땠나요?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '만남을 평가해 보세요. 둘만 볼 수 있어요',
      'other': '데이트를 평가해 보세요. 둘만 볼 수 있어요',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => '캘린더';

  @override
  String get dateOurHangouts => '우리의 만남';

  @override
  String get dateOurDates => '우리의 데이트';

  @override
  String get datePlanHangout => '만날 계획 세우기';

  @override
  String get datePlanDate => '데이트 계획 세우기';

  @override
  String get dateSetHangout => '만남 목표 정하기';

  @override
  String get dateSetDate => '데이트 목표 정하기';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '예를 들면 일주일에 한 번 만나기. 기록은 맡겨 주세요.',
      'other': '예를 들면 일주일에 한 번 데이트. 기록은 맡겨 주세요.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => '목표 정하기';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '이번 달 목표 달성! $emoji',
      'other': '이번 주 목표 달성! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '이번 달 $n번 더 예정',
      'other': '이번 주 $n번 더 예정',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '이번 달 $n번 남음',
      'other': '이번 주 $n번 남음',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n개월 연속',
      'other': '🔥 $n주 연속',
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
      other: '한 달에 $countString번 만나기',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일주일에 $countString번 만나기',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '한 달에 $countString번 데이트',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일주일에 $countString번 데이트',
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
      other: '하트 $countString개',
      one: '하트 $countString개',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return '정말 좋았나 봐요 $emoji';
  }

  @override
  String get dateNoted => '고마워요! 다음에 참고할게요';

  @override
  String get dateNoneHangout => '아직 만날 계획이 없어요';

  @override
  String get dateNoneDate => '아직 데이트 계획이 없어요';

  @override
  String get datePutIn => '아이디어를 골라 캘린더에 넣어 보세요 💫';

  @override
  String get dateFromWish => '위시리스트에서';

  @override
  String get dateIdeas => '아이디어';

  @override
  String get dateOwn => '내 아이디어';

  @override
  String get surTitle => '깜짝 선물';

  @override
  String surFor(String name) {
    return '$name님 놀라게 하기';
  }

  @override
  String get surForYou => '나에게 온 것';

  @override
  String get surUnwrapped => '열어 본 것';

  @override
  String get surSent => '내가 보낸 것';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name님이 열어 봤어요 $emoji';
  }

  @override
  String surDelivered(String date) {
    return '$date에 도착';
  }

  @override
  String surArrives(String when) {
    return '$when 깜짝 도착해요';
  }

  @override
  String get surCallOffTitle => '이 서프라이즈를 취소할까요?';

  @override
  String surCallOffBody(String name) {
    return '도착하지 않아요. $name님은 이런 게 있었는지도 몰라요.';
  }

  @override
  String get surCallOff => '취소하기';

  @override
  String get surCalledOff => '취소했어요';

  @override
  String surSentYou(String name) {
    return '$name님이 서프라이즈를 보냈어요!';
  }

  @override
  String get surTap => '눌러서 풀어 보기';

  @override
  String surFrom(String name, String emoji) {
    return '$name님이 보냄 $emoji';
  }

  @override
  String get surHeartBack => '하트로 답하기';

  @override
  String get surScheduled => '예약했어요 🤫 짝꿍은 꿈에도 모를 거예요';

  @override
  String get surSentToast => '서프라이즈를 보냈어요 🎁';

  @override
  String surNoteFor(String name) {
    return '$name님에게 쓰는 비밀 메모…';
  }

  @override
  String get surPickPhoto => '사진 고르기';

  @override
  String get surMessage => '메시지 추가 (선택)';

  @override
  String get surCompliment => '칭찬 쓰기';

  @override
  String get surOrPick => '또는 골라 보세요';

  @override
  String get surNow => '지금 바로';

  @override
  String get surThem => '놀라게 하기';

  @override
  String surRandom(String name) {
    return '앞으로 24시간 안에 무작위로 도착해요. 언제인지 $name님은 몰라요.';
  }

  @override
  String surStraight(String name) {
    return '$name님에게 바로 도착해요.';
  }

  @override
  String get surSchedule => '서프라이즈 예약하기';

  @override
  String get surSend => '서프라이즈 보내기';

  @override
  String get timeFriends => '우리 우정의 타임라인';

  @override
  String get timeLove => '우리 사랑의 타임라인';

  @override
  String get timeFriendsHint =>
      '소중한 순간을 추가하세요: 처음 만난 날, 첫 여행, 아직도 웃게 되는 밤들. 두 사람 모두 추가하고 수정할 수 있어요.';

  @override
  String get timeLoveHint =>
      '소중한 순간을 추가하세요: 첫 대화, 첫 데이트, 여행, 모든 것이 달라진 날. 두 사람 모두 추가하고 수정할 수 있어요.';

  @override
  String get timeAdd => '순간 추가';

  @override
  String get timeDelete => '이 순간을 삭제할까요?';

  @override
  String get commonGoneBoth => '두 사람 모두에게서 사라져요.';

  @override
  String get timeEdit => '순간 수정';

  @override
  String get timeNew => '새로운 순간';

  @override
  String get timeWhat => '무슨 일이 있었나요?';

  @override
  String get timeStory => '이야기 (선택)';

  @override
  String get timeAddOurs => '우리 타임라인에 추가';

  @override
  String get timeTapDate => '눌러서 날짜 바꾸기';

  @override
  String get togTitle => '함께';

  @override
  String get togQuestion => '오늘의 질문';

  @override
  String get togNewEvery => '매일 아침 새로운 질문';

  @override
  String get togRevealedAnswers => '공개됐어요. 두 답을 모두 확인하세요';

  @override
  String commonWaitingFor(String name) {
    return '$name님을 기다리는 중';
  }

  @override
  String get togKnowMe => '나를 얼마나 알아?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '나를 기다리는 게임 $countString개',
      one: '나를 기다리는 게임 $countString개',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return '나에 대해 답하면 $name님이 맞혀요';
  }

  @override
  String get togAdmirer => '비밀 팬';

  @override
  String togAdmirerBody(String name) {
    return '$name님에게 익명으로 메모나 사진을 보내고, 나중에 정체를 밝혀요';
  }

  @override
  String get togPast => '지난 질문';

  @override
  String get commonSeeAll => '모두 보기';

  @override
  String get togChat => '채팅';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name님의 새 메시지 $countString개',
      one: '$name님의 새 메시지 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => '메시지, 사진, 음성 메모. 둘만의 공간이에요';

  @override
  String get togNightRitual => '잘 자 인사';

  @override
  String get togBothSaid => '두 사람 모두 잘 자라고 인사했어요 💫';

  @override
  String togSaidTurn(String name) {
    return '$name님이 잘 자라고 인사했어요. 이제 내 차례!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': '잘 자 메시지, 가장 좋았던 순간, 그리고 포옹',
      'other': '잘 자 메시지, 가장 좋았던 순간, 그리고 뽀뽀',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '너를 사랑하는 100가지 이유';

  @override
  String get reasonsSpecial => '네가 특별한 100가지 이유';

  @override
  String togNewReason(String name) {
    return '$name님의 새로운 이유가 기다리고 있어요!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$name님의 이유 100개 중 $num개 · 매일 하나씩 열려요';
  }

  @override
  String get togLetters => '미래에서 온 편지';

  @override
  String get togLetterOpened => '나에게 온 편지가 방금 열렸어요!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '나를 기다리는 봉인된 편지 $countString통',
      one: '나를 기다리는 봉인된 편지 $countString통',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return '$name님이 나중에 열어 볼 편지를 쓰세요';
  }

  @override
  String get togToUnwrap => '풀어 볼 서프라이즈가 있어요!';

  @override
  String get togSurBody => '비밀 메모, 사진, 칭찬, 선물';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '첫 채팅, 첫 여행, 모든 소중한 순간',
      'other': '첫 채팅, 첫 데이트, 모든 소중한 순간',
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
      other: '지금까지 $countString개의 순간',
      one: '지금까지 $countString개의 순간',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => '우정의 방';

  @override
  String get shrineLove => '사랑의 방';

  @override
  String togShrineBuilt(String name) {
    return '$name님이 나를 위한 방을 만들었어요 ✨';
  }

  @override
  String togShrineBody(String name) {
    return '$name님을 위한 작은 공간';
  }

  @override
  String get alwaysTitle => '언제나 함께';

  @override
  String get togCalendar => '우리 캘린더';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '만남, 여행, 생일, 디데이',
      'other': '데이트, 여행, 생일, 디데이',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => '오늘';

  @override
  String get lowTomorrow => '내일';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일 후',
      one: '$countString일 후',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · 이번 달 지금까지 $n번',
      'other': '$goal · 이번 주 지금까지 $n번',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return '다음: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '$name님과 만날 계획을 세워 보세요. 직접 또는 온라인으로',
      'other': '$name님과 데이트 계획을 세워 보세요. 직접 또는 온라인으로',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => '집안일, 여행, 계획을 함께 쓰는 목록';

  @override
  String togOpen(String num) {
    return '$num개 남음';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num개 남음 · 내 것 $num2개';
  }

  @override
  String get insightsTitle => '우리의 기록';

  @override
  String get togInsightsBody => '기념할 순간, 기분, 누가 무엇을 하는지';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '선물, 식당, 여행, 놀 아이디어',
      'other': '선물, 식당, 여행, 데이트 아이디어',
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
      other: '이루고 싶은 위시 $countString개',
      one: '이루고 싶은 위시 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => '우리 식물';

  @override
  String togStreak(String num, String num2) {
    return '🔥 $num일 연속 · 최고 $num2일';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $countString개',
      one: '새 메시지 $countString개',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return '$name님이 보냄';
  }

  @override
  String get togReadLetter => '편지 읽기';

  @override
  String togLetterFrom(String name) {
    return '$name님의 편지가 방금 열렸어요';
  }

  @override
  String get togUnwrap => '서프라이즈 풀어 보기';

  @override
  String get togIsToday => '바로 오늘이에요';

  @override
  String get togYourTurn => '내가 할 차례';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name님과 할 게임 $countString개가 있어요',
      one: '$name님과 할 게임 $countString개가 있어요',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => '오늘의 질문에 답하기';

  @override
  String get togNightBack => '잘 자라고 답하기';

  @override
  String togAlready(String name) {
    return '$name님은 이미 인사했어요';
  }

  @override
  String get togOpenReason => '오늘의 이유 열기';

  @override
  String togNewOne(String name) {
    return '$name님의 새로운 이유';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '내 할 일 $countString개',
      one: '내 할 일 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => '함께 쓰는 목록에 있어요';

  @override
  String togSayMiss(String name) {
    return '$name님이 얼마나 보고 싶은지 말해 주세요';
  }

  @override
  String get togSecond => '금방 끝나요';

  @override
  String get togForToday => '오늘 할 것';

  @override
  String get togPlay => '놀이';

  @override
  String get togLove => '사랑';

  @override
  String get togPlan => '계획';

  @override
  String get togBothPick => '둘 다 얼마나인지 고르고 함께 공개해요';

  @override
  String get togWhoMore => '공개됐어요. 누가 더 보고 싶어 하는지 보세요';

  @override
  String togWaitDots(String name) {
    return '$name님을 기다리는 중…';
  }

  @override
  String togAnswered(String name) {
    return '$name님이 답했어요. 이제 내 차례!';
  }

  @override
  String get togHowMiss => '내가 얼마나 보고 싶어?';

  @override
  String get togCollect => '답한 질문이 여기에 모여요.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString일 연속',
      one: '$countString일 연속',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => '연속 기록 시작하기';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최고 $best일 · 얼리기 $countString개 남음',
      one: '최고 $best일 · 얼리기 $countString개 남음',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => '오늘 둘 다 무언가를 보내면 시작돼요';

  @override
  String togFreezeCovered(String days) {
    return '❄️ 얼리기가 $days 기록을 지켰어요';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a, $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num일, 얼리기로 지켰어요';
  }

  @override
  String plantStreak(String num) {
    return '🔥 $num일 연속';
  }

  @override
  String get plantBest => '최고 기록';

  @override
  String get plantStage => '단계';

  @override
  String get plantFreezes => '남은 얼리기';

  @override
  String get plantToday => '오늘';

  @override
  String get plantYou => '나 참여함';

  @override
  String plantThem(String name) {
    return '$name님 참여함';
  }

  @override
  String get plantCounts =>
      '무언가 보내기, 하트 누르기, 오늘의 질문에 답하기 모두 인정돼요. 자정 전에 두 사람 모두 참여해야 하루가 쌓여요.';

  @override
  String get plantFreezesTitle => '연속 기록 얼리기';

  @override
  String plantRefills(String date) {
    return '$date에 다시 채워져요';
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
          '매달 얼리기 $countString개를 받아요$extra. 하루를 놓치면 저절로 하나가 쓰여 연속 기록이 지켜져요. 쓰지 않은 얼리기는 다음 달로 넘어가지 않아요.',
      one:
          '매달 얼리기 $countString개를 받아요$extra. 하루를 놓치면 저절로 하나가 쓰여 연속 기록이 지켜져요. 쓰지 않은 얼리기는 다음 달로 넘어가지 않아요.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (Plus는 3개)';

  @override
  String get plantGetMore => 'Plus로 얼리기 더 받기';

  @override
  String get plantMilestones => '기념 단계';

  @override
  String get commonYear1 => '1년';

  @override
  String plantYears(String num) {
    return '🌸 $num년';
  }

  @override
  String get plantHow => '식물은 어떻게 자라나요?';

  @override
  String get plantThirsty => '식물이 목말라요. 오늘 둘 다 참여하면 다시 살아나요 💧';

  @override
  String get plantBloomKeep => '활짝 피었어요 🌸 함께 연속 기록을 이어 가요';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '개화 $year년 차까지 $countString일 남음 🌸',
      one: '개화 $year년 차까지 $countString일 남음 🌸',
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
      other: '$countString일만 더 지나면 다음 단계: $stage',
      one: '$countString일만 더 지나면 다음 단계: $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => '어제';

  @override
  String plantEnded(String num, String day) {
    return '$num일 연속 기록이 $day 끊겼어요';
  }

  @override
  String get plantEndedBody =>
      '남은 얼리기가 없었어요. 식물의 크기와 최고 기록은 그대로예요. 오늘 둘 다 참여하면 다시 살아나요.';

  @override
  String plantCovered(String day) {
    return '얼리기가 $day 기록을 지켰어요';
  }

  @override
  String plantCoveredBody(String num) {
    return '아무것도 잃지 않았어요. $num일 연속 기록은 안전해요.';
  }

  @override
  String get plantTodayCounts => '오늘도 성공!';

  @override
  String plantComeBack(String num) {
    return '내일 다시 와서 $num일을 만들어요.';
  }

  @override
  String get plantBothNeed => '아직 두 사람 모두 참여해야 해요.';

  @override
  String plantTheyIn(String name) {
    return '$name님이 참여했어요. 이제 내 차례!';
  }

  @override
  String plantYouIn(String name) {
    return '참여했어요. $name님을 기다리는 중이에요.';
  }

  @override
  String get plantRevive => '오늘 식물을 다시 살려 주세요';

  @override
  String get plantStart => '오늘 연속 기록을 시작하세요';

  @override
  String plantTimeLeft(String time) {
    return '오늘 $time 남음';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num시간 $num2분';
  }

  @override
  String plantM(String num) {
    return '$num분';
  }

  @override
  String plantRisky(String who) {
    return '$who 얼리기가 없어요. 오늘을 놓치면 연속 기록이 끊겨요.';
  }

  @override
  String plantSafe(String who) {
    return '$who 오늘을 놓쳐도 얼리기가 저절로 쓰여요.';
  }

  @override
  String get plantG1 => '매일 두 사람 모두 참여하기';

  @override
  String plantG1b(String name) {
    return '사진, 메모, 음성을 보내거나, 하트를 누르거나, 오늘의 질문에 답하세요. 자정 전에 나와 $name님 모두 하나라도 하면 하루가 쌓여요.';
  }

  @override
  String get plantG2 => '연속 기록은 하루에 하나씩';

  @override
  String get plantG2b => '같은 날 더 많이 해도 더 늘지 않아요. 함께한 하루 = +1.';

  @override
  String get plantG3 => '단계마다 식물이 자라요';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60, 100일, 그리고 1년(365일)에 활짝 피어요. 절대 작아지지 않아요.';

  @override
  String get plantG4 => '저녁 8시 알림';

  @override
  String get plantG4b => '연속 기록이 이어지는 중인데 아직 참여하지 않은 사람이 있으면 살짝 알려 드려요.';

  @override
  String get plantG5 => '하루를 놓쳤나요? 얼리기가 지켜 줘요';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': '얼리기가 저절로 쓰여 연속 기록이 지켜져요 (그날은 늘지 않아요). 매달 3개를 받아요. 1일에 다시 채워지고 다음 달로 넘어가지 않아요.',
      'other': '얼리기가 저절로 쓰여 연속 기록이 지켜져요 (그날은 늘지 않아요). 매달 1개(Plus는 3개)를 받아요. 1일에 다시 채워지고 다음 달로 넘어가지 않아요.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => '얼리기가 없나요? 식물이 목말라져요';

  @override
  String get plantG6b =>
      '연속 기록이 0으로 돌아가고 식물이 시들어요. 하지만 죽지 않고 크기도 그대로이며 최고 기록도 남아 있어요. 다음 날 함께 참여하면 다시 살아나요. 새 연속 기록이 다음 단계에 닿으면 다시 자라요.';

  @override
  String get plantG7 => '1년이 지나면: 개화 연차';

  @override
  String get plantG7b =>
      '365일이 되면 식물이 활짝 피어요. 계속 이어 가면 함께한 해마다 개화 연차가 쌓여요. 730일에 2년, 1,095일에 3년, 이렇게요. 그때마다 두 사람 모두 알림을 받아요.';

  @override
  String get plantHowTitle => '우리 식물이 자라는 법';

  @override
  String get plantHowBody => '하루하루 함께 키워요.';

  @override
  String get commonGotIt => '알겠어요';

  @override
  String plantThirstyStage(String stage) {
    return '💧 목마른 $stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 활짝 핌 · $num년 차';
  }

  @override
  String plantStageOf(String num, String stage) {
    return '$num단계 · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return '예상: $guess';
  }

  @override
  String get gameAnswer5 => '나에 대한 질문 5개에 답하기';

  @override
  String gameSwap(String name) {
    return '$name님이 내 답을 맞혀요. 그다음엔 바꿔서!';
  }

  @override
  String get gameStart => '새 게임 시작하기';

  @override
  String get gameMine => '내 질문';

  @override
  String get gameWriteOwn => '직접 질문 만들기';

  @override
  String gameWritten(String num) {
    return '$num개 만듦';
  }

  @override
  String get gameSchedule => '예약';

  @override
  String get gameNone => '아직 게임이 없어요.';

  @override
  String get gameAboutYou => '나에 대해';

  @override
  String gameAbout(String name) {
    return '$name님에 대해';
  }

  @override
  String get gameYourTurn => '내 차례';

  @override
  String get gameScores => '점수';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '게임 $countString번',
      one: '게임 $countString번',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '만점 $num번';
  }

  @override
  String gameYouKnow(String name) {
    return '내가 아는 $name님';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name님이 아는 나';
  }

  @override
  String get gameSAnswer => '나에 대해 답하기';

  @override
  String gameSWaitAnswer(String name) {
    return '$name님의 답을 기다리는 중';
  }

  @override
  String gameSGuess(String name) {
    return '$name님의 답 맞히기';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$name님의 예상을 기다리는 중';
  }

  @override
  String gameSScore(String num, String total) {
    return '점수 $num/$total';
  }

  @override
  String get gameSExpired => '만료됨 · 2일 동안 아무도 하지 않음';

  @override
  String get gameSYou => '내가 취소했어요';

  @override
  String gameSThey(String name) {
    return '$name님이 취소했어요';
  }

  @override
  String get commonOff => '꺼짐';

  @override
  String get commonSoon => '곧';

  @override
  String get commonTomorrow => '내일';

  @override
  String gameNext(String when) {
    return '다음: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return '다음: $when · 나에 대해';
  }

  @override
  String gameNextAbout(String when, String name) {
    return '다음: $when · $name님에 대해';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 나를 얼마나 알아? $name에 대한 내 점수는 $num/$total. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 나를 얼마나 알아? 나에 대한 $name의 점수는 $num/$total. $verdict';
  }

  @override
  String get gameSent => '채팅으로 보냈어요';

  @override
  String get gameCancelTitle => '이 게임을 취소할까요?';

  @override
  String get gameCancelBody => '아무도 점수를 받지 않아요. 언제든지 새로 시작할 수 있어요.';

  @override
  String get gameCancel => '게임 취소';

  @override
  String get gameKeep => '계속하기';

  @override
  String get gameNotFound => '게임을 찾을 수 없어요';

  @override
  String get gameNotFoundBody => '이전 연결에서 한 게임일 수 있어요.';

  @override
  String get gameExpired => '만료된 게임이에요';

  @override
  String get gameCancelled => '취소된 게임이에요';

  @override
  String get commonSending => '보내는 중…';

  @override
  String get gameGuessesSent => '예상을 보냈어요';

  @override
  String get gameGetting => '점수를 가져오는 중…';

  @override
  String get gameAllAnswered => '모두 답했어요';

  @override
  String get gameSendThem => '이대로 보내거나, 뒤로 가서 마지막 답을 바꿀 수 있어요.';

  @override
  String get gameSendMine => '내 답 보내기';

  @override
  String get gameChangeLast => '마지막 답 바꾸기';

  @override
  String gameAsked(String name) {
    return '$name님의 질문 ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$name님은 뭐라고 답할까요?';
  }

  @override
  String get gamePrev => '이전 질문';

  @override
  String gameLeaveGuess(String name) {
    return '나가도 괜찮아요. 게임은 그대로 있어요. $name님이 맞히면 알려 드릴게요.';
  }

  @override
  String get gameLeaveTurn => '나가도 괜찮아요. 게임은 그대로 있어요. 내가 맞힐 차례가 되면 알려 드릴게요.';

  @override
  String get gameLeave => '지금은 나가기';

  @override
  String gameV1(String emoji) {
    return '천생연분! $emoji';
  }

  @override
  String get gameV2 => '거의 완벽 ✨';

  @override
  String get gameV3 => '꽤 가까워요 😊';

  @override
  String get gameV4 => '더 알아 가요 😅';

  @override
  String get gameV5 => '깊은 대화가 필요해요 🙈';

  @override
  String get gameYouScored => '내 점수';

  @override
  String gameTheyScored(String name) {
    return '$name님의 점수';
  }

  @override
  String get gameAnswers => '정답';

  @override
  String get gameShare => '결과 공유';

  @override
  String gameShareText(String link) {
    return '우리는 서로를 얼마나 알까? 커플과 절친을 위한 앱 Duosy에서 해 봤어. 소중한 사람과 해 봐: $link';
  }

  @override
  String get gameToChat => '채팅으로 보내기';

  @override
  String get gameAgain => '다시 하기 — 내가 답할 차례';

  @override
  String get gsWhich => '어떤 질문으로 할까요?';

  @override
  String get gsGuesses => '짝꿍이 내 답을 맞혀요.';

  @override
  String get gs5of100 => 'Duosy 질문 100개 중 5개, 매번 새로운 질문';

  @override
  String get gsWriteFirst => '먼저 내 질문을 만들어 보세요';

  @override
  String get gsUpTo5 => '내 질문을 5개까지 고르세요. 나머지는 채워 드려요';

  @override
  String get gs2plus3 => '내 질문 2개 + Duosy 질문 3개';

  @override
  String get gsWriteOne => '먼저 질문을 하나 만들어 보세요';

  @override
  String gsPickUpTo(String num) {
    return '$num개까지 고르기';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num개 선택 · Duosy 질문 $num2개를 더해 5개';
  }

  @override
  String get gsPicked5 => '5개 선택 · 모두 내 질문';

  @override
  String get gsPickOne => '하나 이상 골라 주세요';

  @override
  String get gsStart => '게임 시작';

  @override
  String get gsNew => '새 질문';

  @override
  String get gsAskSelf => '나에 대해 묻기';

  @override
  String gsAskSelfBody(String name) {
    return '나만 답을 아는 질문을 만들어 보세요. 게임에서 $name님이 맞혀요.';
  }

  @override
  String gsOnlyYou(String name) {
    return '나만 볼 수 있어요. $name님은 게임에서 만나게 돼요.';
  }

  @override
  String get gsTapTrue => '이제 나에게 맞는 답을 누르세요';

  @override
  String get gsWriteQ => '질문을 써 주세요';

  @override
  String get gsFillAll => '모든 보기를 채워 주세요';

  @override
  String get gsTapAnswer => '나에게 맞는 답을 누르세요';

  @override
  String get gsDelete => '이 질문을 삭제할까요?';

  @override
  String get gsDeleteBody => '더 이상 게임에 나오지 않아요.';

  @override
  String get gsEdit => '질문 수정';

  @override
  String get gsIdea => '아이디어가 필요한가요? 하나 눌러 보세요';

  @override
  String get gsQuestion => '질문';

  @override
  String get gsOptions => '보기 · 나에게 맞는 것을 누르세요';

  @override
  String gsHasToGuess(String name) {
    return '$name님이 맞혀야 해요.';
  }

  @override
  String get gsAddOption => '보기 추가';

  @override
  String get gsAdd => '질문 추가';

  @override
  String get gsPickDay => '하루 이상 골라 주세요';

  @override
  String gsWillArrive(String days, String time) {
    return '$days $time에 게임이 도착해요';
  }

  @override
  String get gsOff => '예약을 껐어요';

  @override
  String get gsTitle => '게임 예약';

  @override
  String get gsAuto => '게임 자동으로 보내기';

  @override
  String gsTurns(String name) {
    return '번갈아 가며: 나에 대해, 그다음엔 $name님에 대해.';
  }

  @override
  String get gsDays => '요일';

  @override
  String get gsEveryDay => '매일';

  @override
  String get gsTime => '시간';

  @override
  String get commonChange => '변경';

  @override
  String get gsQuestions => '질문';

  @override
  String get gs5short => 'Duosy 질문 100개 중 5개';

  @override
  String get gsEach => '각자 만든 질문 (없으면 Duosy 질문)';

  @override
  String get gs2their => '직접 만든 2개 + Duosy 질문 3개';

  @override
  String get gsWaits => '지난 게임이 끝날 때까지 새 게임은 기다려요.';

  @override
  String get gsMyAnswer => '이게 내 답이에요';

  @override
  String gsOption(String num) {
    return '보기 $num';
  }

  @override
  String get gsRemoveOption => '보기 삭제';

  @override
  String get missTitle => '보고 싶어 지수';

  @override
  String get missPast => '지난 날들';

  @override
  String missHow(String name) {
    return '오늘 $name님이 얼마나 보고 싶나요?';
  }

  @override
  String missAlready(String name) {
    return '$name님은 이미 답했어요 👀 이제 내 차례!';
  }

  @override
  String missSecret(String name) {
    return '$name님도 답할 때까지 내 답은 비밀이에요';
  }

  @override
  String get missLock => '내 답 확정하기';

  @override
  String missLocked(String num, String emoji) {
    return '확정: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return '$name님의 답을 기다리는 중이에요. 결과는 두 사람이 동시에 볼 수 있어요.';
  }

  @override
  String missSync(String emoji) {
    return '완벽하게 통했어요 $emoji 서로 똑같이 보고 싶어 해요.';
  }

  @override
  String missWin(String name) {
    return '이번엔 내가 이겼어요. $name님을 더 보고 싶어 하네요 🥺';
  }

  @override
  String missTheyMore(String name) {
    return '오늘은 $name님이 나를 더 보고 싶어 해요 🥺';
  }

  @override
  String get missIn => '결과가 나왔어요!';

  @override
  String get missTomorrow => '내일 새로운 라운드로 다시 만나요';

  @override
  String missPillYou(String num, String emoji) {
    return '나 $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return '$num년 차';
  }

  @override
  String qDay(String num) {
    return '$num일째';
  }

  @override
  String qDayOf(String num, String total) {
    return '$total일 중 $num일째';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return '$num년 차 · $total일 중 $num2일째';
  }

  @override
  String qCount(String num) {
    return '질문 $num개';
  }

  @override
  String get qUpdated => '답을 업데이트했어요';

  @override
  String qShare(String emoji, String link) {
    return 'Duosy에서 우리의 오늘의 질문 $emoji\n커플과 절친을 위한 앱이에요. 매일 새로운 질문이 오고, 둘 다 답하면 서로의 답을 볼 수 있어요. 소중한 사람과 함께해 보세요: $link';
  }

  @override
  String get qChangePack => '질문 팩 바꾸기';

  @override
  String get qStillOpen => '어제 질문이 아직 열려 있어요';

  @override
  String get qOfDay => '오늘의 질문';

  @override
  String qEarlier(String name) {
    return '$name님이 먼저 답했어요. 답하면 볼 수 있어요';
  }

  @override
  String qAnswered(String name) {
    return '$name님이 답했어요. 답하면 볼 수 있어요';
  }

  @override
  String get qHint => '내 답… 둘 다 답하면 공개돼요';

  @override
  String get qUpdate => '내 답 업데이트';

  @override
  String get qEditMine => '내 답 수정';

  @override
  String qNudge(String name) {
    return '$name님 콕 찌르기';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$name님을 콕 찔렀어요 $emoji';
  }

  @override
  String qReacted(String emoji) {
    return '$emoji 반응했어요';
  }

  @override
  String get qShareCard => '이 카드 공유';

  @override
  String get qStayOpen => '답하지 않은 질문은 며칠 동안 열려 있어요.';

  @override
  String get qArrives => '매일 아침 새로운 질문이 도착해요.';

  @override
  String qReact(String emoji) {
    return '$emoji 반응하기';
  }

  @override
  String get qNoPast => '아직 지난 질문이 없어요';

  @override
  String get qNoPastBody => '매일 함께 답하며 모아 보세요.';

  @override
  String get q18 => '만 18세 이상인가요?';

  @override
  String get q18Body => '\"설레는 질문\" 팩에는 성인을 위한 질문이 있어요.';

  @override
  String get q18Ok => '만 18세 이상이에요';

  @override
  String qConfirmToo(String name) {
    return '$name님도 확인해야 해요';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '\"$pack\" 팩은 성인용이라 두 사람 모두 만 18세 이상인지 확인해요. $name님에게도 골라 달라고 물어볼게요.';
  }

  @override
  String qAsk(String name) {
    return '$name님에게 물어보기';
  }

  @override
  String qAskedNow(String name) {
    return '$name님에게 물어봤어요 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name님이 확인했어요. \"$pack\" 팩을 다시 골라 주세요.';
  }

  @override
  String qNight(String name) {
    return '$name님은 지금 밤이에요. 그쪽 아침에 다시 해 보세요.';
  }

  @override
  String qAlreadyAsked(String name) {
    return '오늘 이미 $name님에게 물어봤어요.';
  }

  @override
  String qPackNext(String pack) {
    return '다음 질문부터 \"$pack\" 팩이 시작돼요';
  }

  @override
  String qPackOn(String pack) {
    return '\"$pack\" 팩을 골랐어요';
  }

  @override
  String get qPacks => '질문 팩';

  @override
  String get qPacksBody => '두 사람이 받을 질문의 종류';

  @override
  String get gnTitle => '잘 자';

  @override
  String get gnSweet => '두 사람 모두 좋은 꿈 꿔요 💫';

  @override
  String get gnTime => '잘 자라고 인사할 시간';

  @override
  String get gnBoth => '오늘 밤 두 사람 모두 잘 자라고 인사했어요.';

  @override
  String gnShare(String name) {
    return '오늘 가장 좋았던 일을 $name님과 나눠 보세요.';
  }

  @override
  String get gnEarly => '저녁에 하는 인사지만 일찍 해도 괜찮아요.';

  @override
  String gnNotYet(String name) {
    return '$name님은 아직 인사하지 않았어요';
  }

  @override
  String gnWaiting(String name) {
    return '$name님의 잘 자 인사를 기다리는 중…';
  }

  @override
  String get gnPast => '지난 밤들';

  @override
  String get gnP1 => '좋은 꿈 꿔 💤';

  @override
  String get gnP2 => '잘 자, 친구야 🌙';

  @override
  String get gnP3 => '잘 자, 사랑해 🌙';

  @override
  String get gnP4 => '내일이 기다려져 ✨';

  @override
  String get gnP5 => '푹 자 🧸';

  @override
  String get gnMic => '음성 메모를 녹음하려면 마이크를 허용하세요';

  @override
  String get gnNoRecord => '녹음을 시작할 수 없어요';

  @override
  String get gnSent => '잘 자 인사를 보냈어요 🌙';

  @override
  String get gnYours => '내 잘 자 인사';

  @override
  String gnFor(String name) {
    return '$name님에게 보내는 잘 자 메시지';
  }

  @override
  String get gnBest => '오늘 가장 좋았던 순간';

  @override
  String get gnSmile => '오늘 나를 웃게 한 일';

  @override
  String get gnRemoveVoice => '음성 메모 삭제';

  @override
  String get gnVoice => '음성 메모';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': '포옹 포함 $emoji',
      'other': '뽀뽀 포함 $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': '잘 자 포옹 더하기',
      'other': '잘 자 뽀뽀 더하기',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => '잘 자라고 인사하기';

  @override
  String get gnBestMoment => '✨ 가장 좋았던 순간';

  @override
  String get rsByYou => '내가 쓴 이유';

  @override
  String get rsNone => '아직 이유가 없어요';

  @override
  String rsNoneBody(String name) {
    return '$name님이 나를 위한 이유를 쓰면 매일 하나씩 여기서 열려요.';
  }

  @override
  String get rsSoFar => '지금까지 받은 이유';

  @override
  String rsOf(String num, String total) {
    return '이유 $total개 중 $num개';
  }

  @override
  String rsMore(String name) {
    return '$name님이 더 쓸 게 있대요 ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num개 대기 중 · 다음은 $when';
  }

  @override
  String rsHere(String num) {
    return '$num번째 이유가 도착했어요!';
  }

  @override
  String get rsTap => '눌러서 열어 보세요';

  @override
  String get rsI1 => '너의 …하는 모습';

  @override
  String get rsI2 => '너는 항상…';

  @override
  String get rsI3 => '네가 …할 때 정말 좋아';

  @override
  String get rsI4 => '너와 있으면…';

  @override
  String get rsI5 => '너 말고는 아무도…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when, $name님에게 $emoji';
  }

  @override
  String get rsFirst => '첫 번째 이유를 써 보세요';

  @override
  String rsFirstBody(String name) {
    return '100개까지 마음껏 추가하세요. $name님은 매일 아침 하나씩 받아요.';
  }

  @override
  String get rsAdd => '이유 추가';

  @override
  String get rsDelete => '이 이유를 삭제할까요?';

  @override
  String rsDeleteBody(String name) {
    return '$name님에게 전해지지 않아요.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$total개 중 $num개 작성 · $name님이 $num2개 읽음';
  }

  @override
  String rsRead(String name) {
    return '$name님이 읽음 ✓';
  }

  @override
  String get rsDelivered => '전송됨, 아직 읽지 않음';

  @override
  String rsNumber(String num) {
    return '$num번째 이유';
  }

  @override
  String get rsWhy => '왜 특별한가요?';

  @override
  String get rsAddBtn => '이유 추가';

  @override
  String shFor(String name) {
    return '$name님에게';
  }

  @override
  String shMade(String name) {
    return '$name님이 나를 위해 만들었어요';
  }

  @override
  String shBestie(String name) {
    return '나의 절친 $name에게';
  }

  @override
  String shWithLove(String name) {
    return '사랑을 담아, $name에게';
  }

  @override
  String shNotBuilt(String name) {
    return '$name님이 아직 내 방을 만들지 않았어요';
  }

  @override
  String get shBuildHint => '먼저 짝꿍의 방을 만들어 보세요. 눈치챌지도 몰라요 😉';

  @override
  String get shBuild => '짝꿍의 방 만들기';

  @override
  String get shFavTitle => '좋아하는 것';

  @override
  String get shFavSub => '짝꿍의 어떤 점인가요?';

  @override
  String shFav(String thing) {
    return '가장 좋아하는 $thing';
  }

  @override
  String shTheirFav(String thing) {
    return '짝꿍이 가장 좋아하는 $thing';
  }

  @override
  String get shWriteHere => '여기에 쓰세요';

  @override
  String get shMessage => '짝꿍에게 남기는 메시지';

  @override
  String get shHeart => '마음에서 우러난 한마디';

  @override
  String get shName => '방 이름 정하기';

  @override
  String get shRemovePhoto => '이 사진을 뺄까요?';

  @override
  String get shLeaves => '방에서 사라져요.';

  @override
  String get commonRemove => '빼기';

  @override
  String get commonPhotos => '사진';

  @override
  String shAddUpTo(String num) {
    return '짝꿍 사진을 $num장까지 추가';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '사진 $total장 중 $num장';
  }

  @override
  String get shFavs => '좋아하는 것들';

  @override
  String get shFavsBody => '짝꿍이 좋아하는 노래, 음식, 장소…';

  @override
  String get shMessages => '메시지';

  @override
  String get shMessagesBody => '언제든 읽을 수 있는 작은 메시지를 남겨요';

  @override
  String get shMemories => '함께한 추억';

  @override
  String get shMemoriesBody => '서로에게 보낸 추억 중 좋아하는 것을 고정하세요';

  @override
  String get shLongPress => '길게 누르면 뺄 수 있어요. 짝꿍은 \"짝꿍이 보냄\" 탭에서 이 방을 볼 수 있어요.';

  @override
  String get shNoPhotos => '아직 사진이 없어요';

  @override
  String get shNoMessages => '아직 메시지가 없어요';

  @override
  String get shNoPinned => '아직 고정한 추억이 없어요';

  @override
  String get commonRename => '이름 바꾸기';

  @override
  String shTheme(String name) {
    return '$name 테마';
  }

  @override
  String get shPin => '추억 고정';

  @override
  String get shPinBody => '서로에게 보낸 것 중 하나를 고르세요';

  @override
  String get shNoMemories => '아직 추억이 없어요';

  @override
  String get inOnDuosy => 'Duosy에서';

  @override
  String get inTogether => '함께';

  @override
  String get inFriendship => '우정';

  @override
  String get tallyTogether => '함께';

  @override
  String get tallyFriends => '친구로';

  @override
  String get inWeeks => '함께한 시간, 주별로';

  @override
  String get inWho => '누가 무엇을 하나요';

  @override
  String get inMood => '기분, 지난 2주';

  @override
  String get inNumbers => '숫자로 보기';

  @override
  String get inMoments => '기억에 남는 순간';

  @override
  String inStreak(String num, String num2) {
    return '$num일 연속 · 최고 $num2일';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '하트 탭 $countString번',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '러브 탭 $countString번',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Duosy에서 연결됨';

  @override
  String get inFirstPhoto => '첫 사진';

  @override
  String get inSendOne => '하나 보내 보세요!';

  @override
  String get in7 => '7일 연속';

  @override
  String get in30 => '30일 연속';

  @override
  String get in100 => '100일 연속';

  @override
  String get inYear => '꼬박 1년';

  @override
  String get inBloom => '활짝 피었어요!';

  @override
  String get in100Mem => '함께한 추억 100개';

  @override
  String get inFirstHang => '첫 만남 계획하고 이루기';

  @override
  String get inFirstDate => '첫 데이트 계획하고 이루기';

  @override
  String get inPlanOne => '계획 세우기';

  @override
  String get inFirstLetter => '첫 편지 열기';

  @override
  String get inWriteOne => '한 통 쓰기';

  @override
  String get in25 => '이유 25개 공개';

  @override
  String get in50 => '오늘의 질문 50개';

  @override
  String inReached(String num, String total) {
    return '$total개 중 $num개 달성';
  }

  @override
  String get inOffline => '인터넷이 필요해요. 연결을 확인한 다음 눌러서 다시 시도하세요.';

  @override
  String get inCounting => '세는 중';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '8주 동안 $countString개 공유',
      one: '8주 동안 $countString개 공유',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '사진, 메모, 메시지, 편지, 잘 자 인사, 끝낸 할 일',
      'other': '사진, 메모, 메시지, 사랑의 메모, 잘 자 인사, 끝낸 할 일',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => '사진과 메모';

  @override
  String get inW2 => '채팅 메시지';

  @override
  String get inW3 => '이유, 편지, 서프라이즈';

  @override
  String get inW4 => '잘 자 인사';

  @override
  String get inW5 => '끝낸 할 일';

  @override
  String get inWNone => '무언가 공유하면 누가 무엇을 하는지 여기에 나타나요.';

  @override
  String get inMoodNone => '매일 기분을 설정하면 변화가 여기에 나타나요 😊';

  @override
  String inCommonYou(String mood) {
    return '나의 가장 흔한 기분: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return '$name님의 가장 흔한 기분: $mood';
  }

  @override
  String get inN1 => '사진, 메모, 낙서';

  @override
  String get inN2 => '하트 탭';

  @override
  String get inN3 => '러브 탭';

  @override
  String get inN4 => '함께 답한 질문';

  @override
  String get inN5 => '퀴즈 평균 점수';

  @override
  String inN6(String name) {
    return '보고 싶어 지수 (나 · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · 평균 $avg ❤️';
  }

  @override
  String get inN7 => '두 사람 모두 잘 자라고 한 밤';

  @override
  String get inN8 => '이유, 편지, 서프라이즈';

  @override
  String get inMomentsNone => '사진에 반응하고 타임라인에 순간을 추가하면 여기에서 볼 수 있어요.';

  @override
  String get clSpeaker => '스피커';

  @override
  String get clPhone => '휴대폰';

  @override
  String get clHeadphones => '헤드폰';

  @override
  String clBusy(String name) {
    return '$name님은 통화 중이에요';
  }

  @override
  String clLeft(String time) {
    return '오늘 $time 남음';
  }

  @override
  String get clGoChat => '채팅으로 가기 (통화는 계속돼요)';

  @override
  String clOffline(String name) {
    return '$name님의 휴대폰이 오프라인일 수 있어요';
  }

  @override
  String clMuted(String name) {
    return '$name님이 음소거함';
  }

  @override
  String get clWeakYou => '내 연결이 불안정해요';

  @override
  String clWeak(String name) {
    return '$name님의 연결이 불안정해요';
  }

  @override
  String get clSettings => '설정 열기';

  @override
  String get clPath => '권한 › 마이크 › 허용';

  @override
  String get clUnmute => '음소거 해제';

  @override
  String get clMute => '음소거';

  @override
  String get clEnd => '종료';

  @override
  String get haOff => 'Duosy 알림이 꺼져 있어서 전화가 울리지 않아요. 켜면 전화가 화면 위에 나타나요.';

  @override
  String get haFull =>
      '전화를 화면 위와 잠금 화면에 표시하려면 Android의 허용이 필요해요. Duosy의 \"전체 화면 알림 허용\"을 켜 주세요.';

  @override
  String get haQuiet =>
      '전화가 조용히 오도록 설정돼 있어요. \"수신 전화\"에서 팝업을 켜 주세요 (또는 긴급으로 설정).';

  @override
  String get haFloat =>
      '이 휴대폰에서는 허용하기 전까지 새 앱이 팝업을 띄울 수 없어요. \"수신 전화\"에서 \"플로팅 알림\" / \"배너\"(와 잠금 화면)를 켜면 전화가 위에 표시돼요.';

  @override
  String get haFine =>
      '전화는 이미 화면 위에 표시될 거예요. 표시되지 않았다면 Duosy 알림 설정에서 \"수신 전화\"를 확인하세요.';

  @override
  String get haTitle => '전화 팝업 허용하기';

  @override
  String get haHint => '설정 › 알림 › Duosy › 수신 전화 열기';

  @override
  String ocSemantics(String name, String status) {
    return '$name님과 통화, $status. 눌러서 통화로 돌아가기.';
  }

  @override
  String get ocTap => '눌러서 돌아가기';

  @override
  String get pwCalls => '하루 1시간 통화';

  @override
  String get pwPhotos => '사진, 메모, 낙서 무제한';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': '모든 질문 팩 — 깊은 대화, 장거리, 설레는 질문',
      'other': '모든 질문 팩 — 깊은 대화, 장거리',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => '디데이 무제한';

  @override
  String get pwMemories => '모든 추억을 영원히';

  @override
  String get pwThemes => '모든 위젯 테마와 스티커 팩';

  @override
  String get pwFreezes => '매달 연속 기록 얼리기 3개';

  @override
  String get pwH1 => '매일 서로의 목소리를 들어요';

  @override
  String get pwH2 => '사랑을 계속 전해요';

  @override
  String get pwH3 => '모든 날을 세어 봐요';

  @override
  String get pwH4 => '모든 추억을 간직해요';

  @override
  String get pwH5 => '모든 질문 팩을 열어요';

  @override
  String get pwH6 => '나만의 위젯을 만들어요';

  @override
  String pwWelcome(String name) {
    return 'Duosy Plus에 오신 걸 환영해요 ✨ — $name님도 함께예요';
  }

  @override
  String pwOne(String name) {
    return '구독 하나로 나와 $name님 모두.';
  }

  @override
  String get pwYearly => '연간';

  @override
  String get pwPerYear => '/ 년';

  @override
  String pwNote(String price) {
    return '$price / 월 · 50% 절약';
  }

  @override
  String get pwBest => '가장 알뜰해요';

  @override
  String get pwMonthly => '월간';

  @override
  String get pwPerMonth => '/ 월';

  @override
  String get pwCancel => '언제든지 해지 가능';

  @override
  String pwHave(String name, String emoji) {
    return '나와 $name님은 Duosy Plus를 쓰고 있어요 $emoji';
  }

  @override
  String get pwManage => '구독 관리';

  @override
  String get pwDemoTurnOff => '데모: Plus 끄기';

  @override
  String get pwSubscribe => '구독하기';

  @override
  String pwPriceYear(String price) {
    return '$price/년. Google Play에서 언제든지 해지할 수 있어요.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/월. Google Play에서 언제든지 해지할 수 있어요.';
  }

  @override
  String get pwRestoring => '구매 복원 중…';

  @override
  String get pwRestore => '구매 복원';

  @override
  String get pwOn => 'Plus가 켜졌어요';

  @override
  String get lkOffPin => '잠금을 끄려면 PIN을 입력하세요';

  @override
  String get lkOff => '앱 잠금을 껐어요';

  @override
  String get lkOn => '앱 잠금을 켰어요';

  @override
  String get lkNow => '현재 PIN을 입력하세요';

  @override
  String get lkChanged => 'PIN을 바꿨어요';

  @override
  String get lkTitle => '앱 잠금';

  @override
  String get lkLock => 'Duosy 잠그기';

  @override
  String get lkAsk => '이 휴대폰에서 열 때 PIN을 물어봐요';

  @override
  String get lkFinger => '지문 또는 얼굴';

  @override
  String get lkQuicker => 'PIN보다 빨라요. PIN도 계속 쓸 수 있어요';

  @override
  String get lkChange => 'PIN 바꾸기';

  @override
  String get lkAgain => '나간 뒤 다시 물어보기';

  @override
  String get lkRight => '바로';

  @override
  String get lkWidgets =>
      '위젯과 알림은 홈 화면과 잠금 화면에 계속 표시돼요. PIN을 잊으셨나요? 다시 로그인하면 잠금이 꺼져요.';

  @override
  String lkTooMany(String time) {
    return '시도 횟수가 너무 많아요. $time 후에 다시 시도하세요.';
  }

  @override
  String get lkWrong => 'PIN이 맞지 않아요';

  @override
  String get lkChoose => 'PIN 정하기';

  @override
  String get lkOnce => '한 번 더 입력하세요';

  @override
  String get lk4 => '기억하기 쉬운 숫자 4자리';

  @override
  String get lkSure => '맞는지 확인할게요';

  @override
  String get lkNoMatch => '서로 달라요. PIN을 다시 정해 주세요.';

  @override
  String get lkOpen => 'Duosy 열기';

  @override
  String get lkLocked => 'Duosy가 잠겨 있어요';

  @override
  String get lkEnter => 'PIN을 입력하세요';

  @override
  String get lkForgot => 'PIN을 잊으셨나요?';

  @override
  String get lkForgotYour => 'PIN을 잊으셨나요?';

  @override
  String get lkForgotBody =>
      '로그아웃한 다음 같은 계정으로 다시 로그인하세요. 그러면 잠금이 꺼지고, 공유한 것은 하나도 사라지지 않아요.';

  @override
  String lkTyped(String num, String total) {
    return '숫자 $total자리 중 $num자리 입력함';
  }

  @override
  String get lkUseFinger => '지문 또는 얼굴 사용';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString초',
      one: '$countString초',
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
      other: '$countString분',
      one: '$countString분',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => '1일째';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일째 $what',
      one: '일째 $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return '식물, $num단계';
  }

  @override
  String plantArtWilted(String num) {
    return '식물, $num단계, 시들었어요';
  }

  @override
  String get relToCouple => '커플로 바꿀까요?';

  @override
  String get relToFriends => '절친으로 바꿀까요?';

  @override
  String relSwitchBody(String name) {
    return '두 사람 모두에게 적용돼요: 색, 질문 팩, 앱이 두 사람을 부르는 말. $name님에게도 바뀐 게 보여요.';
  }

  @override
  String get relSwitch => '바꾸기';

  @override
  String get relNowCouple => '이제 커플이에요 💑';

  @override
  String get relNowFriends => '이제 절친이에요 👯';

  @override
  String get relTogetherSince => '사귀기 시작한 날';

  @override
  String get relFriendsSince => '친구가 된 날';

  @override
  String get relDateSaved => '날짜를 저장했어요';

  @override
  String get relAnniversary => '우리 기념일';

  @override
  String get relFriendiversary => '우리 우정 기념일';

  @override
  String get relAdded => '디데이에 추가했어요 📅';

  @override
  String get relTitle => '우리 관계';

  @override
  String relYouAnd(String name) {
    return '나와 $name님';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': '오늘부터 함께',
      'other': '오늘부터 친구',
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
      other: '함께한 지 $countString일',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '친구가 된 지 $countString일',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return '$date에 연결됨';
  }

  @override
  String get relType => '관계 종류';

  @override
  String get relCouple => '커플';

  @override
  String get relBestFriends => '절친';

  @override
  String relShared(String name) {
    return '$name님과 함께 쓰는 설정이에요. 색, 질문 팩, Duosy가 두 사람을 부르는 말이 정해져요.';
  }

  @override
  String relIsMy(String name) {
    return '$name님은 나의…';
  }

  @override
  String relNotPicked(String name) {
    return '$name님은 아직 나를 뭐라고 부를지 고르지 않았어요.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name님에게 나는: $label $emoji';
  }

  @override
  String get relNickname => '별명';

  @override
  String get relTheirNick => '짝꿍의 별명';

  @override
  String get relRemoveNick => '별명 지우기';

  @override
  String get relNickRemoved => '별명을 지웠어요';

  @override
  String get relNickSaved => '별명을 저장했어요';

  @override
  String get relSaveNick => '별명 저장';

  @override
  String get relOnlyYou => '나만 볼 수 있어요. 내 앱과 위젯에서 짝꿍 이름 대신 표시돼요.';

  @override
  String get relAddDate => '사귀기 시작한 날 추가';

  @override
  String get relRemoveDate => '날짜 지우기';

  @override
  String get relDateRemoved => '날짜를 지웠어요';

  @override
  String get relCountAnn => '우리 기념일까지 세기';

  @override
  String get relCountFr => '우리 우정 기념일까지 세기';

  @override
  String relConnectedOn(String date) {
    return '$date에 Duosy에서 연결됐어요.';
  }

  @override
  String get relConnection => '연결';

  @override
  String relUnpairQ(String name) {
    return '$name님과 연결을 끊을까요?';
  }

  @override
  String relUnpairBody(String name) {
    return '함께한 추억, 질문, 디데이, 식물은 7일 후에 삭제돼요. 그때까지는 두 사람 모두 내보내거나, 다시 서로 연결해 모두 지킬 수 있어요. $name님에게 알림이 가요.';
  }

  @override
  String get relUnpair => '연결 끊기';

  @override
  String relUnpairFrom(String name) {
    return '$name님과 연결 끊기';
  }

  @override
  String get relUnpairWhat => '함께한 추억, 질문, 디데이, 식물이 삭제돼요';

  @override
  String get ppProfile => '프로필';

  @override
  String get ppNot => '연결되지 않음';

  @override
  String get ppNotBody => '짝꿍과 연결하면 프로필을 볼 수 있어요.';

  @override
  String get ppPhoto => '프로필 사진';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji 나의 $label';
  }

  @override
  String ppCallsYou(String label) {
    return '짝꿍에게 나는: $label';
  }

  @override
  String get ppCoupleChip => '💞 커플';

  @override
  String get ppFriendsChip => '✨ 절친';

  @override
  String get ppMessage => '메시지';

  @override
  String get ppCall => '통화';

  @override
  String get ppSnap => '스냅 보내기';

  @override
  String get ppLove => '사랑 보내기';

  @override
  String ppHow(String name) {
    return '$name님의 상태';
  }

  @override
  String get ppNoMood => '오늘 기분 없음';

  @override
  String get ppNotSet => '아직 설정하지 않았어요';

  @override
  String ppSet(String when) {
    return '$when 설정함';
  }

  @override
  String get ppYouTwo => '우리 둘';

  @override
  String ppSince(String date) {
    return '$date부터';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return '$num일 연속 · 최고 $num2일';
  }

  @override
  String ppStreakYet(String num) {
    return '$num일 연속 · 지금까지 최고 기록';
  }

  @override
  String ppLast(String date) {
    return '마지막으로 만난 날 $date';
  }

  @override
  String get ppNick => '별명과 서로 부르는 호칭';

  @override
  String get ppInSettings => '우리 관계 설정에서';

  @override
  String get ppSameTime => '나와 같은 시간';

  @override
  String ppH(String num) {
    return '$num시간';
  }

  @override
  String ppMin(String num) {
    return '$num분';
  }

  @override
  String ppAhead(String span) {
    return '나보다 $span 빨라요';
  }

  @override
  String ppBehind(String span) {
    return '나보다 $span 느려요';
  }

  @override
  String ppIts(String time) {
    return '그곳은 지금 $time';
  }

  @override
  String ppStatus(String when) {
    return '상태 · $when';
  }

  @override
  String mdSee(String name) {
    return '이제 $name님이 볼 수 있어요';
  }

  @override
  String get mdTitle => '기분과 상태';

  @override
  String mdTheirs(String name, String mood) {
    return '$name님의 기분: $mood';
  }

  @override
  String get mdHow => '기분이 어떤가요?';

  @override
  String get mdStatus => '상태';

  @override
  String get mdUpTo => '무엇을 하고 있나요?';

  @override
  String get commonClear => '지우기';

  @override
  String mdShare(String name) {
    return '$name님과 공유하기';
  }

  @override
  String get alWhen => '마지막으로 언제 만났나요?';

  @override
  String alSaved(String emoji) {
    return '저장했어요 $emoji';
  }

  @override
  String alTell(String name) {
    return '마지막으로 $name님을 만난 날을 알려 주세요. 위젯이 시간을 세어 드려요.';
  }

  @override
  String alLast(String when) {
    return '마지막 만남 $when';
  }

  @override
  String alNow(String emoji) {
    return '지금 함께 있어요 $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return '매 순간을 즐기세요 $emoji';
  }

  @override
  String get alPick => '마지막으로 만난 때 고르기';

  @override
  String get alShows => '표시되는 것';

  @override
  String get alS1 => '두 사람이 저장한 추억 사진을 매일 하나씩';

  @override
  String alS2(String name) {
    return '오늘의 다정한 한마디, 또는 $name님의 최신 탭 메시지';
  }

  @override
  String get alS3 => '마지막으로 만난 지 얼마나 됐는지';

  @override
  String get wdAdd => '홈 화면에 추가';

  @override
  String get alPath => '홈 화면 길게 누르기 → 위젯 → Duosy → 언제나 함께';

  @override
  String alChip(String emoji) {
    return '$emoji 언제나 함께';
  }

  @override
  String get asNever => '마지막으로 만난 때는?';

  @override
  String asNow(String emoji) {
    return '지금 함께 $emoji';
  }

  @override
  String asHours(String num) {
    return '$num시간 전에 만났어요';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '만난 지 $countString일',
      one: '만난 지 $countString일',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title 위젯이 홈 화면에 있어요 $emoji';
  }

  @override
  String get wdTheme => '테마';

  @override
  String wdUnlock(String name) {
    return 'Plus로 $name 열기';
  }

  @override
  String get wdAd => '광고 보고 24시간 써 보기';

  @override
  String wdTrying(String name, String emoji) {
    return '24시간 동안 $name 체험 중 $emoji';
  }

  @override
  String wdUse(String name) {
    return '내 위젯에 $name 쓰기';
  }

  @override
  String wdNow(String name, String emoji) {
    return '이제 내 위젯은 $name $emoji';
  }

  @override
  String get wdHelp => '위젯 도움말';

  @override
  String wdOnYour(String name) {
    return '홈 화면의 $name';
  }

  @override
  String get wdTapSizes => '위젯을 누르면 크기를, +를 누르면 추가할 수 있어요';

  @override
  String get wdLatest => '최신 사진';

  @override
  String get wdLove => '사랑의 사진';

  @override
  String wdLatestBody(String name) {
    return '$name님의 최신 사진, 메모, 낙서';
  }

  @override
  String get wdCountdown => '디데이';

  @override
  String get wdCountBody => '함께할 날까지 남은 날';

  @override
  String get wdStreakPlant => '연속 기록 식물';

  @override
  String get wdLovePlant => '사랑의 식물';

  @override
  String get wdPlantBody => '함께 키우는 식물과 연속 기록';

  @override
  String get wdAlwaysBody => '추억, 다정한 한마디, 떨어져 있는 시간';

  @override
  String get wdAdded => '추가됨';

  @override
  String wdSizes(String num) {
    return '크기 $num가지';
  }

  @override
  String wdIsAdded(String title) {
    return '$title 추가됨';
  }

  @override
  String wdAddNamed(String title) {
    return '$title 추가';
  }

  @override
  String wdWaiting(String name) {
    return '$name님의 첫 사진을 기다리는 중';
  }

  @override
  String get wdAddDate => '날짜 추가';

  @override
  String get wdToday => '오늘!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '일 후 $title',
      one: '일 후 $title',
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
      other: '일',
      one: '일',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 1일째';

  @override
  String get wdThinking => '네가 생각나 💭';

  @override
  String get wdNextUp => '🎉 다음 일정';

  @override
  String get wdNextDate => '💕 다음 데이트';

  @override
  String get wdOurStreak => '🌱 우리 연속 기록 식물';

  @override
  String get wdOurLove => '🌱 우리 사랑의 식물';

  @override
  String get wdStartStreak => '오늘 연속 기록을 시작하세요 🌱';

  @override
  String get wdNeeds => '사랑이 필요해요 💧';

  @override
  String get wdAtSize => '이 크기로 추가했어요. 크기를 바꾸려면 홈 화면에서 길게 누르세요.';

  @override
  String wdAddedSize(String size) {
    return '$size 추가했어요. 길게 누르고 가장자리를 끌어 주세요.';
  }

  @override
  String get wdAnother => '하나 더 추가';

  @override
  String get wdHow => '추가하는 방법';

  @override
  String wdDrop(String title) {
    return '\"$title\" 위젯을 원하는 자리에';
  }

  @override
  String get wdSetMet => '마지막으로 만난 때 설정';

  @override
  String get ugTime => '업데이트할 시간이에요';

  @override
  String get ugBody =>
      '이 버전의 Duosy는 너무 오래되어 짝꿍과 맞출 수 없어요. 계속하려면 업데이트하세요. 공유한 모든 것은 안전해요.';

  @override
  String get ugUpdate => 'Duosy 업데이트';

  @override
  String get uiLoading => '불러오는 중';

  @override
  String get uiOffline => '인터넷 없음 · 보낸 것은 다시 연결되면 전송돼요';

  @override
  String get uiOnline => '다시 온라인이에요';

  @override
  String get uiHide => '숨기기';

  @override
  String get uiNotNow => '나중에';

  @override
  String uiOf(String num, String total) {
    return '$total개 중 $num개 완료';
  }

  @override
  String get wdOnHomeShort => '홈 화면에 있음';

  @override
  String get appTagline => '커플과 절친을 위한 앱';

  @override
  String get ntPerson => '짝꿍';

  @override
  String ntCallWith(String name) {
    return '$name님과 통화';
  }

  @override
  String get ntMissedCall => '부재중 전화';

  @override
  String get ntCallBack => '전화 걸기';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $countString개',
      one: '새 메시지 $countString개',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => '비밀 팬 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name님이 메모를 보냈어요',
      'doodle': '$name님이 낙서를 보냈어요',
      'location': '$name님이 지금 있는 곳을 보냈어요',
      'other': '$name님이 사진을 보냈어요',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '비밀 팬이 메모를 보냈어요 🕵️',
      'doodle': '비밀 팬이 낙서를 보냈어요 🕵️',
      'location': '비밀 팬이 지금 있는 곳을 보냈어요 🕵️',
      'other': '비밀 팬이 사진을 보냈어요 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => '지금 홈 화면에 있어요';

  @override
  String get ntTapOneBack => '눌러서 나도 보내기';

  @override
  String get ntTapBack => '나도 눌러서 마음을 전해요.';

  @override
  String get ntRevealed => '답이 공개됐어요! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return '\"$question\"에 $name님은 뭐라고 했을까요?';
  }

  @override
  String get ntMissRevealed => '보고 싶어 지수 공개 🥺';

  @override
  String ntMissHow(String name) {
    return '$name님이 얼마나 보고 싶나요?';
  }

  @override
  String get ntMissWho => '누가 더 보고 싶어 하는지 보세요';

  @override
  String ntMissAnswered(String name) {
    return '$name님은 이미 답했어요. 답하면 볼 수 있어요 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return '$name님의 새로운 이유 $emoji';
  }

  @override
  String get ntReasonReady => '오늘의 이유가 도착했어요. 눌러서 읽어 보세요.';

  @override
  String ntLetter(String name, String emoji) {
    return '$name님의 편지가 방금 열렸어요 $emoji';
  }

  @override
  String get ntRead => '눌러서 읽기';

  @override
  String ntSurprise(String name) {
    return '$name님이 서프라이즈를 보냈어요 🎁';
  }

  @override
  String get ntUnwrap => '눌러서 풀어 보기';

  @override
  String ntGoodnight(String name) {
    return '$name님이 잘 자라고 인사했어요 🌙';
  }

  @override
  String get ntSweet => '두 사람 모두 좋은 꿈 꿔요 💫';

  @override
  String get ntSayBack => '잘 자라고 답하기';

  @override
  String ntGuessed(String name) {
    return '$name님이 모두 맞혀 봤어요 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name님이 게임을 보냈어요. 내 차례!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name님이 마쳤어요. 내 차례!';
  }

  @override
  String ntGameScore(String num, String total) {
    return '짝꿍의 점수는 $num/$total. 결과 보기';
  }

  @override
  String get ntGameHow => '짝꿍을 얼마나 알고 있나요?';

  @override
  String ntBegan(String time) {
    return '$time에 시작했어요';
  }

  @override
  String get ntOnline => '온라인';

  @override
  String get ntInPerson => '직접 만나서';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '놀 시간이에요!',
      'romantic': '데이트할 시간이에요!',
      'meetup': '만날 시간이에요!',
      'trip': '여행 갈 시간이에요!',
      'call': '통화할 시간이에요!',
      'birthday': '오늘은 생일이에요!',
      'anniversary': '오늘은 기념일이에요!',
      'other': '시간이 됐어요!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '오늘 만나서 놀아요!',
      'romantic': '오늘 데이트가 있어요!',
      'meetup': '오늘 만나는 날이에요!',
      'trip': '오늘 여행이 시작돼요!',
      'call': '오늘 통화하는 날이에요!',
      'birthday': '오늘은 생일이에요!',
      'anniversary': '오늘은 기념일이에요!',
      'other': '바로 오늘이에요!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get adSponsored => '스폰서 광고';

  @override
  String adRewardCountdown(String seconds) {
    return '테스트 광고 — $seconds초 후 보상을 받을 수 있어요';
  }

  @override
  String get adSkipNoReward => '건너뛰기 (보상 없음)';

  @override
  String get pwDemoNoCharge => '데모 모드: 실제로 결제되지 않아요.';

  @override
  String get pwDemoNothingRestore => '데모 모드에는 복원할 구매 내역이 없어요';

  @override
  String get widgetHelpSamsungBattery => '설정 → 앱 → Duosy → 배터리 → 제한 없음';

  @override
  String get widgetHelpXiaomiAutostart => '설정 → 앱 → 앱 관리 → Duosy → 자동 시작: 켜기';

  @override
  String get widgetHelpXiaomiBattery => '배터리 절약 → 제한 없음';

  @override
  String get widgetHelpOppoBattery => '설정 → 배터리 → Duosy → 백그라운드 활동 허용';

  @override
  String get widgetHelpOppoAutostart => '설정 → 앱 → Duosy → 자동 실행: 켜기';

  @override
  String get widgetHelpVivoBattery => '설정 → 배터리 → 백그라운드 전력 소비 → Duosy: 허용';

  @override
  String get widgetHelpVivoAutostart => 'i Manager → 앱 관리자 → 자동 시작 → Duosy: 켜기';

  @override
  String get widgetHelpPixelBattery => '설정 → 앱 → Duosy → 앱 배터리 사용량 → 제한 없음';

  @override
  String get startupTitle => '다시 시도해 볼까요?';

  @override
  String get startupErrorBody => 'Duosy를 시작하지 못했어요. 다시 시도해 주세요.';

  @override
  String get startupTimeoutBody => 'Duosy를 시작하는 데 평소보다 오래 걸리고 있어요. 다시 시도해 주세요.';

  @override
  String get diagTitle => '위젯 상태';

  @override
  String get diagIntro => '홈 화면 위젯의 업데이트가 지연되는 원인을 확인하세요.';

  @override
  String get diagLastUpdate => '마지막 위젯 데이터 업데이트';

  @override
  String get diagNever => '아직 업데이트 기록이 없어요';

  @override
  String get diagSyncHint => '이 휴대폰에 저장된 시간이에요. 홈 화면에는 나중에 반영될 수 있어요.';

  @override
  String get diagPending => '전송 대기';

  @override
  String get diagQueueHint => '저장된 항목은 인터넷 연결을 기다려요. 실패한 채팅 메시지는 채팅에서 다시 보내세요.';

  @override
  String get diagNotifications => '알림 권한';

  @override
  String get diagAllowed => '허용됨';

  @override
  String get diagBlocked => '차단됨';

  @override
  String get diagUnknown => '확인할 수 없어요';

  @override
  String get diagBattery => '백그라운드 활동';

  @override
  String get diagBatteryRestricted => '백그라운드 사용이 제한됨';

  @override
  String get diagBatterySaver => '절전 모드가 켜져 있음';

  @override
  String get diagBatteryExempt => '배터리 최적화에서 제외됨';

  @override
  String get diagBatteryOptimized => '배터리 최적화가 활성화됨';

  @override
  String get diagBatteryHint => '휴대폰별 배터리 또는 자동 시작 설정으로 업데이트가 지연될 수 있어요.';

  @override
  String get diagRefresh => '다시 확인';

  @override
  String get diagChecking => '확인 중…';

  @override
  String get diagSettingsFailed => '설정을 열 수 없어요. 휴대폰별 도움말을 확인하세요.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending개 대기 · $failed개 실패';
  }

  @override
  String get metricsTitle => '사용 현황 및 성능';

  @override
  String get metricsBody =>
      '페어링, 위젯 설정, 속도를 Firebase로 선택적으로 측정해요. 앱 인스턴스 ID를 사용하며 메시지, 사진, 이름, 초대 코드는 보내지 않아요. 기본값은 꺼짐이며 언제든 바꿀 수 있어요.';

  @override
  String get metricsSaveFailed => '선택을 저장할 수 없어요. 다시 시도하세요.';

  @override
  String get previewTitle => '알림 미리보기';

  @override
  String get previewHint =>
      '이 휴대폰의 잠금 및 잠금 해제 상태에 모두 적용돼요. 비공개 모드에서는 사진과 채팅 헤드를 숨겨요. Android가 더 많이 숨길 수도 있어요. 위젯과 알람 화면은 별도예요.';

  @override
  String get previewFull => '전체 내용';

  @override
  String get previewFullHint => '보낸 사람, 메시지 내용, 사진을 표시해요.';

  @override
  String get previewName => '이름만';

  @override
  String get previewNameHint => '이름과 일반 안내를 표시해요. 보낸 사람을 알 수 없으면 Duosy로 표시해요.';

  @override
  String get previewGeneric => '일반 안내';

  @override
  String get previewGenericHint => '이름, 개인 내용, 사진 없이 Duosy와 일반 안내만 표시해요.';

  @override
  String get previewSaving => '저장 중…';

  @override
  String get previewSaveFailed => '저장할 수 없어요. 인터넷 연결 후 다시 시도하세요.';

  @override
  String get ntPrivatePreview => 'Duosy를 열어 알림을 확인하세요.';

  @override
  String get libraryTitle => '채팅 검색';

  @override
  String get libraryRefresh => '새로고침';

  @override
  String get librarySearch => '메시지와 설명 검색';

  @override
  String get libraryAll => '전체';

  @override
  String get libraryStarred => '별표';

  @override
  String get libraryText => '텍스트';

  @override
  String get libraryPhotos => '사진';

  @override
  String get libraryVoice => '음성';

  @override
  String get libraryPrivateHint =>
      '별표는 내 계정에 비공개로 동기화됩니다. 사라지는 메시지를 보관하지는 않습니다.';

  @override
  String get libraryHint => '이 기기에서 검색합니다. 더 이전 내용을 찾으려면 이전 메시지를 불러오세요.';

  @override
  String get libraryError => '메시지를 불러오지 못했습니다. 새로고침해 주세요.';

  @override
  String get libraryStarEmpty => '사용 가능한 별표 메시지가 없습니다.';

  @override
  String get libraryEmpty => '불러온 기록에 일치하는 메시지가 없습니다.';

  @override
  String get libraryOffline => '캐시된 기록입니다. 최신 결과를 보려면 연결 후 새로고침하세요.';

  @override
  String get libraryStop => '중지';

  @override
  String get libraryOlder => '이전 메시지 검색';

  @override
  String get librarySearching => '이전 메시지 검색 중…';

  @override
  String get libraryUnstar => '별표 해제';

  @override
  String get libraryStar => '비공개 별표 추가';

  @override
  String get libraryStarFailed => '별표를 변경하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get libraryUnavailable => '이 메시지 또는 채팅은 더 이상 사용할 수 없습니다.';
}
