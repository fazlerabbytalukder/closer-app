// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get navHome => 'ホーム';

  @override
  String get navTogether => 'ふたり';

  @override
  String get navSend => '送る';

  @override
  String get navSendHint => '相手のウィジェットに送る';

  @override
  String get navMemories => '思い出';

  @override
  String get navMe => 'マイページ';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => '問題が発生しました。もう一度お試しください。';

  @override
  String get commonOn => 'オン';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日',
      one: '$countString日',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => '相手';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'この手紙を破棄しますか？',
      'surprise': 'このサプライズを破棄しますか？',
      'changes': '変更を破棄しますか？',
      'question': 'この質問を破棄しますか？',
      'other': '破棄しますか？',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'ここに書いた内容は失われます。';

  @override
  String get discardOk => '破棄';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': '彼女',
      'boyfriend': '彼氏',
      'partner': 'パートナー',
      'wife': '妻',
      'husband': '夫',
      'fiance': '婚約者',
      'best_friend': '親友',
      'bff': 'BFF',
      'bestie': 'ベスティ',
      'sibling': 'きょうだい',
      'other': 'パートナー',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'つながっていません';

  @override
  String meIsYour(String name, String label) {
    return '$nameはあなたの$label';
  }

  @override
  String meCoupleWith(String name) {
    return '$nameとカップル';
  }

  @override
  String meFriendsWith(String name) {
    return '$nameと親友';
  }

  @override
  String get meSinceToday => '今日から';

  @override
  String meSinceDate(String date) {
    return '$dateから';
  }

  @override
  String get meSetMood => '気分を設定';

  @override
  String meAddStatus(String name) {
    return '$nameに見せるステータスを追加';
  }

  @override
  String get meWidgets => 'ウィジェット';

  @override
  String get meWidgetsThemes => 'ウィジェットとテーマ';

  @override
  String get widgetHelpTitle => 'ウィジェットが更新されない？';

  @override
  String get settingsTitle => '設定';

  @override
  String mePartnerProfile(String name) {
    return '$nameのプロフィール';
  }

  @override
  String get settingsRelationship => 'ふたりの関係';

  @override
  String get meInsights => 'ふたりの記録';

  @override
  String get meNotificationsAppearance => '通知と外観';

  @override
  String get privacyTitle => 'プライバシーとデータ';

  @override
  String get helpTitle => 'ヘルプとフィードバック';

  @override
  String get signOut => 'ログアウト';

  @override
  String get meDemoMode => 'デモモード（この端末のみ）';

  @override
  String get meEditProfile => 'プロフィールを編集';

  @override
  String get mePlusActive => 'Duosy Plus 利用中';

  @override
  String get mePlusGet => 'Duosy Plus にする';

  @override
  String mePlusShared(String name) {
    return '$nameと共有中';
  }

  @override
  String get mePlusPitch => '送信し放題、全パック、すべての思い出をふたりで';

  @override
  String get settingsRelationshipRow => '関係の種類、呼び方、記念日';

  @override
  String get settingsCouple => 'カップル';

  @override
  String get settingsBestFriends => '親友';

  @override
  String get settingsNicknameFriends => 'ニックネーム、友達になった日';

  @override
  String get settingsNicknameCouple => 'ニックネーム、付き合った日';

  @override
  String get settingsNotifications => '通知';

  @override
  String get settingsTaps => '「想ってるよ」のタップ';

  @override
  String get settingsDailyQuestion => '今日の質問';

  @override
  String get settingsChat => 'チャットとおやすみ';

  @override
  String get settingsReminders => '植物とカレンダーのリマインダー';

  @override
  String get settingsPhotos => '写真・メモ・落書き';

  @override
  String get settingsPhotosHint => 'いつもウィジェットに届きます。音は Android の設定で変更できます。';

  @override
  String get settingsAlwaysOn => '常にオン';

  @override
  String get settingsQuietHours => 'おやすみ時間';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from〜$to · ウィジェットは静かに更新されます';
  }

  @override
  String get settingsQuietOff => '夜は通知を止める';

  @override
  String get settingsFrom => '開始';

  @override
  String get settingsTo => '終了';

  @override
  String get settingsQuietStartSame => '終了と違う開始時刻を選んでください';

  @override
  String get settingsQuietEndSame => '開始と違う終了時刻を選んでください';

  @override
  String get settingsAllowNotifications => '通知を許可';

  @override
  String get settingsAndroidPermission => 'Android の権限';

  @override
  String get settingsNotificationsOn => '通知はオンです';

  @override
  String get settingsNotificationsOff => '通知はオフです。いつでもここでオンにできます。';

  @override
  String get settingsTurnOnAllow => 'Duosy の「通知を許可」をオンにしてください';

  @override
  String get settingsEnableInAndroid => 'Android の設定で通知をオンにしてください';

  @override
  String get settingsCallPopup => '着信のポップアップ';

  @override
  String get settingsCallPopupHint => '着信を画面の一番上に表示します';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSheetHint => 'この端末の Duosy の言語です。相手の言語は変わりません。';

  @override
  String get settingsLanguagePhone => '端末と同じ';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsThemeSystem => 'システム';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsTextSize => '文字の大きさは Android のフォントサイズ設定に従います。';

  @override
  String get signOutTitle => 'ログアウトしますか？';

  @override
  String get signOutBody => 'もう一度ログインするまで、ウィジェットには「Duosy を開いてつながる」と表示されます。';

  @override
  String get deleteTitle => 'アカウントを削除しますか？';

  @override
  String get deleteBody => 'プロフィール、送ったものすべて、ペアが完全に削除されます。元に戻すことはできません。';

  @override
  String get deleteOk => '完全に削除';

  @override
  String get deleteProgress => 'アカウントを削除しています… 数分かかることがあります。';

  @override
  String get exportBusy => 'まだ書き出し中です。準備ができたら開きます。';

  @override
  String get exportStarted => '書き出しています… 数分かかることがあります。準備ができたら開きます。';

  @override
  String get exportEmpty => '書き出すものはまだありません';

  @override
  String get exportShareText => 'Duosy の思い出の書き出し';

  @override
  String get privacyOnPhone => 'この端末';

  @override
  String get privacyAppLock => 'アプリロック';

  @override
  String get privacyAppLockHint => 'Duosy を開くときに PIN を求めます';

  @override
  String get privacyYourMemories => 'あなたの思い出';

  @override
  String get privacyExport => '思い出を書き出す';

  @override
  String get privacyExportHint => '写真と JSON ファイル';

  @override
  String privacyUnpair(String name) {
    return '$nameとのペアを解除';
  }

  @override
  String get privacyUnpairHint => '共有した思い出は7日後に削除されます';

  @override
  String privacyUnpairTitle(String name) {
    return '$nameとのペアを解除しますか？';
  }

  @override
  String privacyUnpairBody(String name) {
    return '共有した思い出、質問、カウントダウン、植物は7日後に削除されます。それまでは、ふたりとも書き出すことも、もう一度ペアになってすべて残すこともできます。$nameに通知されます。';
  }

  @override
  String get privacyUnpairOk => 'ペアを解除';

  @override
  String get privacyAccount => 'アカウント';

  @override
  String get privacyDelete => 'アカウントを削除';

  @override
  String get privacyDeleteHint => '送ったものも含めて完全に削除します';

  @override
  String get privacyLegal => '規約など';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get privacyTerms => '利用規約';

  @override
  String get privacyByDesign => '最初からプライベート';

  @override
  String privacyPromise(String name) {
    return '公開プロフィールも、検索も、知らない人もなし。共有したものを見られるのは、あなたと$nameだけ。写真の位置情報は削除されます。データは通信中も保存中も暗号化されます（エンドツーエンドではありません）。';
  }

  @override
  String get privacyNoStrangers => '知らない人はいない';

  @override
  String get privacyNoLocation => '写真の位置情報なし';

  @override
  String get privacyEncrypted => '暗号化';

  @override
  String get helpCommon => 'よくある質問';

  @override
  String get helpFastQ => '写真はどのくらいで届きますか？';

  @override
  String get helpFastA =>
      'たいてい数秒以内です。バッテリー節約のため、裏側の動作を遅らせる端末もあります。「ウィジェットが更新されない？」をご覧ください。';

  @override
  String get helpPlusQ => 'Duosy Plus は共有できますか？';

  @override
  String get helpPlusA => 'はい。ひとつの購読でふたりとも使えます。ペアを解除した場合、Plus は購入した人に残ります。';

  @override
  String get helpConnectQ => 'どうやってつながりますか？';

  @override
  String get helpConnectA =>
      'どちらかが「相手を招待」をタップして、6文字のコード（またはリンク）を送ります。もう一人は「コードを持っている」をタップして入力します。コードが承認されるとすぐにつながります。カップルか親友かは招待した人が選びます。関係の種類は、あとから「設定 → ふたりの関係」で変更できます。';

  @override
  String get helpStreakQ => '連続記録には何が数えられますか？';

  @override
  String get helpStreakA => '何かを送る、ハートをタップする、今日の質問に答える。ふたりとも何かをした日が1日に数えられます。';

  @override
  String get helpChangeQ => '相手を変えられますか？';

  @override
  String get helpChangeA => '「プライバシーとデータ」でペアを解除してから、新しい人を招待してください。';

  @override
  String get helpTouch => 'お問い合わせ';

  @override
  String get helpReport => '問題を報告';

  @override
  String get helpReportHint => '何が起きたか教えてください';

  @override
  String get helpRate => 'Duosy を評価';

  @override
  String get helpRateHint => '成長の大きな力になります';

  @override
  String get helpHeroTitle => 'お困りですか？';

  @override
  String get helpHeroBody => '下のよくある質問をご覧いただくか、メッセージをお送りください。すべて読んでいます。';

  @override
  String get widgetHelpRefresh => '今すぐウィジェットを更新';

  @override
  String get widgetHelpRefreshed => 'ウィジェットを更新しました';

  @override
  String get widgetHelpStuck =>
      'まだ直りませんか？ウィジェットを一度外して追加し直すか、端末を再起動してください。Duosy を開くとウィジェットは必ず更新されます。';

  @override
  String get widgetHelpNote =>
      'バッテリー節約のために裏側のアプリを止める端末があり、ウィジェットが遅れることがあります。ほとんどの端末は次の手順で直ります：';

  @override
  String get chatHeads => 'チャットヘッド';

  @override
  String get chatHeadsOff => 'Messenger のように、メッセージが他のアプリの上に浮かびます';

  @override
  String get chatHeadsOn => 'メッセージが他のアプリの上に浮かびます · タップしてチャット';

  @override
  String get chatHeadsBlocked => 'Duosy のバブルがオフです ·「許可」をタップ';

  @override
  String get chatHeadsAllow => '許可';

  @override
  String get bubbleNotPaired => 'まず Duosy を開いて相手とつながりましょう 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      '設定 → バッテリー → バックグラウンドでの使用を制限 →「スリープ状態のアプリ」から Duosy を外す';

  @override
  String get widgetHelpXiaomiLock => '最近使ったアプリで Duosy を長押し → ロック';

  @override
  String get widgetHelpHuaweiManual =>
      '設定 → バッテリー → アプリ起動 → Duosy → 手動で管理、3つともオン';

  @override
  String get widgetHelpPixel => 'Google Pixel とその他';

  @override
  String get homeFindWidgets => 'ウィジェットは「マイページ」にあります';

  @override
  String homeLatestFrom(String name) {
    return '$nameからの最新';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '送信待ち$countString件 · オンラインに戻ると送られます';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': '写真を送れませんでした',
      'note': 'メモを送れませんでした',
      'doodle': '落書きを送れませんでした',
      'voice_message': 'ボイスメッセージを送れませんでした',
      'heart_tap': 'ハートを送れませんでした',
      'letter': '手紙を送れませんでした',
      'surprise': 'サプライズを送れませんでした',
      'answer': '答えを送れませんでした',
      'snap': 'スナップを送れませんでした',
      'tap': 'タップを送れませんでした',
      'other': 'メッセージを送れませんでした',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString件を送れませんでした';
  }

  @override
  String get homeMorning => 'おはよう';

  @override
  String get homeHey => 'こんにちは';

  @override
  String get homeEvening => 'こんばんは';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting、$name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$nameの気分：$mood';
  }

  @override
  String homeReady(String name) {
    return '$nameといい一日を過ごしましょう';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': '幸せ',
      'Loved': '愛されてる',
      'Sleepy': '眠い',
      'Sick': '体調不良',
      'Stressed': 'ストレス',
      'Excited': 'わくわく',
      'Sad': '悲しい',
      'Busy': '忙しい',
      'Calm': '穏やか',
      'Hungry': 'お腹すいた',
      'Cold': '寒い',
      'Tired': '疲れた',
      'other': '幸せ',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => '連続記録';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日',
      one: '日',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => '植物';

  @override
  String get homePlantWilted => '元気がありません';

  @override
  String get homePlantOf => '/ 8段階';

  @override
  String get homeCountdown => 'カウントダウン';

  @override
  String get homeNextUp => '次の予定';

  @override
  String get homeNextDate => '次のデート';

  @override
  String get homeToday => '今日';

  @override
  String get homeAddOne => '追加する';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと（日）',
      one: 'あと（日）',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'あなたと$name';
  }

  @override
  String get homeSendPhoto => '写真を送る';

  @override
  String homeSendPhotoHint(String name) {
    return '$nameのホーム画面に届きます';
  }

  @override
  String get homeAnswerToday => '今日の質問に答える';

  @override
  String get homeNewQuestion => '毎朝、新しい質問が届きます';

  @override
  String get homeSendTap => 'ハートを送る';

  @override
  String get homeSendTapHint => '「想ってるよ」をやさしい振動で';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$nameに伝わります $emoji';
  }

  @override
  String get homeProgress => '今日の進み具合';

  @override
  String get homeAllDone => '全部できました 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '残り$countStringつ';
  }

  @override
  String homeNext(String title) {
    return '次：$title';
  }

  @override
  String get homeRituals => '今日のふたりの習慣';

  @override
  String get homeWidgetNudge => 'Duosy のウィジェットをホーム画面に置いて、見逃しをなくしましょう';

  @override
  String homeWaitingPhoto(String name) {
    return '$nameの最初の写真を待っています';
  }

  @override
  String get homeSendFirst => '先に送ってみませんか？';

  @override
  String get homeSecret => '秘密のファン';

  @override
  String homeLatestSpoken(String name, String caption) {
    return '$nameからの最新。$caption。開いて返信';
  }

  @override
  String get homeReply => '返信';

  @override
  String homeTapSent(String label, String emoji) {
    return '「$label」を送りました $emoji';
  }

  @override
  String get homeHeartTap => 'ハートタップ';

  @override
  String get homeLoveTap => 'ラブタップ';

  @override
  String homeThinkingOf(String name) {
    return '$nameのこと、考えてる？';
  }

  @override
  String get homeTapHint => 'ハートをタップするか、ひとこと送りましょう';

  @override
  String homeTapSpoken(String name) {
    return '$nameに「想ってるよ」を送る';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'ハート',
      'thinking': '想ってるよ',
      'miss': '会いたい',
      'hug': 'ハグ',
      'kiss': 'キス',
      'proud': '誇りに思う',
      'love': '大好き',
      'other': 'ハート',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$nameはあなたのことばかり考えています',
      'miss': '$nameがあなたにとても会いたがっています',
      'hug': '$nameからぎゅっとハグが届きました',
      'kiss': '$nameからキスが届きました',
      'proud': '$nameはあなたを誇りに思っています',
      'love': '$nameはあなたが大好きです',
      'other': '$nameがあなたを想っています',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'ふたりとも答えました。タップして見る 👀';

  @override
  String homeWaitingFor(String name) {
    return '$nameを待っています…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$nameが答えました。あなたの番です！';
  }

  @override
  String homeUnlockAnswer(String name) {
    return '答えると$nameの答えが見られます';
  }

  @override
  String get homeQuestionOfDay => '今日の質問';

  @override
  String get homeChat => 'チャット';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'チャット、未読$countString件';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$nameがおやすみを言いました 💤';
  }

  @override
  String get homeGoodnight => 'おやすみの習慣';

  @override
  String get homeGoodnightHint => '今日いちばんの瞬間を伝えましょう';

  @override
  String homeLetterOpened(String name) {
    return '$nameからの手紙が開きました';
  }

  @override
  String homeSurprise(String name) {
    return '$nameからサプライズが届きました';
  }

  @override
  String homeReason(String name) {
    return '$nameからの今日の理由が届きました';
  }

  @override
  String get homeTapOpen => 'タップして開く';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'タップして開く · あと$countString件';
  }

  @override
  String get homeOnThisDay => 'あの日の今日';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString年前',
      one: '$countString年前',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'たった今';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString分前';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString時間前';
  }

  @override
  String get agoYesterday => '昨日';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString日前';
  }

  @override
  String get popupShow => '予定を画面に表示';

  @override
  String get popupShowHint => '時間になると、ロック画面でも予定が自動で開きます。タップして許可してください。';

  @override
  String get popupAlarms => 'アラームを許可';

  @override
  String get popupAlarmsHint => 'この端末で予定が時間どおりに開いて鳴ります。タップして許可してください。';

  @override
  String get popupLater => 'あとからカレンダーでオンにできます';

  @override
  String get popupAlarmTitle => '鳴ったらアラームを画面に表示';

  @override
  String get popupMissTitle => '見逃さない';

  @override
  String get popupAlarmBody => '端末がロック中でも画面に開くので、止めたり、あとでもう一度鳴らしたりできます。';

  @override
  String get popupMissBody => '時間になると、他のアプリの上やロック中でも、Duosy が画面に開きます。音は鳴りません。';

  @override
  String get popupOverlayStep =>
      '次に端末の設定が開きます。Duosy を見つけて「他のアプリの上に重ねて表示」をオンにし、戻ってきてください。';

  @override
  String get popupExactTitle => '時間どおりに';

  @override
  String get popupExactBody =>
      '予定が1分のずれもなく開いて鳴ります。次に端末の設定が開くので、Duosy の「アラームとリマインダーの設定を許可」をオンにして、戻ってきてください。';

  @override
  String get popupOpenSettings => '設定を開く';

  @override
  String get popupNoSettings => '設定を開けませんでした。ご自身で設定を開き、アプリの中から Duosy を探してください。';

  @override
  String get introBadge => 'カップルと親友のウィジェット';

  @override
  String get introHomeTitle => '相手のホーム画面に直接';

  @override
  String get introHomeBody => '写真、メモ、落書きが、相手のウィジェットにそのまま届きます。';

  @override
  String get introTwoTitle => 'カップルと親友のために';

  @override
  String get introTwoBody => 'カウントダウン、連続記録、ふたりの植物、毎日の質問。ふたりのためのアプリです。';

  @override
  String get introPrivateTitle => 'ふたりだけの空間';

  @override
  String get introPrivateBody => '知らない人も、公開プロフィールもなし。あなたと相手だけ。';

  @override
  String get introSkip => 'スキップ';

  @override
  String get introStart => 'はじめる';

  @override
  String get introNext => '次へ';

  @override
  String get introNewNote => '新しいメモ';

  @override
  String get introThinking => '想ってるよ';

  @override
  String get introSent => '送信済み';

  @override
  String get introCountdown => 'カウントダウン';

  @override
  String get introDaysToGo => 'あと（日）';

  @override
  String get introStreak => '連続記録';

  @override
  String get introDaysRow => '日連続';

  @override
  String get introPlant => 'ふたりの植物';

  @override
  String get introWatered => '今日\n水やり済み';

  @override
  String get introQuestion => '今日の質問';

  @override
  String get introQuestionSample => '今日、笑顔になったことは？';

  @override
  String get emailTypeFirst => '先にメールアドレスを入力してから「パスワードをお忘れですか？」をタップしてください';

  @override
  String get emailResetSent => 'そのメールのアカウントがあれば、リンクをお送りしました。迷惑メールもご確認ください。';

  @override
  String get commonBack => '戻る';

  @override
  String get emailCreateTitle => 'アカウントを作成';

  @override
  String get emailSignInTitle => 'メールでログイン';

  @override
  String get emailCreateHint => '確認用のリンクをメールでお送りします。すぐに始められます。';

  @override
  String get emailSignInHint => '以前 Google を使いましたか？戻って「Google で続ける」をタップしてください。';

  @override
  String get emailEmail => 'メールアドレス';

  @override
  String get emailPassword => 'パスワード';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString文字以上';
  }

  @override
  String get emailShow => '表示';

  @override
  String get emailHide => '隠す';

  @override
  String get emailCreate => 'アカウントを作成';

  @override
  String get emailSignIn => 'ログイン';

  @override
  String get emailBusy => 'アカウントを準備しています。1分ほどかかることがあります。';

  @override
  String get emailHave => 'アカウントをお持ちですか？ログイン';

  @override
  String get emailNew => 'はじめてですか？アカウントを作成';

  @override
  String get emailForgot => 'パスワードをお忘れですか？';

  @override
  String get welcomeAddGoogle => 'Google アカウントを追加';

  @override
  String get welcomeAddGoogleBody =>
      'この端末にはまだ Google アカウントがありません。端末の設定で追加してから、戻って「Google で続ける」をタップしてください。';

  @override
  String get welcomeAddAccount => 'アカウントを追加';

  @override
  String get welcomeOpenSettings => '設定 › アカウント › アカウントを追加 › Google を開いてください';

  @override
  String get welcomeTitle => '大切な人が、\nあなたの\nホーム画面に';

  @override
  String get welcomeBody => '写真、メモ、落書きが数秒で相手のウィジェットに届きます。カップルと親友のためのアプリ。';

  @override
  String get welcomeGoogle => 'Google で続ける';

  @override
  String get welcomeDemo => 'デモモード：アカウントはこの端末だけに残り、仮の相手が参加します。';

  @override
  String get welcomeAgree => '続行すると ';

  @override
  String get welcomeTerms => '利用規約';

  @override
  String get welcomeAnd => ' と ';

  @override
  String get welcomePrivacy => 'プライバシーポリシー';

  @override
  String get welcomeAge => 'に同意したことになります。18歳以上限定。';

  @override
  String get welcomeEmail => 'メールでログイン・登録';

  @override
  String get welcomeMissYou => '会いたいな！';

  @override
  String get profileName => 'あなたの名前';

  @override
  String get profileHint => '例：ゆい';

  @override
  String get profileSave => '保存';

  @override
  String get profileTitle => '相手になんて呼ばれたい？';

  @override
  String get profileShows => '相手のウィジェットに表示されます。';

  @override
  String get profileContinue => '続ける';

  @override
  String get profileDelete => 'アカウントを削除';

  @override
  String get profilePhoto => '写真を変更';

  @override
  String get profileTapPhoto => '写真をタップして変更';

  @override
  String get profileAge => '18歳以上であることを確認します';

  @override
  String connectedTitle(String name) {
    return '$nameとつながりました！';
  }

  @override
  String get connectedBody => 'Duosy のウィジェットを追加すると、相手の写真がホーム画面に直接届きます。';

  @override
  String get connectedSetUp => 'ウィジェットを設定';

  @override
  String askNotifyTitle(String name) {
    return '$nameがあなたを想った時にわかる';
  }

  @override
  String askNotifyBody(String name) {
    return '通知するのは$nameからのことだけ：新しい写真、ハート、答えの公開、ふたりの植物。いつでも細かく変えられます。';
  }

  @override
  String get askNotifyOn => '通知をオンにする';

  @override
  String get commonNotNow => '今はしない';

  @override
  String get askNotifySample => '新しい写真 📸';

  @override
  String get pairWho => '誰とつながりますか？';

  @override
  String get pairWhoHint => 'Duosy はふたり専用です。あとから変更できます。';

  @override
  String get pairPartner => 'パートナー';

  @override
  String get pairPartnerHint => 'カップルモード：愛のメモ、ちょっと大人の質問、記念日';

  @override
  String get pairFriend => '親友';

  @override
  String get pairFriendHint => '親友モード：ふたりだけのネタ、親友の質問、旅行';

  @override
  String pairSaveMemories(String name) {
    return '$nameとの思い出を残しましょう';
  }

  @override
  String pairDeletedAfter(String date) {
    return '$dateを過ぎると削除されます。それまでに写真と答えを書き出してください。';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return '$dateを過ぎると削除されます。それまでに写真と答えを書き出すか、もう一度$nameとペアになってすべて取り戻してください。';
  }

  @override
  String get pairExport => '思い出を書き出す';

  @override
  String get pairTheyAre => '相手は私の…（任意）';

  @override
  String get pairHow => 'どちらかが招待コードを送り、もう一人が入力します。それだけでつながります。';

  @override
  String get pairInvite => '相手を招待';

  @override
  String get pairHaveCode => 'コードを持っている';

  @override
  String pairInviteYour(String label) {
    return '招待する：$label';
  }

  @override
  String get pairInviteHint => 'このコード（またはリンク）を送ってください。相手が Duosy で入力すると、つながります。';

  @override
  String get pairInviteFailed => '招待コードを作れませんでした';

  @override
  String get commonTryAgain => 'もう一度試す';

  @override
  String get pairYourCode => 'あなたのコード';

  @override
  String pairCodeSpoken(String code) {
    return '招待コード $code';
  }

  @override
  String get pairCodeCopied => 'コードをコピーしました';

  @override
  String get pairCopyCode => 'コードをコピー';

  @override
  String get pairNewCode => '新しいコードを取得';

  @override
  String get pairShareLink => '招待リンクを共有';

  @override
  String pairShareText(String link, String code) {
    return 'Duosy に来てね 👋 お互いのホーム画面にいろいろ送り合えるよ：$link（コード $code）';
  }

  @override
  String get pairWaiting => '相手の参加を待っています…';

  @override
  String get pairDemoJoin => 'デモモード：数秒で仮の相手が参加します。';

  @override
  String get pairEnterCode => '相手のコードを入力';

  @override
  String get pairDemoCode => 'デモモード：どんな6文字でも仮の相手とつながります。';

  @override
  String get pairFindCode => '相手の Duosy アプリの「相手を招待」にあります。';

  @override
  String get pairInviteCode => '招待コード';

  @override
  String get pairConnect => 'つながる';

  @override
  String get pairExpired => 'このコードは期限切れです';

  @override
  String get pairExpiresMinute => 'あと1分で期限切れ';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'あと$countString分で期限切れ';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'あと$countString時間で期限切れ';
  }

  @override
  String tutorialSpoken(String name) {
    return '$nameからの写真が Duosy のウィジェットに表示されたホーム画面';
  }

  @override
  String get tutorialSentPhoto => '写真を送りました';

  @override
  String get tutorialNow => '今';

  @override
  String get tutorialPutBefore => 'さあ、 ';

  @override
  String get tutorialPutAfter => ' をホーム画面に';

  @override
  String get tutorialSetBefore => '完了！ ';

  @override
  String get tutorialSetAfter => ' がホーム画面にあります';

  @override
  String get tutorialSetBody => 'これからは相手が送ったものがすべてそこに届きます。アプリを開く必要はありません。';

  @override
  String get tutorialPutBody => 'ウィジェットは Duosy の心臓です。相手が送ったものがすぐにここに表示されます。';

  @override
  String get tutorialOrPlace => '自分で置くこともできます';

  @override
  String get tutorialHow => '追加のしかた';

  @override
  String get tutorialBigger => '写真をもっと大きくしたい？';

  @override
  String get tutorialBiggerHint => 'ウィジェットを長押しして、端をドラッグします。';

  @override
  String get tutorialAdd => 'ホーム画面に追加';

  @override
  String get commonDone => '完了';

  @override
  String get tutorialLater => 'あとでやる';

  @override
  String get stepHold => '長押し';

  @override
  String get stepHoldHint => 'ホーム画面の空いている場所を';

  @override
  String get stepFind => '探す';

  @override
  String get stepFindHint => 'ウィジェットの中の「Duosy」を';

  @override
  String get stepDrop => '置く';

  @override
  String get stepDropHint => '写真のウィジェットを好きな場所に';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': '見たあと',
      'day': '24時間',
      'week': '7日',
      'month': '1か月',
      'year': '1年',
      'other': '消えない',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': '既読後',
      'day': '24時間',
      'week': '7日',
      'month': '1か月',
      'year': '1年',
      'other': 'オフ',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': '見たあと',
      'day': '24時間',
      'week': '7日',
      'month': '1か月',
      'year': '1年',
      'other': 'オフ',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label（標準）';
  }

  @override
  String get chatYou => 'あなた';

  @override
  String get chatTtlTitle => '消えるメッセージ';

  @override
  String get chatTtlFirst =>
      '新しいメッセージは、送ってからこの時間で、ふたりの画面から消えます。一度設定すると、変更できるのはあなただけです。';

  @override
  String get chatTtlMine => '新しいメッセージは、送ってからこの時間で、ふたりの画面から消えます。変更できるのはあなただけです。';

  @override
  String chatTtlTheirs(String name) {
    return '$nameが設定したので、変更できるのは$nameだけです。選んで$nameにお願いしましょう。';
  }

  @override
  String get chatTtlViewedHint => '見たあと：相手が見てチャットを閉じると消えます。';

  @override
  String chatTtlAsked(String name) {
    return '$nameにお願いしました。$nameが承認すると変わります。';
  }

  @override
  String get chatSendPhoto => '写真を送る';

  @override
  String chatSendPhotoHint(String name) {
    return '$nameとのチャットに表示されます。';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$limit回中$countString回開封',
      one: '$limit回中1回開封',
      zero: '未開封（$limit回まで）',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'このスナップはもうありません';

  @override
  String get chatPhotoLocked => 'この写真は閲覧済みです。ロックされました 🔒';

  @override
  String get chatSavedPhotos => '写真に保存しました';

  @override
  String get chatMicOff => 'ボイスメッセージを送るにはマイクをオンにしてください';

  @override
  String get chatRecordFailed => '録音を開始できませんでした';

  @override
  String get chatHoldLonger => 'もう少し長く押して録音してください';

  @override
  String get chatSavedToast => '保存しました。このメッセージは消えません';

  @override
  String chatUnsaved(String what) {
    return '保存を解除しました。$what';
  }

  @override
  String chatGoesIn(String label) {
    return '$labelで消えます';
  }

  @override
  String get chatGoesSeen => '見られると消えます';

  @override
  String get chatStays => '削除するまで残ります';

  @override
  String chatDownloadNote(String name) {
    return '写真をダウンロードすると$nameにわかります';
  }

  @override
  String get chatReply => '返信';

  @override
  String get chatCopy => 'コピー';

  @override
  String get chatDownload => 'ダウンロード';

  @override
  String get chatSave => '保存';

  @override
  String get chatUnsave => '保存を解除';

  @override
  String get chatDelete => '削除';

  @override
  String get chatCopied => 'コピーしました';

  @override
  String get chatMoreReactions => 'ほかのリアクション';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString件のメッセージを削除しますか？';
  }

  @override
  String get chatRemoveLine => 'この行を消しますか？';

  @override
  String get chatDeleteOne => 'このメッセージを削除しますか？';

  @override
  String get chatRemoveForMe => '自分の画面から消す';

  @override
  String get chatDeleteForMe => '自分の画面から削除';

  @override
  String chatStillHasMany(String name) {
    return '$nameの画面には残ります';
  }

  @override
  String chatStillHasOne(String name) {
    return '$nameの画面には残ります';
  }

  @override
  String get chatDeleteBoth => 'ふたりの画面から削除';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString件を自分の画面から削除しました';
  }

  @override
  String get chatDeletedOne => '自分の画面から削除しました';

  @override
  String get chatUndo => '元に戻す';

  @override
  String get chatStopChoosing => '選択をやめる';

  @override
  String get chatDeleteMessages => 'メッセージを削除';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '削除（$countString）';
  }

  @override
  String get chatTyping => '入力中…';

  @override
  String get chatJustTwo => 'ふたりだけ';

  @override
  String get chatAudioCall => '音声通話';

  @override
  String get chatOpenInDuosy => 'Duosy で開く';

  @override
  String get chatReplyingSelf => '自分に返信';

  @override
  String chatReplyingTo(String name) {
    return '$nameに返信';
  }

  @override
  String chatMessageHint(String name) {
    return '$nameにメッセージ';
  }

  @override
  String get chatRecordVoice => 'ボイスメッセージを録音';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'スナップ',
      'other': '写真',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': '自分の$whatをスクショしました',
      'mineTheirs': '$nameの$whatをスクショしました',
      'theirsOwn': '$nameが自分の$whatをスクショしました',
      'other': '$nameがあなたの$whatをスクショしました',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': '自分の$whatを録画しました',
      'mineTheirs': '$nameの$whatを録画しました',
      'theirsOwn': '$nameが自分の$whatを録画しました',
      'other': '$nameがあなたの$whatを録画しました',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': '自分の写真を保存しました',
      'mineTheirs': '$nameの写真を保存しました',
      'theirsOwn': '$nameが自分の写真を保存しました',
      'other': '$nameがあなたの写真を保存しました',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'スクリーンショットを撮りました',
      'recording': '画面を録画しました',
      'saved': '写真を保存しました',
      'ttlOff': '自動削除をオフにしました',
      'ttlAskOff': '自動削除のオフをお願いしました',
      'other': '自動削除をそのままにしました',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$nameがスクリーンショットを撮りました',
      'recording': '$nameが画面を録画しました',
      'saved': '$nameが写真を保存しました',
      'ttlOff': '$nameが自動削除をオフにしました',
      'ttlAskOff': '$nameが自動削除のオフをお願いしています',
      'other': '$nameが自動削除をそのままにしました',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return '自動削除を設定しました：$choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$nameが自動削除を設定しました：$choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return '自動削除をお願いしました：$choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$nameが自動削除をお願いしています：$choice';
  }

  @override
  String get chatCallNotConnected => '通話がつながりませんでした';

  @override
  String get chatCallNoAnswer => '通話 · 応答なし';

  @override
  String get chatCallMissed => '不在着信';

  @override
  String chatCallTheyDeclined(String name) {
    return '$nameが通話を拒否しました';
  }

  @override
  String get chatCallYouDeclined => '通話を拒否しました';

  @override
  String chatCallYou(String length) {
    return '発信 · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$nameから着信 · $length';
  }

  @override
  String get chatUpdateApp => '見るにはアプリを更新してください';

  @override
  String get chatCallAgain => 'もう一度かける';

  @override
  String get chatCallBack => 'かけ直す';

  @override
  String get chatView => '見る';

  @override
  String get chatTtlChanged => '✓ 変更しました';

  @override
  String chatTtlTheyKept(String name) {
    return '$nameがそのままにしました';
  }

  @override
  String get chatTtlYouKept => 'そのままにしました';

  @override
  String chatTtlTheyOff(String name) {
    return '$nameがオフにしました';
  }

  @override
  String get chatTtlYouOff => 'オフにしました';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$nameが選択：$choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'あなたが選択：$choice';
  }

  @override
  String get chatTtlReplaced => '変更済み';

  @override
  String get chatDecline => '断る';

  @override
  String get chatAccept => '承認';

  @override
  String chatWaitingFor(String name) {
    return '$nameを待っています';
  }

  @override
  String get chatNotChanged => '変更なし';

  @override
  String get chatSnap => 'スナップ';

  @override
  String get chatPhoto => '写真';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あと$countString回見られます',
      one: 'あと$countString回見られます',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => '送信中…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString回',
      one: '$countString回',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => '配信済み';

  @override
  String chatDeliveredOpens(String times) {
    return '配信済み · $timesまで開けます';
  }

  @override
  String get chatOpened => '開封済み';

  @override
  String get chatSeenLocked => '閲覧済み · ロック中';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return '$limit回中$seen回閲覧 · ロック中';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return '$limit回中$seen回閲覧 · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$limit回中$seen回 · $left';
  }

  @override
  String get chatTapDownload => 'タップしてダウンロード';

  @override
  String get chatDownloadsOnline => 'オンラインになるとダウンロードします';

  @override
  String chatLoadingPct(String percent) {
    return '読み込み中… $percent%';
  }

  @override
  String get chatLoading => '読み込み中…';

  @override
  String get chatTapView => 'タップして見る';

  @override
  String get chatTapViewPhoto => 'タップして写真を見る';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString枚の写真を送れませんでした · タップして再送信',
      one: '$countString枚の写真を送れませんでした · タップして再送信',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'インターネットを待っています';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '写真$countString枚を送信中…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return '$total枚中$number枚目を送信中…';
  }

  @override
  String get chatRemove => '削除';

  @override
  String get chatStopSending => '送信を中止';

  @override
  String chatTapRetry(String error) {
    return '$error · タップして再試行';
  }

  @override
  String get chatWaiting => '待機中…';

  @override
  String chatPreparing(String percent) {
    return '準備中… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return '送信中… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 ボイス · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 写真',
      'voice': '🎤 ボイスメッセージ',
      'other': '🎥 スナップ',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 削除されたメッセージ';

  @override
  String get chatSaved => '保存済み';

  @override
  String get chatSeen => '既読';

  @override
  String chatTtlTip(String label) {
    return '消えるメッセージ：$label';
  }

  @override
  String get chatCancelReply => '返信をやめる';

  @override
  String get chatSendSnapTip => '消えるスナップを送る';

  @override
  String callLengthSec(String s) {
    return '$s秒';
  }

  @override
  String callLengthMin(String m) {
    return '$m分';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m分$s秒';
  }

  @override
  String callLengthHr(String h) {
    return '$h時間';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h時間$m分';
  }

  @override
  String get chatSaveToPhone => '端末に保存';

  @override
  String get chatKept => 'メッセージは残ります。タップすると消えるようにできます。';

  @override
  String get chatGoViewed => 'メッセージは、見られてチャットを閉じると消えます。';

  @override
  String chatGoAfter(String label) {
    return 'メッセージは$labelで消えます。';
  }

  @override
  String get chatStarterHeyCouple => 'ねえねえ 💜';

  @override
  String get chatStarterThinking => '今、想ってたよ 🥰';

  @override
  String get chatStarterDay => '今日はどんな日？';

  @override
  String get chatStarterHeyFriend => 'やっほー 👋';

  @override
  String get chatStarterGuess => '聞いて聞いて 😄';

  @override
  String chatSayHi(String name) {
    return '$nameにあいさつしよう';
  }

  @override
  String get chatOnlyTwo => 'ふたりだけのチャットです。ほかの誰にも見えません。';

  @override
  String get chatNewest => '最新のメッセージ';

  @override
  String get snapNoCamera => 'この端末にはカメラがありません';

  @override
  String get snapAllowCamera => 'スナップを送るには、設定でカメラを許可してください';

  @override
  String get snapAllowMic => 'スナップを送るには、設定でマイクを許可してください';

  @override
  String get snapCameraFailed => 'カメラを起動できませんでした';

  @override
  String get snapTapStart => 'タップで開始、もう一度タップで停止';

  @override
  String get commonOpenSettings => '設定を開く';

  @override
  String get commonClose => '閉じる';

  @override
  String snapSeconds(String seconds) {
    return '$seconds秒のスナップ';
  }

  @override
  String get snapStop => '録画を停止';

  @override
  String get snapStart => '録画を開始';

  @override
  String get snapSwitch => 'カメラを切り替え';

  @override
  String get snapTapStop => 'タップして停止';

  @override
  String snapTapRecord(String seconds) {
    return 'タップして録画、最長$seconds秒';
  }

  @override
  String get photoCamera => 'カメラ';

  @override
  String get photoGallery => 'ギャラリー';

  @override
  String get photoStaysHint => 'ほかのメッセージと同じようにチャットに残ります。';

  @override
  String photoViewsHint(String name, String times) {
    return '$nameは$timesまで開けて、そのあとロックされます。保存はできず、スクショを撮るとあなたにわかります。';
  }

  @override
  String get photoNoLimit => '制限なし';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '回',
      one: '回',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return '$timesまで';
  }

  @override
  String get photoSend => '写真を送る';

  @override
  String get snapSendTitle => 'スナップを送る';

  @override
  String snapSendHint(String name, String times) {
    return '$nameは$timesまで見られて、そのあと消えます。保存はできず、スクショを撮るとあなたにわかります。';
  }

  @override
  String get snapSend => 'スナップを送る';

  @override
  String get snapOpenFailed => '開けませんでした。もう一度お試しください。';

  @override
  String snapFrom(String name) {
    return '🎥 $nameからのスナップ';
  }

  @override
  String photoFrom(String name) {
    return '📷 $nameからの写真';
  }

  @override
  String get snapLast => '最後の1回、そのあと消えます';

  @override
  String get photoLast => '最後の1回、そのあとロックされます 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このあと、あと$countString回見られます',
      one: 'このあと、あと$countString回見られます',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · タップして閉じる';
  }

  @override
  String get voiceCancel => '録音をやめる';

  @override
  String get voiceSend => 'ボイスメッセージを送る';

  @override
  String get voiceFailed => 'ボイスメッセージを再生できませんでした';

  @override
  String get voicePause => '一時停止';

  @override
  String get voicePlay => 'ボイスメッセージを再生';

  @override
  String voiceSpeed(String speed) {
    return '再生速度 $speed';
  }

  @override
  String get cameraOffTitle => 'Duosy のカメラがオフです';

  @override
  String get cameraOffBody => '写真を撮るには、設定で Duosy のカメラをオンにしてください。';

  @override
  String reactedOne(String name, String emoji) {
    return '$nameが$emojiでリアクションしました';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$nameも$emojiでリアクションしました';
  }

  @override
  String reactRemove(String emoji) {
    return 'リアクション$emojiを取り消す';
  }

  @override
  String reactWith(String emoji) {
    return '$emojiでリアクション';
  }

  @override
  String get replyLove => 'すごく好き 😍';

  @override
  String get replyMissFriend => '会いたいよ 🤗';

  @override
  String get replyMissCouple => '会いたい 💕';

  @override
  String get replyHaha => 'ははは 😂';

  @override
  String get replyCallMe => '電話して？ 📞';

  @override
  String get replyAww => 'きゅん 🥺';

  @override
  String get replySame => '私も！ ✨';

  @override
  String get sendQueued => '接続がありません。オンラインに戻ると自動で送られます 📶';

  @override
  String replySent(String name, String emoji) {
    return '$nameに送りました $emoji';
  }

  @override
  String get replyFromSecret => '秘密のファンから 🕵️';

  @override
  String replyFrom(String name) {
    return '$nameから';
  }

  @override
  String get replyNothing => 'まだ何もありません';

  @override
  String get replyNothingHint => '相手が何か送ると、ここやウィジェットに表示されます。';

  @override
  String get replyQuick => 'クイック返信';

  @override
  String get replyHeart => 'ハートを送る';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'ベスティ',
      'Love': 'ラブ',
      'Fun': '楽しい',
      'Cozy': 'ほっこり',
      'other': '季節',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => '別の写真';

  @override
  String get sendAnotherHint => 'ステッカーとキャプションはそのまま残ります。';

  @override
  String get sendLocationBuild =>
      'このビルドでは位置情報の準備ができていません。アプリを止めて、もう一度起動してください。';

  @override
  String sendLocationOpenFailed(String error) {
    return 'カメラまたは位置情報を開けませんでした（$error）。';
  }

  @override
  String get sendLocationNotFound => '現在地が見つかりませんでした。もう一度お試しください。';

  @override
  String get sendAnonymous => '匿名で送りました 🕵️ 好きな時に「思い出」から明かせます';

  @override
  String sendDone(String name, String emoji) {
    return '$nameのウィジェットに送りました $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '今日は$countString件送りました';
  }

  @override
  String sendLimitAd(String number) {
    return 'Duosy Plus なら、ふたりとも送信し放題。または短い広告を見ると、今日あと$number件送れます。';
  }

  @override
  String get sendLimitTomorrow => 'Duosy Plus なら、ふたりとも送信し放題。または明日また送れます。';

  @override
  String sendWatchAd(String number) {
    return '広告を見て+$number件';
  }

  @override
  String sendUnlocked(String number) {
    return '今日は+$number件送れるようになりました';
  }

  @override
  String get sendSaveMemories => '思い出にも保存';

  @override
  String get sendSecret => '秘密のファンとして送る 🕵️';

  @override
  String sendSecretHint(String name) {
    return '明かすまで、$nameにはあなたからだとわかりません';
  }

  @override
  String sendToWidget(String name) {
    return '$nameのウィジェットに送る';
  }

  @override
  String sendLeftToday(String left, String total) {
    return '今日は$total件中あと$left件';
  }

  @override
  String get sendNote => 'メモ';

  @override
  String get sendDoodle => '落書き';

  @override
  String get sendLocation => '位置情報';

  @override
  String get sendPhotoHint => 'ピンチで拡大・縮小、ドラッグで移動、ダブルタップで全体表示か拡大表示';

  @override
  String get sendStickerHint => 'ステッカーはドラッグで移動、ピンチで拡大・縮小、長押しで削除';

  @override
  String get sendShareMoment => '瞬間をシェア';

  @override
  String get sendRotate => '回転';

  @override
  String get sendAddSticker => 'ステッカーを追加';

  @override
  String get sendOtherPhoto => '別の写真を選ぶ';

  @override
  String get sendPenSize => 'ペンの太さ';

  @override
  String get sendEraser => '消しゴム';

  @override
  String get sendDrawOver => '写真の上に描く';

  @override
  String get sendRemovePhoto => '写真を外す';

  @override
  String get sendWhere => '今いる場所を見せよう';

  @override
  String get sendWhereHint => '写真を撮ると、場所と時刻をスタンプします。';

  @override
  String get sendOpenCamera => 'カメラを開く';

  @override
  String get sendUpdateLocation => '位置情報を更新';

  @override
  String get sendRetake => '撮り直す';

  @override
  String get sendFinding => '現在地を探しています…';

  @override
  String get sendNoLocation => '位置情報を取得できません';

  @override
  String get sendHere => '今ここ';

  @override
  String get sendPenColour => 'ペンの色';

  @override
  String get sendCaption => 'キャプションを追加';

  @override
  String get sendWriteSweet => '素敵なひとことを…';

  @override
  String sendBackground(String name) {
    return '背景 $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': '丸ゴシック',
      'serif': '明朝',
      'other': '等幅',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => '思い出';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '写真',
      'note': 'メモ',
      'doodle': '落書き',
      'location': '位置情報',
      'other': '思い出',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'はは、これ大好き 😂';

  @override
  String get memStart => 'ふたりの思い出帳はここから';

  @override
  String get memStartBody => 'ふたりが送ったものは、月ごとにすべてここに保存されます。';

  @override
  String get memSend => '何か送る';

  @override
  String get memAdmirer => '秘密のファン 🕵️';

  @override
  String get commonShare => '共有';

  @override
  String get memTakeBack => '取り消す';

  @override
  String get memTakeBackTitle => '取り消しますか？';

  @override
  String memTakeBackBody(String name) {
    return 'ふたりの画面と、$nameのウィジェットから消えます。';
  }

  @override
  String get memTakenBack => '取り消しました';

  @override
  String get memNotFound => '見つかりません';

  @override
  String get memYouRevealed => '正体を明かしました 💘';

  @override
  String memAdmirerWas(String name) {
    return '秘密のファンは$nameでした 💘';
  }

  @override
  String get memGuess => '秘密のファンから… 誰だと思う？ 👀';

  @override
  String get memSentSecret => '匿名で送信済み · あなただと明かす';

  @override
  String get memRevealTitle => '正体を明かしますか？';

  @override
  String memRevealBody(String name) {
    return 'あなたから送られたことが$nameにわかります。';
  }

  @override
  String get memReveal => '明かす';

  @override
  String get memRevealed => '明かしました！ 💘';

  @override
  String get calTitle => 'ふたりのカレンダー';

  @override
  String get commonAdd => '追加';

  @override
  String get calComingUp => 'これからの予定';

  @override
  String get calTodayBang => '今日！';

  @override
  String get calNothing => '予定はありません';

  @override
  String get calNothingHint => 'タップしてふたりの予定を立てよう 💫';

  @override
  String get calPlanSomething => '予定を立てる';

  @override
  String get calPrevMonth => '前の月';

  @override
  String get calNextMonth => '次の月';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString件の予定',
      one: '$countString件の予定',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$nameの時間では$time';
  }

  @override
  String get calDeleteTitle => '削除しますか？';

  @override
  String calDeleteBody(String title) {
    return '「$title」はふたりの画面から削除されます。';
  }

  @override
  String calUntilIn(String date) {
    return '$dateまで';
  }

  @override
  String get calAllDay => '終日';

  @override
  String get calAllDayIn => '終日';

  @override
  String get calEveryYearIn => '毎年';

  @override
  String get calOnlineIn => 'オンライン';

  @override
  String get calInPersonIn => '対面';

  @override
  String calDaysShort(String days) {
    return '$days日';
  }

  @override
  String calDeleteNamed(String title) {
    return '$titleを削除';
  }

  @override
  String get unitMin => '分';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '時間',
      one: '時間',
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
      other: '日',
      one: '日',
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
      other: '週間',
      one: '週間',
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
      other: '$countString分',
      one: '$countString分',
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
      other: '$countString時間',
      one: '$countString時間',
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
      other: '$countString週間',
      one: '$countString週間',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => '開始時刻';

  @override
  String get remindOnDay => '当日';

  @override
  String get remindAtTimeIn => '開始時刻';

  @override
  String get remindOnDayIn => '当日';

  @override
  String remindBefore(String span) {
    return '$span前';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日前の$time',
      one: '$countString日前の$time',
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
      other: '$countString日前の$time',
      one: '$countString日前の$time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when、$clock';
  }

  @override
  String get remindTitle => '事前にお知らせ';

  @override
  String remindNow(String when, String again) {
    return '現在：$when、そして$again。';
  }

  @override
  String remindBoth(String again) {
    return 'ふたりに通知が届き、$againにも届きます。';
  }

  @override
  String get remindCustom => 'カスタム';

  @override
  String remindWholeDays(String when) {
    return '終日の予定のお知らせは1日単位です：$when';
  }

  @override
  String get calPickEmoji => '絵文字を選ぶ';

  @override
  String get calPickEmojiHint => 'カレンダーとカウントダウンに表示されます';

  @override
  String get calPlanWhat => 'どんな予定？';

  @override
  String get calChangeEmoji => '絵文字を変える';

  @override
  String get calPlaceOnline => '通話のリンクやアプリ（任意）';

  @override
  String get calPlace => '場所（任意）';

  @override
  String get calSetNotes => 'メモ';

  @override
  String get calSetYearly => '毎年';

  @override
  String get calSetCountdown => 'カウントダウン';

  @override
  String get calMoreDate => 'メモ、繰り返し、カウントダウン';

  @override
  String get calMoreAll => '場所、メモ、繰り返し、カウントダウン';

  @override
  String get calNameFirst => '先に名前を付けてください';

  @override
  String get calHintDate => 'イタリアンでディナー';

  @override
  String get calHintTrip => '京都旅行';

  @override
  String get calHintCall => '長電話';

  @override
  String get calHintBirthday => 'ゆいの誕生日';

  @override
  String get calHintOther => '何がありますか？';

  @override
  String get calAddOurs => 'ふたりのカレンダーに追加';

  @override
  String get commonEdit => '編集';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '遊ぶ予定を立てる',
      'other': 'デートの予定を立てる',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'カレンダーに追加';

  @override
  String get calPassed => 'もう過ぎています。タップして変更してください。';

  @override
  String calTheirsNote(String theirs) {
    return '相手の時間では$theirs。お知らせはふたりに同時に届きます。';
  }

  @override
  String get calInPerson => '対面';

  @override
  String get calOnline => 'オンライン';

  @override
  String get calRemindUs => 'お知らせ';

  @override
  String get calAlarm => 'アラームとして鳴らす';

  @override
  String get calAlarmHint => '止めるまでふたりの端末が鳴ります';

  @override
  String calRings(String when) {
    return '$whenにふたりの端末が鳴ります。オフラインでも大丈夫です。';
  }

  @override
  String calNotified(String when) {
    return '$whenにふたりに通知が届きます。';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return '$whenにふたりに通知が届き、$againにも届きます。';
  }

  @override
  String calOpensDay(String clock) {
    return '当日の$clockに、ふたりの画面にも音なしで開きます。';
  }

  @override
  String get calOpensTime => '時間になると、ふたりの画面にも音なしで開きます。';

  @override
  String get calMore => 'その他のオプション';

  @override
  String get calRepeats => '毎年繰り返す';

  @override
  String get calRepeatsHint => '誕生日、記念日';

  @override
  String get calShowCountdown => 'カウントダウンとして表示';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '無料プランではカウントダウンを$countStringつ使えます',
      one: '無料プランではカウントダウンを$countStringつ使えます',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'ホームとカウントダウンのウィジェットに大きく表示されます';

  @override
  String get calNotesHint => 'メモ（任意）';

  @override
  String get remindTooClose => '時間が近すぎます。ふたりには当日お知らせします';

  @override
  String get remindPassed => 'もう過ぎています';

  @override
  String get remindHelpOn => 'お知らせする日';

  @override
  String get remindHelpAt => 'お知らせする時刻';

  @override
  String get remindErrBefore => '予定より前の時刻を選んでください';

  @override
  String get remindErrMax => '60日前までで選んでください';

  @override
  String get remindErrPassed => 'その時刻はもう過ぎています';

  @override
  String get remindErrMidnight => '午前0時より後の時刻を選んでください';

  @override
  String get remindAskDays => '何日前にふたりにお知らせしますか？';

  @override
  String get remindAskLong => 'どのくらい前にふたりにお知らせしますか？';

  @override
  String get remindLongHint => 'どのくらい前';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': '分',
      'hours': '時間',
      'other': '日',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => '60日までで選んでください';

  @override
  String get remindOrDay => 'または日と時刻を選ぶ';

  @override
  String get remindOrDate => 'または日付と時刻を選ぶ';

  @override
  String get commonSet => '設定';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'デート',
      'hangout': '遊び',
      'meetup': '会う',
      'trip': '旅行',
      'call': '通話',
      'birthday': '誕生日',
      'anniversary': '記念日',
      'other': 'その他',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'いつですか？';

  @override
  String get whenTime => '時刻を決める';

  @override
  String get whenDays => '数日間';

  @override
  String whenFrom(String date) {
    return '$dateから';
  }

  @override
  String whenUntil(String date) {
    return '$dateまで';
  }

  @override
  String get whenHour => '時';

  @override
  String get whenMinute => '分';

  @override
  String get opensReady => '開けられます';

  @override
  String opensWhen(String when) {
    return '$whenに開きます';
  }

  @override
  String opensForWhen(String name, String when) {
    return '$nameには$whenに開きます';
  }

  @override
  String opensMin(String minutes) {
    return '$minutes分後';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日後',
      one: '$countString日後',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return '今日の$time';
  }

  @override
  String opensTomorrow(String time) {
    return '明日の$time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$dayの$time';
  }

  @override
  String timeTheirs(String time) {
    return '相手の時間で$time';
  }

  @override
  String get photoAdd => '写真を追加';

  @override
  String get photoChange => '写真を変更';

  @override
  String get capsuleFailed => '開けませんでした。あとでもう一度お試しください。';

  @override
  String get lettersTitle => '未来からの手紙';

  @override
  String get lettersEmpty => '未来に向けて書こう';

  @override
  String lettersEmptyBody(String name) {
    return '$nameへの手紙や写真、約束に封をしましょう。選んだ日に開きます。記念日でも、旅行の日でも、なんでもない火曜日でも。';
  }

  @override
  String get lettersWrite => '手紙を書く';

  @override
  String lettersForYou(String name) {
    return '$nameからあなたへ';
  }

  @override
  String letterFrom(String name) {
    return '$nameからの手紙';
  }

  @override
  String letterFor(String name) {
    return '$nameへの手紙';
  }

  @override
  String letterOpened(String date) {
    return '$dateに開封';
  }

  @override
  String get lettersByYou => 'あなたが書いた手紙';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$nameが$dateに読みました $emoji';
  }

  @override
  String letterDelivered(String name) {
    return '届いています。$nameが開くのを待っています';
  }

  @override
  String get letterTitleMiss => '会いたくなったら開けてね';

  @override
  String get letterTitleSad => '悲しい時に開けてね';

  @override
  String get letterTitleSleep => '眠れない時に開けてね';

  @override
  String get letterTitleFriends => '友達記念日に開けてね';

  @override
  String get letterTitleCouple => '記念日に開けてね';

  @override
  String get letterTitleLaugh => '笑いたい時に開けてね';

  @override
  String get letterTitleBirthday => '誕生日に開けてね';

  @override
  String get letterTomorrow => '明日';

  @override
  String get letterInWeek => '1週間後';

  @override
  String get letterInMonth => '1か月後';

  @override
  String get letterInYear => '1年後';

  @override
  String get letterOurFriends => '友達記念日 👯';

  @override
  String get letterOurCouple => 'ふたりの記念日 💞';

  @override
  String get letterWhenHelp => 'いつ開きますか？';

  @override
  String get letterFuture => '未来の時間を選んでください';

  @override
  String get letterChoose => '開く日を選ぶ';

  @override
  String letterSealed(String emoji, String when) {
    return '封をしました $emoji $whenに開きます';
  }

  @override
  String get letterEnvelope => '封筒の表書き';

  @override
  String get letterYours => 'あなたの手紙';

  @override
  String letterDear(String name) {
    return '$nameへ';
  }

  @override
  String get letterPhoto => '写真を入れる';

  @override
  String get letterWhen => 'いつ開きますか？';

  @override
  String get letterPickDate => '日付を選ぶ';

  @override
  String get letterSeal => '手紙に封をする';

  @override
  String letterSealHint(String name) {
    return '開くまで、$nameには封筒だけが見えて、中身は見えません。';
  }

  @override
  String get letterTitle => '手紙';

  @override
  String get letterGone => 'この手紙はもうありません';

  @override
  String get letterGoneBody => '削除されたため、開けるものがありません。';

  @override
  String get letterMe => '自分';

  @override
  String letterYoursFor(String name) {
    return '$nameへのあなたの手紙';
  }

  @override
  String get letterDelete => '手紙を削除';

  @override
  String get letterDeleteTitle => 'この手紙を削除しますか？';

  @override
  String letterDeleteBody(String name) {
    return '$nameには届きません。';
  }

  @override
  String get letterYou => 'あなた';

  @override
  String get letterShare => 'この手紙を共有';

  @override
  String get letterNoPeek => 'のぞき見禁止！ 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n日';
  }

  @override
  String letterLeftHours(String n) {
    return '$n時間';
  }

  @override
  String letterLeftMin(String n) {
    return '$n分';
  }

  @override
  String letterSealedUntil(String date) {
    return '$dateまで封印中';
  }

  @override
  String letterToGo(String left) {
    return 'あと$left';
  }

  @override
  String letterWritten(String date) {
    return '$dateに書きました';
  }

  @override
  String get letterOpen => '手紙を開く';

  @override
  String letterShareText(String emoji, String url) {
    return 'この日を待っていた手紙 $emoji\nDuosy はカップルと親友のアプリ。今書いた手紙が、選んだ日に開きます。大切な人と試してみて：$url';
  }

  @override
  String get letterSharePicture => '相手にはこの画像が表示されます';

  @override
  String get plusBanner => 'Duosy Plus なら、ふたりとも送信し放題、ほかにもいろいろ ✨';

  @override
  String get todoNewList => '新しいリスト';

  @override
  String get todoEditList => 'リストを編集';

  @override
  String get todoNewListHint => '買い物、旅行の準備、家のこと… それぞれにリストを';

  @override
  String get todoEditListHint => '名前や絵文字を変えられます';

  @override
  String get todoListExample => '買い物、旅行の準備…';

  @override
  String get commonEmoji => '絵文字';

  @override
  String get todoSaveList => 'リストを保存';

  @override
  String get todoDeleteList => 'リストを削除';

  @override
  String commonDeleteNamed(String title) {
    return '「$title」を削除しますか？';
  }

  @override
  String get todoDeleteListBody => '中のタスクも、ふたりの画面から削除されます。';

  @override
  String get todoTitle => 'ふたりのやること';

  @override
  String get todoNewTask => '新しいタスク';

  @override
  String get todoEditTask => 'タスクを編集';

  @override
  String get todoForWho => '自分、相手、またはふたりのために';

  @override
  String get todoShowAll => 'すべて表示';

  @override
  String get todoShowMine => '自分のだけ表示';

  @override
  String get commonAll => 'すべて';

  @override
  String get todoToDo => 'やること';

  @override
  String todoForYou(String num) {
    return 'あなたの分 $num';
  }

  @override
  String todoOverdueCount(String num) {
    return '期限切れ $num';
  }

  @override
  String get todoAllDone => '全部完了！';

  @override
  String todoLeft(String num) {
    return '残り$num';
  }

  @override
  String get todoTeamwork => 'もう何もありません。ナイスチームワーク 💜';

  @override
  String get todoJustYours => 'あなたのタスクだけ';

  @override
  String get todoTogether => '一緒に片づけよう';

  @override
  String get todoNoneYou => 'あなたのタスクはありません！';

  @override
  String get todoNone => 'やることはありません！';

  @override
  String get todoNoneBody => '自分、相手、またはふたりのためのタスクを追加しましょう。';

  @override
  String get todoBoth => 'ふたり';

  @override
  String get todoFirst => '最初のタスクを追加';

  @override
  String get commonAllDoneHere => 'ここは全部完了';

  @override
  String get todoTicked => 'このリストは全部片づきました';

  @override
  String todoDoneCount(String num) {
    return '完了（$num）';
  }

  @override
  String todoOverdue(String date) {
    return '期限切れ · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$nameが完了';
  }

  @override
  String get todoMarkUndone => '未完了に戻す';

  @override
  String get todoMarkDone => '完了にする';

  @override
  String get todoAdd => 'タスクを追加';

  @override
  String get todoWeekend => '今週末';

  @override
  String get todoWhat => '何をする？';

  @override
  String get todoList => 'リスト';

  @override
  String get todoWho => '誰がやる？';

  @override
  String get commonWhen => 'いつ？';

  @override
  String get todoNoDate => '日付なし';

  @override
  String get todoAddTask => 'タスクを追加';

  @override
  String get todoDeleteTask => 'タスクを削除';

  @override
  String get wishTitle => 'ほしいものリスト';

  @override
  String get wishTogether => '一緒に';

  @override
  String get wishGifts => 'ギフト';

  @override
  String get wishIdeas => 'やってみたいこと';

  @override
  String get wishNothing => 'まだ何もありません';

  @override
  String get wishAddBelow => '下のボタンで追加しましょう';

  @override
  String get wishAllDone => 'このリストは全部ふたりで達成しました';

  @override
  String wishTheirs(String name) {
    return '$nameのほしいもの';
  }

  @override
  String get wishHint => 'このリストのこと、さりげなく伝えてみて 😉';

  @override
  String get wishYours => 'あなたのほしいもの';

  @override
  String get wishAddLove => 'もらえたらうれしいものを追加しましょう';

  @override
  String wishOnlyYou(String name) {
    return '編集できるのはあなただけ。$nameにはリストが見えます。';
  }

  @override
  String get wishDreamsDone => '夢は全部かなえました！';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'やってみたいこと $countStringつ',
      one: 'やってみたいこと $countStringつ',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'ひとつ選んで、実現しよう 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'これまでに一緒に$numつ達成 $emoji';
  }

  @override
  String get wishSecretTitle => '秘密のギフトリスト 🤫';

  @override
  String wishSecretBody(String name) {
    return '$nameはこっそり「これを贈る」と印を付けられます。どれかはあなたにはわかりません。';
  }

  @override
  String get wishDream => 'やりたいことを夢見よう';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '行ってみたいお店、訪れたい場所、遊びのアイデア、体験。ここに追加して、一緒に達成しましょう。',
      'other': '行ってみたいお店、訪れたい場所、デートのアイデア、体験。ここに追加して、一緒に達成しましょう。',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'ほしいものを追加';

  @override
  String get wishOrStart => 'またはここから…';

  @override
  String wishDoneTogether(String num) {
    return '一緒に達成（$num）';
  }

  @override
  String get wishClaimed => 'あなたが贈ります 🤫';

  @override
  String get wishClaim => 'これを贈る';

  @override
  String get wishGot => '用意した 🎉';

  @override
  String get wishDone => '完了 ✓';

  @override
  String get wishIGot => 'もらいました';

  @override
  String get wishWeDid => '達成しました！';

  @override
  String get commonOpenLink => 'リンクを開く';

  @override
  String get wishAddGift => 'ほしいギフトを追加';

  @override
  String get wishDeleteTitle => 'これを削除しますか？';

  @override
  String get commonRemovedBoth => 'ふたりの画面から削除されます。';

  @override
  String get wishNewGift => 'ほしいギフト';

  @override
  String get wishNew => '新しい願いごと';

  @override
  String get wishGiftIdea => 'ギフトの候補';

  @override
  String get wishEdit => '編集';

  @override
  String get wishKind => '種類は？';

  @override
  String get wishGiftForMe => '自分へのギフト';

  @override
  String get wishOnlyYouTitle => '編集できるのはあなただけ';

  @override
  String wishCanSay(String name) {
    return '$nameはこっそり「これを贈る」を選べます。';
  }

  @override
  String get wishWhatGift => '何をもらえたらうれしい？';

  @override
  String get wishWhichRestaurant => 'どのレストラン？';

  @override
  String get wishWhereTo => 'どこへ行く？';

  @override
  String get wishWhatIsIt => 'それは何？';

  @override
  String get wishNotes => 'メモ（サイズ、色、理由…）';

  @override
  String get wishLink => 'リンク（任意）';

  @override
  String get wishPrice => '値段（任意）';

  @override
  String get wishAddTo => 'リストに追加';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'どんな遊び？',
      'other': 'どんなデート？',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'アイデアを選ぶか、自分で計画しましょう';

  @override
  String get dateGoalHangout => '遊ぶ回数の目標';

  @override
  String get dateGoalDate => 'デートの目標';

  @override
  String get dateOftenHangout => 'どのくらいの頻度で遊びたい？';

  @override
  String get dateOftenDate => 'どのくらいの頻度でデートしたい？';

  @override
  String get datePerWeek => '週に';

  @override
  String get datePerMonth => '月に';

  @override
  String get dateFewer => '減らす';

  @override
  String get dateMore => '増やす';

  @override
  String get dateSaveGoal => '目標を保存';

  @override
  String get dateRemoveGoal => '目標を外す';

  @override
  String get dateHangouts => '遊び';

  @override
  String get dateNight => 'デート';

  @override
  String get dateThisMonth => '今月';

  @override
  String get dateHangoutsIn => '遊んだ回数';

  @override
  String get dateDatesIn => 'デート';

  @override
  String get dateSoFar => 'これまでのデート';

  @override
  String get dateAvg => '平均評価';

  @override
  String get dateHow => 'どうだった？';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '遊んだ日を評価しましょう。見えるのはふたりだけ',
      'other': 'デートを評価しましょう。見えるのはふたりだけ',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'カレンダー';

  @override
  String get dateOurHangouts => 'ふたりの遊び';

  @override
  String get dateOurDates => 'ふたりのデート';

  @override
  String get datePlanHangout => '遊ぶ予定を立てる';

  @override
  String get datePlanDate => 'デートの予定を立てる';

  @override
  String get dateSetHangout => '遊びの目標を決める';

  @override
  String get dateSetDate => 'デートの目標を決める';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'たとえば週に1回遊ぶ。記録はおまかせください。',
      'other': 'たとえば週に1回デート。記録はおまかせください。',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => '目標を決める';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '今月の目標達成！ $emoji',
      'other': '今週の目標達成！ $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '今月はあと$n回の予定',
      'other': '今週はあと$n回の予定',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '今月はあと$n回',
      'other': '今週はあと$n回',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $nか月連続',
      'other': '🔥 $n週連続',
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
      other: '月に$countString回遊ぶ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '週に$countString回遊ぶ',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '月に$countString回デート',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '週に$countString回デート',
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
      other: 'ハート$countStringつ',
      one: 'ハート$countStringつ',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return '素敵な時間だったみたい $emoji';
  }

  @override
  String get dateNoted => 'ありがとう！次回の参考にします';

  @override
  String get dateNoneHangout => '遊ぶ予定はまだありません';

  @override
  String get dateNoneDate => 'デートの予定はまだありません';

  @override
  String get datePutIn => 'アイデアを選んでカレンダーに入れましょう 💫';

  @override
  String get dateFromWish => 'ほしいものリストから';

  @override
  String get dateIdeas => 'アイデア';

  @override
  String get dateOwn => '自分のアイデア';

  @override
  String get surTitle => 'サプライズ';

  @override
  String surFor(String name) {
    return '$nameにサプライズ';
  }

  @override
  String get surForYou => 'あなたへ';

  @override
  String get surUnwrapped => '開けたもの';

  @override
  String get surSent => 'あなたが送ったもの';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$nameが開けました $emoji';
  }

  @override
  String surDelivered(String date) {
    return '$dateに届きました';
  }

  @override
  String surArrives(String when) {
    return '$whenにサプライズで届きます';
  }

  @override
  String get surCallOffTitle => 'このサプライズを取り消しますか？';

  @override
  String surCallOffBody(String name) {
    return '届きません。$nameは予定があったことも知りません。';
  }

  @override
  String get surCallOff => '取り消す';

  @override
  String get surCalledOff => '取り消しました';

  @override
  String surSentYou(String name) {
    return '$nameからサプライズが届きました！';
  }

  @override
  String get surTap => 'タップして開ける';

  @override
  String surFrom(String name, String emoji) {
    return '$nameから $emoji';
  }

  @override
  String get surHeartBack => 'お返しにハートを送る';

  @override
  String get surScheduled => '予約しました 🤫 きっと気づかれません';

  @override
  String get surSentToast => 'サプライズを送りました 🎁';

  @override
  String surNoteFor(String name) {
    return '$nameへの秘密のメモ…';
  }

  @override
  String get surPickPhoto => '写真を選ぶ';

  @override
  String get surMessage => 'メッセージを添える（任意）';

  @override
  String get surCompliment => 'ほめ言葉を書く';

  @override
  String get surOrPick => 'またはここから選ぶ';

  @override
  String get surNow => '今すぐ';

  @override
  String get surThem => '驚かせる';

  @override
  String surRandom(String name) {
    return 'これから24時間のどこかで届きます。いつ届くか$nameにはわかりません。';
  }

  @override
  String surStraight(String name) {
    return 'すぐに$nameに届きます。';
  }

  @override
  String get surSchedule => 'サプライズを予約';

  @override
  String get surSend => 'サプライズを送る';

  @override
  String get timeFriends => 'ふたりの友情の歩み';

  @override
  String get timeLove => 'ふたりの愛の歩み';

  @override
  String get timeFriendsHint =>
      '大切な瞬間を追加しましょう：出会った日、初めての旅行、今でも笑える夜。ふたりとも追加や編集ができます。';

  @override
  String get timeLoveHint =>
      '大切な瞬間を追加しましょう：初めての会話、初デート、旅行、すべてが変わった日。ふたりとも追加や編集ができます。';

  @override
  String get timeAdd => '瞬間を追加';

  @override
  String get timeDelete => 'この瞬間を削除しますか？';

  @override
  String get commonGoneBoth => 'ふたりの画面から消えます。';

  @override
  String get timeEdit => '瞬間を編集';

  @override
  String get timeNew => '新しい瞬間';

  @override
  String get timeWhat => '何があった？';

  @override
  String get timeStory => 'エピソード（任意）';

  @override
  String get timeAddOurs => 'ふたりの歩みに追加';

  @override
  String get timeTapDate => 'タップして日付を変更';

  @override
  String get togTitle => 'ふたり';

  @override
  String get togQuestion => '今日の質問';

  @override
  String get togNewEvery => '毎朝、新しい質問';

  @override
  String get togRevealedAnswers => '公開されました。ふたりの答えを見よう';

  @override
  String commonWaitingFor(String name) {
    return '$nameを待っています';
  }

  @override
  String get togKnowMe => '私のことどれくらい知ってる？';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あなたを待っているゲームが$countStringつあります',
      one: 'あなたを待っているゲームが$countStringつあります',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return '自分のことを答えると、$nameが当てます';
  }

  @override
  String get togAdmirer => '秘密のファン';

  @override
  String togAdmirerBody(String name) {
    return '$nameに匿名でメモや写真を送って、あとで正体を明かそう';
  }

  @override
  String get togPast => 'これまでの質問';

  @override
  String get commonSeeAll => 'すべて見る';

  @override
  String get togChat => 'チャット';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nameからの新着メッセージ$countString件',
      one: '$nameからの新着メッセージ$countString件',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'メッセージ、写真、ボイスメモ。ふたりだけの場所';

  @override
  String get togNightRitual => 'おやすみの習慣';

  @override
  String get togBothSaid => 'ふたりともおやすみを言いました 💫';

  @override
  String togSaidTurn(String name) {
    return '$nameがおやすみを言いました。あなたの番です！';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'おやすみのメッセージ、いちばんの瞬間、そしてハグ',
      'other': 'おやすみのメッセージ、いちばんの瞬間、そしてキス',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => 'あなたが好きな100の理由';

  @override
  String get reasonsSpecial => 'あなたが特別な100の理由';

  @override
  String togNewReason(String name) {
    return '$nameからの新しい理由が待っています！';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$nameからの100の理由のうち$num · 毎日ひとつ開きます';
  }

  @override
  String get togLetters => '未来からの手紙';

  @override
  String get togLetterOpened => 'あなた宛ての手紙が開きました！';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '封印された手紙が$countString通あなたを待っています',
      one: '封印された手紙が$countString通あなたを待っています',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return '$nameがあとで開ける手紙を書こう';
  }

  @override
  String get togToUnwrap => '開けるのを待っているサプライズがあります！';

  @override
  String get togSurBody => '秘密のメモ、写真、ほめ言葉、ギフト';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '初めてのチャット、初めての旅行、大切な瞬間のすべて',
      'other': '初めてのチャット、初デート、大切な瞬間のすべて',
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
      other: 'これまでに$countStringつの瞬間',
      one: 'これまでに$countStringつの瞬間',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => '友情の小部屋';

  @override
  String get shrineLove => '愛の小部屋';

  @override
  String togShrineBuilt(String name) {
    return '$nameがあなたの小部屋を作りました ✨';
  }

  @override
  String togShrineBody(String name) {
    return '$nameに捧げる小さな場所';
  }

  @override
  String get alwaysTitle => 'いつも一緒';

  @override
  String get togCalendar => 'ふたりのカレンダー';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '遊び、旅行、誕生日、カウントダウン',
      'other': 'デート、旅行、誕生日、カウントダウン',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => '今日';

  @override
  String get lowTomorrow => '明日';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日後',
      one: '$countString日後',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · 今月はこれまで$n回',
      'other': '$goal · 今週はこれまで$n回',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return '次：$title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '$nameと遊ぶ予定を立てよう。対面でもオンラインでも',
      'other': '$nameとのデートを計画しよう。対面でもオンラインでも',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody => '家事、旅行、予定の共有リスト';

  @override
  String togOpen(String num) {
    return '未完了 $num';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '未完了 $num · あなたの分 $num2';
  }

  @override
  String get insightsTitle => 'ふたりの記録';

  @override
  String get togInsightsBody => '節目、気分、だれが何をしているか';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'ギフト、レストラン、旅行、遊びのアイデア',
      'other': 'ギフト、レストラン、旅行、デートのアイデア',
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
      other: 'かなえたいこと $countStringつ',
      one: 'かなえたいこと $countStringつ',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'ふたりの植物';

  @override
  String togStreak(String num, String num2) {
    return '🔥 $num日連続 · 最高 $num2日';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新着メッセージ$countString件',
      one: '新着メッセージ$countString件',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return '$nameから';
  }

  @override
  String get togReadLetter => '手紙を読む';

  @override
  String togLetterFrom(String name) {
    return '$nameからの手紙が開きました';
  }

  @override
  String get togUnwrap => 'サプライズを開ける';

  @override
  String get togIsToday => '今日です';

  @override
  String get togYourTurn => 'あなたの番です';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$nameとのゲームが$countStringつ待っています',
      one: '$nameとのゲームが$countStringつ待っています',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => '今日の質問に答える';

  @override
  String get togNightBack => 'おやすみを返す';

  @override
  String togAlready(String name) {
    return '$nameはもう言いました';
  }

  @override
  String get togOpenReason => '今日の理由を開く';

  @override
  String togNewOne(String name) {
    return '$nameからの新しい理由';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'あなたのやること $countString件',
      one: 'あなたのやること $countString件',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'ふたりの共有リストにあります';

  @override
  String togSayMiss(String name) {
    return '$nameにどれくらい会いたいか伝えよう';
  }

  @override
  String get togSecond => 'すぐに終わります';

  @override
  String get togForToday => '今日の分';

  @override
  String get togPlay => '遊ぶ';

  @override
  String get togLove => '愛';

  @override
  String get togPlan => '計画';

  @override
  String get togBothPick => 'ふたりともどれくらいか選んで、一緒に公開';

  @override
  String get togWhoMore => '公開されました。どちらがもっと会いたい？';

  @override
  String togWaitDots(String name) {
    return '$nameを待っています…';
  }

  @override
  String togAnswered(String name) {
    return '$nameが答えました。あなたの番です！';
  }

  @override
  String get togHowMiss => 'どれくらい私に会いたい？';

  @override
  String get togCollect => '答えた質問がここに集まります。';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString日連続',
      one: '$countString日連続',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => '連続記録を始める';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最高 $best日 · フリーズ残り$countString',
      one: '最高 $best日 · フリーズ残り$countString',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => '今日ふたりとも何か送るとスタート';

  @override
  String togFreezeCovered(String days) {
    return '❄️ フリーズが$daysを守りました';
  }

  @override
  String commonAnd(String a, String b) {
    return '$aと$b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num日、フリーズで守られました';
  }

  @override
  String plantStreak(String num) {
    return '🔥 $num日連続';
  }

  @override
  String get plantBest => '最高記録';

  @override
  String get plantStage => '段階';

  @override
  String get plantFreezes => '残りのフリーズ';

  @override
  String get plantToday => '今日';

  @override
  String get plantYou => 'あなたが参加';

  @override
  String plantThem(String name) {
    return '$nameが参加';
  }

  @override
  String get plantCounts =>
      '何かを送る、ハートをタップする、今日の質問に答える、どれも数えられます。ふたりとも午前0時までに参加すると1日になります。';

  @override
  String get plantFreezesTitle => '連続記録のフリーズ';

  @override
  String plantRefills(String date) {
    return '$dateに補充';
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
          '毎月フリーズが$countString個もらえます$extra。1日抜けても自動で1つ使われ、連続記録は守られます。使わなかった分は翌月に繰り越せません。',
      one:
          '毎月フリーズが$countString個もらえます$extra。1日抜けても自動で1つ使われ、連続記録は守られます。使わなかった分は翌月に繰り越せません。',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' （Plus なら3個）';

  @override
  String get plantGetMore => 'Plus でフリーズを増やす';

  @override
  String get plantMilestones => '節目';

  @override
  String get commonYear1 => '1年';

  @override
  String plantYears(String num) {
    return '🌸 $num年';
  }

  @override
  String get plantHow => '植物のしくみは？';

  @override
  String get plantThirsty => '植物の元気がありません。今日ふたりとも参加すると元気になります 💧';

  @override
  String get plantBloomKeep => '満開 🌸 ふたりの連続記録を続けよう';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '開花$year年目まで、あと$countString日 🌸',
      one: '開花$year年目まで、あと$countString日 🌸',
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
      other: 'あと$countString日で「$stage」に育ちます',
      one: 'あと$countString日で「$stage」に育ちます',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => '昨日';

  @override
  String plantEnded(String num, String day) {
    return '$num日の連続記録が$day途切れました';
  }

  @override
  String get plantEndedBody =>
      'フリーズが残っていませんでした。植物の大きさはそのまま、最高記録も保存されています。今日ふたりとも参加すると元気になります。';

  @override
  String plantCovered(String day) {
    return 'フリーズが$dayを守りました';
  }

  @override
  String plantCoveredBody(String num) {
    return '何も失っていません。$num日の連続記録は無事です。';
  }

  @override
  String get plantTodayCounts => '今日は達成！';

  @override
  String plantComeBack(String num) {
    return '明日も来て、$num日にしよう。';
  }

  @override
  String get plantBothNeed => 'まだふたりとも参加していません。';

  @override
  String plantTheyIn(String name) {
    return '$nameは参加しました。あなたの番です！';
  }

  @override
  String plantYouIn(String name) {
    return 'あなたは参加済み。$nameを待っています。';
  }

  @override
  String get plantRevive => '今日、植物を元気にしよう';

  @override
  String get plantStart => '今日から連続記録を始めよう';

  @override
  String plantTimeLeft(String time) {
    return '今日の残り $time';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num時間$num2分';
  }

  @override
  String plantM(String num) {
    return '$num分';
  }

  @override
  String plantRisky(String who) {
    return '$who フリーズがありません。今日抜けると、連続記録が途切れます。';
  }

  @override
  String plantSafe(String who) {
    return '$who 今日抜けても、フリーズが自動で使われます。';
  }

  @override
  String get plantG1 => '毎日ふたりとも参加する';

  @override
  String plantG1b(String name) {
    return '写真、メモ、ボイスを送る、ハートをタップする、今日の質問に答える。午前0時までに、あなたと$nameの両方がどれかをすると1日になります。';
  }

  @override
  String get plantG2 => '連続記録は1日に1つ伸びる';

  @override
  String get plantG2b => '同じ日に何回しても増えません。一緒の1日 = +1。';

  @override
  String get plantG3 => '節目で植物が育つ';

  @override
  String get plantG3b => '1、3、7、14、30、60、100日、そして1年（365日）で満開に。小さくなることはありません。';

  @override
  String get plantG4 => '午後8時のお知らせ';

  @override
  String get plantG4b => '連続記録が続いていて、まだ参加していない人がいると、やさしくお知らせします。';

  @override
  String get plantG5 => '1日抜けた？フリーズが助けます';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'フリーズが自動で使われ、連続記録は守られます（その日は伸びません）。毎月3個もらえます。1日に補充され、繰り越しはできません。',
      'other': 'フリーズが自動で使われ、連続記録は守られます（その日は伸びません）。毎月1個（Plus なら3個）もらえます。1日に補充され、繰り越しはできません。',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'フリーズがない？植物の元気がなくなります';

  @override
  String get plantG6b =>
      '連続記録は0に戻り、植物はしおれます。でも枯れることはなく、大きさはそのまま、最高記録も残ります。次の日にふたりで参加すると元気になります。新しい連続記録が次の節目に届くと、また育ちます。';

  @override
  String get plantG7 => '1年を過ぎたら：開花の年';

  @override
  String get plantG7b =>
      '365日で植物は満開になります。そのまま続けると、一緒に過ごした年ごとに開花の年が増えます。730日で2年、1,095日で3年、と続きます。そのたびにふたりに通知が届きます。';

  @override
  String get plantHowTitle => '植物のしくみ';

  @override
  String get plantHowBody => '1日ずつ、ふたりで育てます。';

  @override
  String get commonGotIt => 'わかった';

  @override
  String plantThirstyStage(String stage) {
    return '💧 元気がない$stage';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 満開 · $num年目';
  }

  @override
  String plantStageOf(String num, String stage) {
    return '段階$num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return '予想：$guess';
  }

  @override
  String get gameAnswer5 => '自分についての5つの質問に答える';

  @override
  String gameSwap(String name) {
    return '$nameがあなたの答えを当てます。そのあと交代！';
  }

  @override
  String get gameStart => '新しいゲームを始める';

  @override
  String get gameMine => '自分の質問';

  @override
  String get gameWriteOwn => '自分で質問を作る';

  @override
  String gameWritten(String num) {
    return '$num問作成済み';
  }

  @override
  String get gameSchedule => 'スケジュール';

  @override
  String get gameNone => 'まだゲームはありません。';

  @override
  String get gameAboutYou => 'あなたについて';

  @override
  String gameAbout(String name) {
    return '$nameについて';
  }

  @override
  String get gameYourTurn => 'あなたの番';

  @override
  String get gameScores => 'あなたのスコア';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringゲーム',
      one: '$countStringゲーム',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '全問正解 $num回';
  }

  @override
  String gameYouKnow(String name) {
    return '$nameへの理解度';
  }

  @override
  String gameKnowsYou(String name) {
    return '$nameからの理解度';
  }

  @override
  String get gameSAnswer => '自分について答える';

  @override
  String gameSWaitAnswer(String name) {
    return '$nameの答えを待っています';
  }

  @override
  String gameSGuess(String name) {
    return '$nameの答えを当てる';
  }

  @override
  String gameSWaitGuess(String name) {
    return '$nameの予想を待っています';
  }

  @override
  String gameSScore(String num, String total) {
    return 'スコア $num/$total';
  }

  @override
  String get gameSExpired => '期限切れ · 2日間プレイなし';

  @override
  String get gameSYou => 'あなたが中止しました';

  @override
  String gameSThey(String name) {
    return '$nameが中止しました';
  }

  @override
  String get commonOff => 'オフ';

  @override
  String get commonSoon => 'まもなく';

  @override
  String get commonTomorrow => '明日';

  @override
  String gameNext(String when) {
    return '次：$when';
  }

  @override
  String gameNextAboutYou(String when) {
    return '次：$when · あなたについて';
  }

  @override
  String gameNextAbout(String when, String name) {
    return '次：$when · $nameについて';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 私のことどれくらい知ってる？$nameについてのスコアは$num/$total。$verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 私のことどれくらい知ってる？$nameの私についてのスコアは$num/$total。$verdict';
  }

  @override
  String get gameSent => 'チャットに送りました';

  @override
  String get gameCancelTitle => 'このゲームを中止しますか？';

  @override
  String get gameCancelBody => '誰にもスコアはつきません。新しいゲームはいつでも始められます。';

  @override
  String get gameCancel => 'ゲームを中止';

  @override
  String get gameKeep => '続ける';

  @override
  String get gameNotFound => 'ゲームが見つかりません';

  @override
  String get gameNotFoundBody => '前のペアのゲームかもしれません。';

  @override
  String get gameExpired => 'このゲームは期限切れです';

  @override
  String get gameCancelled => 'ゲームは中止されました';

  @override
  String get commonSending => '送信中…';

  @override
  String get gameGuessesSent => '予想を送りました';

  @override
  String get gameGetting => 'スコアを計算中…';

  @override
  String get gameAllAnswered => '全部答えました';

  @override
  String get gameSendThem => 'このまま送るか、戻って最後の答えを変えられます。';

  @override
  String get gameSendMine => '答えを送る';

  @override
  String get gameChangeLast => '最後の答えを変える';

  @override
  String gameAsked(String name) {
    return '$nameからの質問 ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$nameならなんて答える？';
  }

  @override
  String get gamePrev => '前の質問';

  @override
  String gameLeaveGuess(String name) {
    return '離れても大丈夫、ゲームはそのままです。$nameが予想したらお知らせします。';
  }

  @override
  String get gameLeaveTurn => '離れても大丈夫、ゲームはそのままです。あなたが予想する番になったらお知らせします。';

  @override
  String get gameLeave => 'いったん離れる';

  @override
  String gameV1(String emoji) {
    return '運命の相手！ $emoji';
  }

  @override
  String get gameV2 => 'ほぼ完璧 ✨';

  @override
  String get gameV3 => 'かなりいい感じ 😊';

  @override
  String get gameV4 => 'もっと知れるね 😅';

  @override
  String get gameV5 => 'じっくり話そう 🙈';

  @override
  String get gameYouScored => 'あなたのスコア';

  @override
  String gameTheyScored(String name) {
    return '$nameのスコア';
  }

  @override
  String get gameAnswers => '答え';

  @override
  String get gameShare => '結果を共有';

  @override
  String gameShareText(String link) {
    return 'お互いをどれくらい知ってる？カップルと親友のアプリ Duosy で遊んだよ。大切な人と試してみて：$link';
  }

  @override
  String get gameToChat => 'チャットに送る';

  @override
  String get gameAgain => 'もう一度遊ぶ（答えるのはあなた）';

  @override
  String get gsWhich => 'どの質問にする？';

  @override
  String get gsGuesses => '相手があなたの答えを当てます。';

  @override
  String get gs5of100 => '用意された100問から5問、毎回新しい質問';

  @override
  String get gsWriteFirst => '先に自分の質問を作りましょう';

  @override
  String get gsUpTo5 => '自分の質問を5問まで選ぶと、残りはこちらで用意します';

  @override
  String get gs2plus3 => '自分の2問 + 用意された3問';

  @override
  String get gsWriteOne => '先に自分の質問を1つ作りましょう';

  @override
  String gsPickUpTo(String num) {
    return '$num問まで選ぶ';
  }

  @override
  String gsPicked(String num, String num2) {
    return '$num問選択 · 用意された$num2問を足して5問';
  }

  @override
  String get gsPicked5 => '5問選択 · 全部自分の質問';

  @override
  String get gsPickOne => '1つ以上選んでください';

  @override
  String get gsStart => 'ゲームを始める';

  @override
  String get gsNew => '新しい質問';

  @override
  String get gsAskSelf => '自分についての質問';

  @override
  String gsAskSelfBody(String name) {
    return '自分だけが答えを知っている質問を作りましょう。ゲームで$nameが当てます。';
  }

  @override
  String gsOnlyYou(String name) {
    return '見えるのはあなただけ。$nameにはゲームで出てきます。';
  }

  @override
  String get gsTapTrue => 'あなたに当てはまる答えをタップ';

  @override
  String get gsWriteQ => '質問を書いてください';

  @override
  String get gsFillAll => 'すべての選択肢を入力してください';

  @override
  String get gsTapAnswer => 'あなたに当てはまる答えをタップ';

  @override
  String get gsDelete => 'この質問を削除しますか？';

  @override
  String get gsDeleteBody => 'もうゲームには出てきません。';

  @override
  String get gsEdit => '質問を編集';

  @override
  String get gsIdea => 'ヒントがほしい？タップしてみて';

  @override
  String get gsQuestion => '質問';

  @override
  String get gsOptions => '選択肢 · 当てはまるものをタップ';

  @override
  String gsHasToGuess(String name) {
    return '$nameが当てます。';
  }

  @override
  String get gsAddOption => '選択肢を追加';

  @override
  String get gsAdd => '質問を追加';

  @override
  String get gsPickDay => '曜日を1つ以上選んでください';

  @override
  String gsWillArrive(String days, String time) {
    return '$daysの$timeにゲームが届きます';
  }

  @override
  String get gsOff => 'スケジュールをオフにしました';

  @override
  String get gsTitle => 'ゲームのスケジュール';

  @override
  String get gsAuto => 'ゲームを自動で送る';

  @override
  String gsTurns(String name) {
    return '交代で：あなたについて、次は$nameについて。';
  }

  @override
  String get gsDays => '曜日';

  @override
  String get gsEveryDay => '毎日';

  @override
  String get gsTime => '時刻';

  @override
  String get commonChange => '変更';

  @override
  String get gsQuestions => '質問';

  @override
  String get gs5short => '用意された100問から5問';

  @override
  String get gsEach => 'それぞれの自作の質問（なければ用意された質問）';

  @override
  String get gs2their => '自作の2問 + 用意された3問';

  @override
  String get gsWaits => '前のゲームが終わるまで、新しいゲームは始まりません。';

  @override
  String get gsMyAnswer => 'これが私の答え';

  @override
  String gsOption(String num) {
    return '選択肢$num';
  }

  @override
  String get gsRemoveOption => '選択肢を削除';

  @override
  String get missTitle => '会いたいメーター';

  @override
  String get missPast => 'これまでの日';

  @override
  String missHow(String name) {
    return '今日はどれくらい$nameに会いたい？';
  }

  @override
  String missAlready(String name) {
    return '$nameはもう答えました 👀 あなたの番です！';
  }

  @override
  String missSecret(String name) {
    return '$nameが答えるまで、あなたの答えは秘密です';
  }

  @override
  String get missLock => 'これで決める';

  @override
  String missLocked(String num, String emoji) {
    return '決定：$num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return '$nameの答えを待っています。結果はふたり同時に見られます。';
  }

  @override
  String missSync(String emoji) {
    return 'ぴったり同じ $emoji 同じくらい会いたいみたい。';
  }

  @override
  String missWin(String name) {
    return '今回はあなたの勝ち。$nameにもっと会いたいのはあなた 🥺';
  }

  @override
  String missTheyMore(String name) {
    return '今日は$nameのほうがもっと会いたいみたい 🥺';
  }

  @override
  String get missIn => '結果が出ました！';

  @override
  String get missTomorrow => '明日また新しいラウンドをしよう';

  @override
  String missPillYou(String num, String emoji) {
    return 'あなた $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return '$num年目';
  }

  @override
  String qDay(String num) {
    return '$num日目';
  }

  @override
  String qDayOf(String num, String total) {
    return '$total日中 $num日目';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return '$num年目 · $total日中 $num2日目';
  }

  @override
  String qCount(String num) {
    return '$num問';
  }

  @override
  String get qUpdated => '答えを更新しました';

  @override
  String qShare(String emoji, String link) {
    return 'Duosy の今日の質問 $emoji\nカップルと親友のアプリです。毎日新しい質問が届いて、ふたりとも答えるとお互いの答えが見られます。大切な人と試してみて：$link';
  }

  @override
  String get qChangePack => '質問パックを変更';

  @override
  String get qStillOpen => '昨日の質問がまだ開いています';

  @override
  String get qOfDay => '今日の質問';

  @override
  String qEarlier(String name) {
    return '$nameはもう答えています。答えると見られます';
  }

  @override
  String qAnswered(String name) {
    return '$nameが答えました。答えると見られます';
  }

  @override
  String get qHint => 'あなたの答え… ふたりとも答えると公開されます';

  @override
  String get qUpdate => '答えを更新';

  @override
  String get qEditMine => '答えを編集';

  @override
  String qNudge(String name) {
    return '$nameをつつく';
  }

  @override
  String qNudged(String name, String emoji) {
    return '$nameをつつきました $emoji';
  }

  @override
  String qReacted(String emoji) {
    return '$emojiでリアクションしました';
  }

  @override
  String get qShareCard => 'このカードを共有';

  @override
  String get qStayOpen => '答えていない質問は、数日間開いたままです。';

  @override
  String get qArrives => '毎朝、新しい質問が届きます。';

  @override
  String qReact(String emoji) {
    return '$emojiでリアクション';
  }

  @override
  String get qNoPast => 'これまでの質問はまだありません';

  @override
  String get qNoPastBody => '毎日一緒に答えて、コレクションを作りましょう。';

  @override
  String get q18 => '18歳以上ですか？';

  @override
  String get q18Body => '「ちょっと大人」パックには成人向けの質問が含まれます。';

  @override
  String get q18Ok => '18歳以上です';

  @override
  String qConfirmToo(String name) {
    return '$nameの確認も必要です';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '「$pack」は成人向けなので、ふたりとも18歳以上であることを確認します。$nameにも選ぶようお願いします。';
  }

  @override
  String qAsk(String name) {
    return '$nameに聞く';
  }

  @override
  String qAskedNow(String name) {
    return '$nameに聞きました 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$nameが確認しました。もう一度「$pack」を選んでください。';
  }

  @override
  String qNight(String name) {
    return '$nameは今、夜です。相手の朝にもう一度どうぞ。';
  }

  @override
  String qAlreadyAsked(String name) {
    return '今日はもう$nameに聞きました。';
  }

  @override
  String qPackNext(String pack) {
    return '次の質問から「$pack」が始まります';
  }

  @override
  String qPackOn(String pack) {
    return '「$pack」パックを選びました';
  }

  @override
  String get qPacks => '質問パック';

  @override
  String get qPacksBody => 'ふたりに届く質問の種類';

  @override
  String get gnTitle => 'おやすみ';

  @override
  String get gnSweet => 'ふたりともいい夢を 💫';

  @override
  String get gnTime => 'おやすみの時間です';

  @override
  String get gnBoth => '今夜はふたりともおやすみを言いました。';

  @override
  String gnShare(String name) {
    return '今日いちばんよかったことを$nameに伝えましょう。';
  }

  @override
  String get gnEarly => '夜の習慣ですが、早めにおやすみを言ってもかまいません。';

  @override
  String gnNotYet(String name) {
    return '$nameはまだおやすみを言っていません';
  }

  @override
  String gnWaiting(String name) {
    return '$nameのおやすみを待っています…';
  }

  @override
  String get gnPast => 'これまでの夜';

  @override
  String get gnP1 => 'いい夢を 💤';

  @override
  String get gnP2 => 'おやすみ、親友 🌙';

  @override
  String get gnP3 => 'おやすみ、大好きだよ 🌙';

  @override
  String get gnP4 => '明日が楽しみ ✨';

  @override
  String get gnP5 => 'ぐっすり眠ってね 🧸';

  @override
  String get gnMic => 'ボイスメモを録音するにはマイクを許可してください';

  @override
  String get gnNoRecord => '録音を開始できませんでした';

  @override
  String get gnSent => 'おやすみを送りました 🌙';

  @override
  String get gnYours => 'あなたのおやすみ';

  @override
  String gnFor(String name) {
    return '$nameへのおやすみメッセージ';
  }

  @override
  String get gnBest => '今日いちばんの瞬間';

  @override
  String get gnSmile => '今日、笑顔になったこと';

  @override
  String get gnRemoveVoice => 'ボイスメモを外す';

  @override
  String get gnVoice => 'ボイスメモ';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'ハグ付き $emoji',
      'other': 'キス付き $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'おやすみのハグを添える',
      'other': 'おやすみのキスを添える',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'おやすみを言う';

  @override
  String get gnBestMoment => '✨ いちばんの瞬間';

  @override
  String get rsByYou => 'あなたが書いた理由';

  @override
  String get rsNone => 'まだ理由はありません';

  @override
  String rsNoneBody(String name) {
    return '$nameがあなたへの理由を書くと、毎日ひとつここで開きます。';
  }

  @override
  String get rsSoFar => 'これまでに届いた理由';

  @override
  String rsOf(String num, String total) {
    return '$totalの理由のうち$num';
  }

  @override
  String rsMore(String name) {
    return '$nameはまだ書き続けます ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '残り$num · 次は$when';
  }

  @override
  String rsHere(String num) {
    return '理由 #$num が届きました！';
  }

  @override
  String get rsTap => 'タップして開く';

  @override
  String get rsI1 => 'あなたの…なところ';

  @override
  String get rsI2 => 'あなたはいつも…';

  @override
  String get rsI3 => 'あなたが…する時が好き';

  @override
  String get rsI4 => 'あなたといると…';

  @override
  String get rsI5 => 'あなたにしか…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$whenに$nameに届きます $emoji';
  }

  @override
  String get rsFirst => '最初の理由を書く';

  @override
  String rsFirstBody(String name) {
    return '100まで、好きなだけ追加できます。$nameに毎朝ひとつ届きます。';
  }

  @override
  String get rsAdd => '理由を追加';

  @override
  String get rsDelete => 'この理由を削除しますか？';

  @override
  String rsDeleteBody(String name) {
    return '$nameには届きません。';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return '$totalのうち$numを作成 · $nameが$num2を読みました';
  }

  @override
  String rsRead(String name) {
    return '$nameが読みました ✓';
  }

  @override
  String get rsDelivered => '配信済み、まだ読まれていません';

  @override
  String rsNumber(String num) {
    return '理由 #$num';
  }

  @override
  String get rsWhy => 'どんなところが特別？';

  @override
  String get rsAddBtn => '理由を追加';

  @override
  String shFor(String name) {
    return '$nameへ';
  }

  @override
  String shMade(String name) {
    return '$nameがあなたのために作りました';
  }

  @override
  String shBestie(String name) {
    return '親友の$nameへ';
  }

  @override
  String shWithLove(String name) {
    return '$nameへ、愛をこめて';
  }

  @override
  String shNotBuilt(String name) {
    return '$nameはまだあなたの小部屋を作っていません';
  }

  @override
  String get shBuildHint => '先に相手の小部屋を作りましょう。気づいてくれるかも 😉';

  @override
  String get shBuild => '相手の小部屋を作る';

  @override
  String get shFavTitle => '好きなもの';

  @override
  String get shFavSub => '相手のどんなこと？';

  @override
  String shFav(String thing) {
    return '好きな$thing';
  }

  @override
  String shTheirFav(String thing) {
    return '相手の好きな$thing';
  }

  @override
  String get shWriteHere => 'ここに書く';

  @override
  String get shMessage => '相手へのメッセージ';

  @override
  String get shHeart => '心からのひとこと';

  @override
  String get shName => '小部屋に名前を付ける';

  @override
  String get shRemovePhoto => 'この写真を外しますか？';

  @override
  String get shLeaves => '小部屋から外れます。';

  @override
  String get commonRemove => '外す';

  @override
  String get commonPhotos => '写真';

  @override
  String shAddUpTo(String num) {
    return '相手の写真を$num枚まで追加';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '写真 $num/$total枚';
  }

  @override
  String get shFavs => '好きなもの';

  @override
  String get shFavsBody => '相手の好きな曲、食べ物、場所…';

  @override
  String get shMessages => 'メッセージ';

  @override
  String get shMessagesBody => 'いつでも読める小さなメッセージを残そう';

  @override
  String get shMemories => '共有した思い出';

  @override
  String get shMemoriesBody => 'お互いに送ったお気に入りの思い出をピン留め';

  @override
  String get shLongPress => '長押しで外せます。相手はこの小部屋を「あなたから」のタブで見られます。';

  @override
  String get shNoPhotos => '写真はまだありません';

  @override
  String get shNoMessages => 'メッセージはまだありません';

  @override
  String get shNoPinned => 'ピン留めした思い出はまだありません';

  @override
  String get commonRename => '名前を変更';

  @override
  String shTheme(String name) {
    return '$nameのテーマ';
  }

  @override
  String get shPin => '思い出をピン留め';

  @override
  String get shPinBody => 'お互いに送ったものから選びましょう';

  @override
  String get shNoMemories => '思い出はまだありません';

  @override
  String get inOnDuosy => 'Duosy で';

  @override
  String get inTogether => '一緒に';

  @override
  String get inFriendship => '友達として';

  @override
  String get tallyTogether => '一緒に';

  @override
  String get tallyFriends => '友達として';

  @override
  String get inWeeks => '一緒に過ごした時間、週ごと';

  @override
  String get inWho => 'だれが何をしている？';

  @override
  String get inMood => '気分、この2週間';

  @override
  String get inNumbers => '数字で見る';

  @override
  String get inMoments => '心に残る瞬間';

  @override
  String inStreak(String num, String num2) {
    return '$num日連続 · 最高 $num2日';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ハートタップ $countString回',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ラブタップ $countString回',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Duosy でつながった日';

  @override
  String get inFirstPhoto => '最初の写真';

  @override
  String get inSendOne => '送ってみよう！';

  @override
  String get in7 => '7日連続';

  @override
  String get in30 => '30日連続';

  @override
  String get in100 => '100日連続';

  @override
  String get inYear => 'まる1年';

  @override
  String get inBloom => '満開！';

  @override
  String get in100Mem => '共有した思い出100個';

  @override
  String get inFirstHang => '初めての遊びを計画して実現';

  @override
  String get inFirstDate => '初めてのデートを計画して実現';

  @override
  String get inPlanOne => '計画しよう';

  @override
  String get inFirstLetter => '最初の手紙を開封';

  @override
  String get inWriteOne => '書いてみよう';

  @override
  String get in25 => '25の理由を公開';

  @override
  String get in50 => '今日の質問50問';

  @override
  String inReached(String num, String total) {
    return '$totalのうち$numを達成';
  }

  @override
  String get inOffline => 'インターネットが必要です。接続を確認してから、タップして再試行してください。';

  @override
  String get inCounting => '集計中';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '8週間で$countString件を共有',
      one: '8週間で$countString件を共有',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': '写真、メモ、メッセージ、手紙、おやすみ、終えたやること',
      'other': '写真、メモ、メッセージ、ラブレター、おやすみ、終えたやること',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name：$num';
  }

  @override
  String get inW1 => '写真とメモ';

  @override
  String get inW2 => 'チャットのメッセージ';

  @override
  String get inW3 => '理由、手紙、サプライズ';

  @override
  String get inW4 => 'おやすみ';

  @override
  String get inW5 => '終えたやること';

  @override
  String get inWNone => '何か共有すると、だれが何をしているかここでわかります。';

  @override
  String get inMoodNone => '毎日気分を設定すると、ここに変化が表示されます 😊';

  @override
  String inCommonYou(String mood) {
    return 'あなたのいちばん多い気分：$mood';
  }

  @override
  String inCommon(String name, String mood) {
    return '$nameのいちばん多い気分：$mood';
  }

  @override
  String get inN1 => '写真、メモ、落書き';

  @override
  String get inN2 => 'ハートタップ';

  @override
  String get inN3 => 'ラブタップ';

  @override
  String get inN4 => '一緒に答えた質問';

  @override
  String get inN5 => 'クイズの平均スコア';

  @override
  String inN6(String name) {
    return '会いたいメーター（あなた · $name）';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · 平均 $avg ❤️';
  }

  @override
  String get inN7 => 'ふたりともおやすみを言った夜';

  @override
  String get inN8 => '理由、手紙、サプライズ';

  @override
  String get inMomentsNone => '写真にリアクションしたり、ふたりの歩みに瞬間を追加したりすると、ここに表示されます。';

  @override
  String get clSpeaker => 'スピーカー';

  @override
  String get clPhone => '受話口';

  @override
  String get clHeadphones => 'ヘッドホン';

  @override
  String clBusy(String name) {
    return '$nameは通話中です';
  }

  @override
  String clLeft(String time) {
    return '今日の残り $time';
  }

  @override
  String get clGoChat => 'チャットへ（通話は続きます）';

  @override
  String clOffline(String name) {
    return '$nameの端末はオフラインかもしれません';
  }

  @override
  String clMuted(String name) {
    return '$nameがミュート中';
  }

  @override
  String get clWeakYou => 'あなたの接続が不安定です';

  @override
  String clWeak(String name) {
    return '$nameの接続が不安定です';
  }

  @override
  String get clSettings => '設定を開く';

  @override
  String get clPath => '権限 › マイク › 許可';

  @override
  String get clUnmute => 'ミュート解除';

  @override
  String get clMute => 'ミュート';

  @override
  String get clEnd => '終了';

  @override
  String get haOff => 'Duosy の通知がオフなので、着信音が鳴りません。オンにすると、着信が画面の上に表示されます。';

  @override
  String get haFull =>
      '着信を画面の一番上やロック画面に表示するには、Android の許可が必要です。Duosy の「全画面通知を許可」をオンにしてください。';

  @override
  String get haQuiet => '着信が静かに届く設定になっています。「着信」でポップアップをオンにしてください（または「緊急」に設定）。';

  @override
  String get haFloat =>
      'この端末では、許可するまで新しいアプリはポップアップできません。「着信」で「フローティング通知」／「バナー」（とロック画面）をオンにすると、着信が上に表示されます。';

  @override
  String get haFine =>
      '着信はもう画面の上に表示されるはずです。表示されなかった場合は、Duosy の通知設定で「着信」を確認してください。';

  @override
  String get haTitle => '着信をポップアップ表示';

  @override
  String get haHint => '設定 › 通知 › Duosy › 着信 を開く';

  @override
  String ocSemantics(String name, String status) {
    return '$nameとの通話、$status。タップして通話に戻る。';
  }

  @override
  String get ocTap => 'タップして戻る';

  @override
  String get pwCalls => '1日1時間の通話';

  @override
  String get pwPhotos => '写真・メモ・落書きが無制限';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'すべての質問パック（深い話、遠距離、ちょっと大人）',
      'other': 'すべての質問パック（深い話、遠距離）',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'カウントダウンが無制限';

  @override
  String get pwMemories => 'すべての思い出を、ずっと';

  @override
  String get pwThemes => 'すべてのウィジェットテーマとステッカーパック';

  @override
  String get pwFreezes => '月3個の連続記録フリーズ';

  @override
  String get pwH1 => '毎日お互いの声を聞こう';

  @override
  String get pwH2 => '想いをもっと届けよう';

  @override
  String get pwH3 => 'すべてをカウントダウン';

  @override
  String get pwH4 => 'すべての思い出を残そう';

  @override
  String get pwH5 => 'すべての質問パックを開こう';

  @override
  String get pwH6 => '自分だけのウィジェットに';

  @override
  String pwWelcome(String name) {
    return 'Duosy Plus へようこそ ✨ $nameも使えます';
  }

  @override
  String pwOne(String name) {
    return 'ひとつの購読で、あなたと$nameのふたり分。';
  }

  @override
  String get pwYearly => '年額';

  @override
  String get pwPerYear => '/ 年';

  @override
  String pwNote(String price) {
    return '$price / 月 · 50%お得';
  }

  @override
  String get pwBest => 'いちばんお得';

  @override
  String get pwMonthly => '月額';

  @override
  String get pwPerMonth => '/ 月';

  @override
  String get pwCancel => 'いつでも解約できます';

  @override
  String pwHave(String name, String emoji) {
    return 'あなたと$nameは Duosy Plus を利用中です $emoji';
  }

  @override
  String get pwManage => '購読を管理';

  @override
  String get pwDemoTurnOff => 'デモ：Plusをオフにする';

  @override
  String get pwSubscribe => '購読する';

  @override
  String pwPriceYear(String price) {
    return '$price/年。Google Play でいつでも解約できます。';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/月。Google Play でいつでも解約できます。';
  }

  @override
  String get pwRestoring => '購入を復元しています…';

  @override
  String get pwRestore => '購入を復元';

  @override
  String get pwOn => 'Plus はオンです';

  @override
  String get lkOffPin => 'ロックをオフにするには PIN を入力してください';

  @override
  String get lkOff => 'アプリロックをオフにしました';

  @override
  String get lkOn => 'アプリロックをオンにしました';

  @override
  String get lkNow => '現在の PIN を入力';

  @override
  String get lkChanged => 'PIN を変更しました';

  @override
  String get lkTitle => 'アプリロック';

  @override
  String get lkLock => 'Duosy をロック';

  @override
  String get lkAsk => 'この端末で開くときに PIN を求めます';

  @override
  String get lkFinger => '指紋または顔';

  @override
  String get lkQuicker => 'PIN より速く開けます。PIN もそのまま使えます';

  @override
  String get lkChange => 'PIN を変更';

  @override
  String get lkAgain => '離れてから再び求めるまで';

  @override
  String get lkRight => 'すぐに';

  @override
  String get lkWidgets =>
      'ウィジェットと通知は、ホーム画面とロック画面に引き続き表示されます。PIN をお忘れですか？もう一度ログインするとロックがオフになります。';

  @override
  String lkTooMany(String time) {
    return '試行回数が多すぎます。$time後にもう一度お試しください。';
  }

  @override
  String get lkWrong => 'PIN が違います';

  @override
  String get lkChoose => 'PIN を決める';

  @override
  String get lkOnce => 'もう一度入力';

  @override
  String get lk4 => '覚えやすい4桁の数字';

  @override
  String get lkSure => '念のための確認です';

  @override
  String get lkNoMatch => '一致しませんでした。もう一度 PIN を決めてください。';

  @override
  String get lkOpen => 'Duosy を開く';

  @override
  String get lkLocked => 'Duosy はロックされています';

  @override
  String get lkEnter => 'PIN を入力';

  @override
  String get lkForgot => 'PIN をお忘れですか？';

  @override
  String get lkForgotYour => 'PIN をお忘れですか？';

  @override
  String get lkForgotBody =>
      'ログアウトしてから、もう一度同じアカウントでログインしてください。ロックがオフになり、共有したものは何も失われません。';

  @override
  String lkTyped(String num, String total) {
    return '$total桁中$num桁入力済み';
  }

  @override
  String get lkUseFinger => '指紋または顔を使う';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString秒',
      one: '$countString秒',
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
      other: '$countString分',
      one: '$countString分',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => '1日目';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日間$what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return '植物、段階$num';
  }

  @override
  String plantArtWilted(String num) {
    return '植物、段階$num、しおれています';
  }

  @override
  String get relToCouple => 'カップルに切り替えますか？';

  @override
  String get relToFriends => '親友に切り替えますか？';

  @override
  String relSwitchBody(String name) {
    return 'ふたりとも変わります：色、質問パック、アプリがふたりを呼ぶ言い方。$nameにも表示されます。';
  }

  @override
  String get relSwitch => '切り替える';

  @override
  String get relNowCouple => 'カップルになりました 💑';

  @override
  String get relNowFriends => '親友になりました 👯';

  @override
  String get relTogetherSince => '付き合った日';

  @override
  String get relFriendsSince => '友達になった日';

  @override
  String get relDateSaved => '日付を保存しました';

  @override
  String get relAnniversary => 'ふたりの記念日';

  @override
  String get relFriendiversary => '友達記念日';

  @override
  String get relAdded => 'カウントダウンに追加しました 📅';

  @override
  String get relTitle => 'ふたりの関係';

  @override
  String relYouAnd(String name) {
    return 'あなたと$name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': '今日から一緒',
      'other': '今日から友達',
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
      other: '一緒になって$countString日',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '友達になって$countString日',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return '$dateにつながりました';
  }

  @override
  String get relType => '関係の種類';

  @override
  String get relCouple => 'カップル';

  @override
  String get relBestFriends => '親友';

  @override
  String relShared(String name) {
    return '$nameと共有されます。色、質問パック、Duosy がふたりを呼ぶ言い方が決まります。';
  }

  @override
  String relIsMy(String name) {
    return '$nameは私の…';
  }

  @override
  String relNotPicked(String name) {
    return '$nameはまだあなたの呼び方を選んでいません。';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$nameにとってあなたは$label $emoji';
  }

  @override
  String get relNickname => 'ニックネーム';

  @override
  String get relTheirNick => '相手のニックネーム';

  @override
  String get relRemoveNick => 'ニックネームを外す';

  @override
  String get relNickRemoved => 'ニックネームを外しました';

  @override
  String get relNickSaved => 'ニックネームを保存しました';

  @override
  String get relSaveNick => 'ニックネームを保存';

  @override
  String get relOnlyYou => '見えるのはあなただけ。あなたのアプリとウィジェットで、相手の名前の代わりに表示されます。';

  @override
  String get relAddDate => '付き合った日を追加';

  @override
  String get relRemoveDate => '日付を外す';

  @override
  String get relDateRemoved => '日付を外しました';

  @override
  String get relCountAnn => '記念日までカウントダウン';

  @override
  String get relCountFr => '友達記念日までカウントダウン';

  @override
  String relConnectedOn(String date) {
    return '$dateに Duosy でつながりました。';
  }

  @override
  String get relConnection => 'つながり';

  @override
  String relUnpairQ(String name) {
    return '$nameとのペアを解除しますか？';
  }

  @override
  String relUnpairBody(String name) {
    return '共有した思い出、質問、カウントダウン、植物は7日後に削除されます。それまでは、ふたりとも書き出すことも、もう一度ペアになってすべて残すこともできます。$nameに通知されます。';
  }

  @override
  String get relUnpair => 'ペアを解除';

  @override
  String relUnpairFrom(String name) {
    return '$nameとのペアを解除';
  }

  @override
  String get relUnpairWhat => '共有した思い出、質問、カウントダウン、植物が削除されます';

  @override
  String get ppProfile => 'プロフィール';

  @override
  String get ppNot => 'つながっていません';

  @override
  String get ppNotBody => '相手とつながると、プロフィールが見られます。';

  @override
  String get ppPhoto => 'プロフィール写真';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji あなたの$label';
  }

  @override
  String ppCallsYou(String label) {
    return '相手にとってあなたは$label';
  }

  @override
  String get ppCoupleChip => '💞 カップル';

  @override
  String get ppFriendsChip => '✨ 親友';

  @override
  String get ppMessage => 'メッセージ';

  @override
  String get ppCall => '通話';

  @override
  String get ppSnap => 'スナップを送る';

  @override
  String get ppLove => '愛を送る';

  @override
  String ppHow(String name) {
    return '$nameの様子';
  }

  @override
  String get ppNoMood => '今日の気分はなし';

  @override
  String get ppNotSet => 'まだ設定していません';

  @override
  String ppSet(String when) {
    return '$whenに設定';
  }

  @override
  String get ppYouTwo => 'ふたりのこと';

  @override
  String ppSince(String date) {
    return '$dateから';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return '$num日連続 · 最高 $num2日';
  }

  @override
  String ppStreakYet(String num) {
    return '$num日連続 · 最高記録を更新中';
  }

  @override
  String ppLast(String date) {
    return '最後に会った日 $date';
  }

  @override
  String get ppNick => 'ニックネームとお互いの呼び方';

  @override
  String get ppInSettings => 'ふたりの関係の設定で';

  @override
  String get ppSameTime => 'あなたと同じ時刻';

  @override
  String ppH(String num) {
    return '$num時間';
  }

  @override
  String ppMin(String num) {
    return '$num分';
  }

  @override
  String ppAhead(String span) {
    return 'あなたより$span進んでいます';
  }

  @override
  String ppBehind(String span) {
    return 'あなたより$span遅れています';
  }

  @override
  String ppIts(String time) {
    return '相手の時刻は$time';
  }

  @override
  String ppStatus(String when) {
    return 'ステータス · $when';
  }

  @override
  String mdSee(String name) {
    return '$nameに表示されました';
  }

  @override
  String get mdTitle => '気分とステータス';

  @override
  String mdTheirs(String name, String mood) {
    return '$nameの気分：$mood';
  }

  @override
  String get mdHow => '今どんな気分？';

  @override
  String get mdStatus => 'ステータス';

  @override
  String get mdUpTo => '何をしてる？';

  @override
  String get commonClear => '消す';

  @override
  String mdShare(String name) {
    return '$nameに伝える';
  }

  @override
  String get alWhen => '最後に会ったのはいつ？';

  @override
  String alSaved(String emoji) {
    return '保存しました $emoji';
  }

  @override
  String alTell(String name) {
    return '最後に$nameに会った日を教えてください。ウィジェットが時間を数えます。';
  }

  @override
  String alLast(String when) {
    return '最後に会った日 $when';
  }

  @override
  String alNow(String emoji) {
    return '今、一緒にいます $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return '一瞬一瞬を楽しんで $emoji';
  }

  @override
  String get alPick => '最後に会った日時を選ぶ';

  @override
  String get alShows => '表示されるもの';

  @override
  String get alS1 => 'ふたりが保存した思い出の写真を、毎日1枚';

  @override
  String alS2(String name) {
    return '今日の素敵なひとこと、または$nameからの最新のタップメッセージ';
  }

  @override
  String get alS3 => '最後に会ってからの時間';

  @override
  String get wdAdd => 'ホーム画面に追加';

  @override
  String get alPath => 'ホーム画面を長押し → ウィジェット → Duosy → いつも一緒';

  @override
  String alChip(String emoji) {
    return '$emoji いつも一緒';
  }

  @override
  String get asNever => '最後に会ったのは？';

  @override
  String asNow(String emoji) {
    return '今、一緒 $emoji';
  }

  @override
  String asHours(String num) {
    return '$num時間前に会いました';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '会ってから$countString日',
      one: '会ってから$countString日',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$titleがホーム画面にあります $emoji';
  }

  @override
  String get wdTheme => 'テーマ';

  @override
  String wdUnlock(String name) {
    return 'Plus で$nameを使う';
  }

  @override
  String get wdAd => '広告を見て24時間試す';

  @override
  String wdTrying(String name, String emoji) {
    return '$nameを24時間お試し中 $emoji';
  }

  @override
  String wdUse(String name) {
    return '$nameをウィジェットに使う';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'ウィジェットが$nameになりました $emoji';
  }

  @override
  String get wdHelp => 'ウィジェットのヘルプ';

  @override
  String wdOnYour(String name) {
    return '$nameをホーム画面に';
  }

  @override
  String get wdTapSizes => 'ウィジェットをタップするとサイズ、+ で追加';

  @override
  String get wdLatest => '最新の写真';

  @override
  String get wdLove => 'ラブフォト';

  @override
  String wdLatestBody(String name) {
    return '$nameからの最新の写真、メモ、落書き';
  }

  @override
  String get wdCountdown => 'カウントダウン';

  @override
  String get wdCountBody => '一緒になれるまでの日数';

  @override
  String get wdStreakPlant => '連続記録の植物';

  @override
  String get wdLovePlant => '愛の植物';

  @override
  String get wdPlantBody => 'ふたりの植物と連続記録';

  @override
  String get wdAlwaysBody => '思い出、素敵なひとこと、離れている時間';

  @override
  String get wdAdded => '追加済み';

  @override
  String wdSizes(String num) {
    return '$numサイズ';
  }

  @override
  String wdIsAdded(String title) {
    return '$titleは追加済みです';
  }

  @override
  String wdAddNamed(String title) {
    return '$titleを追加';
  }

  @override
  String wdWaiting(String name) {
    return '$nameの最初の写真を待っています';
  }

  @override
  String get wdAddDate => '日付を追加';

  @override
  String get wdToday => '今日！';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '日、$titleまで',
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
      other: '日',
      one: '日',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 1日目';

  @override
  String get wdThinking => '想ってるよ 💭';

  @override
  String get wdNextUp => '🎉 次の予定';

  @override
  String get wdNextDate => '💕 次のデート';

  @override
  String get wdOurStreak => '🌱 ふたりの連続記録の植物';

  @override
  String get wdOurLove => '🌱 ふたりの愛の植物';

  @override
  String get wdStartStreak => '今日から連続記録を始めよう 🌱';

  @override
  String get wdNeeds => '愛が必要みたい 💧';

  @override
  String get wdAtSize => 'このサイズで追加しました。大きさを変えるには、ホーム画面で長押しします。';

  @override
  String wdAddedSize(String size) {
    return '$sizeを追加しました。長押しして端をドラッグしてください。';
  }

  @override
  String get wdAnother => 'もうひとつ追加';

  @override
  String get wdHow => '追加のしかた';

  @override
  String wdDrop(String title) {
    return '「$title」を好きな場所に';
  }

  @override
  String get wdSetMet => '最後に会った日を設定';

  @override
  String get ugTime => 'アップデートの時間です';

  @override
  String get ugBody =>
      'この Duosy は古すぎて、相手と歩調を合わせられません。続けるにはアップデートしてください。共有したものはすべて無事です。';

  @override
  String get ugUpdate => 'Duosy をアップデート';

  @override
  String get uiLoading => '読み込み中';

  @override
  String get uiOffline => 'オフラインです · 送ったものは接続が戻ると届きます';

  @override
  String get uiOnline => 'オンラインに戻りました';

  @override
  String get uiHide => 'これを隠す';

  @override
  String get uiNotNow => '今はしない';

  @override
  String uiOf(String num, String total) {
    return '$totalのうち$num完了';
  }

  @override
  String get wdOnHomeShort => 'ホーム画面にあります';

  @override
  String get appTagline => 'カップルと親友のためのアプリ';

  @override
  String get ntPerson => '相手';

  @override
  String ntCallWith(String name) {
    return '$nameとの通話';
  }

  @override
  String get ntMissedCall => '不在着信';

  @override
  String get ntCallBack => 'かけ直す';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新着メッセージ$countString件',
      one: '新着メッセージ$countString件',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => '秘密のファン 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$nameからメモが届きました',
      'doodle': '$nameから落書きが届きました',
      'location': '$nameから今いる場所が届きました',
      'other': '$nameから写真が届きました',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '秘密のファンからメモが届きました 🕵️',
      'doodle': '秘密のファンから落書きが届きました 🕵️',
      'location': '秘密のファンから今いる場所が届きました 🕵️',
      'other': '秘密のファンから写真が届きました 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'ホーム画面に表示されています';

  @override
  String get ntTapOneBack => 'タップしてお返しする';

  @override
  String get ntTapBack => 'タップを返して伝えよう。';

  @override
  String get ntRevealed => '答えが公開されました！ 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return '「$question」に$nameはなんて答えた？';
  }

  @override
  String get ntMissRevealed => '会いたいメーターの結果 🥺';

  @override
  String ntMissHow(String name) {
    return 'どれくらい$nameに会いたい？';
  }

  @override
  String get ntMissWho => 'どちらがもっと会いたいか見てみよう';

  @override
  String ntMissAnswered(String name) {
    return '$nameはもう答えました。答えると見られます 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return '$nameからの新しい理由 $emoji';
  }

  @override
  String get ntReasonReady => '今日の理由が届きました。タップして読む。';

  @override
  String ntLetter(String name, String emoji) {
    return '$nameからの手紙が開きました $emoji';
  }

  @override
  String get ntRead => 'タップして読む';

  @override
  String ntSurprise(String name) {
    return '$nameからサプライズが届きました 🎁';
  }

  @override
  String get ntUnwrap => 'タップして開ける';

  @override
  String ntGoodnight(String name) {
    return '$nameがおやすみを言いました 🌙';
  }

  @override
  String get ntSweet => 'ふたりともいい夢を 💫';

  @override
  String get ntSayBack => 'おやすみを返す';

  @override
  String ntGuessed(String name) {
    return '$nameが予想を終えました 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$nameからゲームが届きました。あなたの番です！';
  }

  @override
  String ntGameTurn(String name) {
    return '$nameが終えました。あなたの番です！';
  }

  @override
  String ntGameScore(String num, String total) {
    return '相手のスコアは$num/$total。結果を見る';
  }

  @override
  String get ntGameHow => '相手のことどれくらい知ってる？';

  @override
  String ntBegan(String time) {
    return '$timeに始まりました';
  }

  @override
  String get ntOnline => 'オンライン';

  @override
  String get ntInPerson => '対面';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '遊ぶ時間です！',
      'romantic': 'デートの時間です！',
      'meetup': '会う時間です！',
      'trip': '旅行の時間です！',
      'call': '通話の時間です！',
      'birthday': '今日は誕生日です！',
      'anniversary': '今日は記念日です！',
      'other': '時間です！',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': '今日は遊ぶ日です！',
      'romantic': '今日はデートです！',
      'meetup': '今日は会う日です！',
      'trip': '今日から旅行です！',
      'call': '今日は通話の日です！',
      'birthday': '今日は誕生日です！',
      'anniversary': '今日は記念日です！',
      'other': '今日です！',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return '$date';
  }

  @override
  String get adSponsored => 'スポンサー';

  @override
  String adRewardCountdown(String seconds) {
    return 'テスト広告 — あと$seconds秒で報酬を獲得';
  }

  @override
  String get adSkipNoReward => 'スキップ（報酬なし）';

  @override
  String get pwDemoNoCharge => 'デモモード：実際の請求はありません。';

  @override
  String get pwDemoNothingRestore => 'デモモードでは復元する購入はありません';

  @override
  String get widgetHelpSamsungBattery => '設定 → アプリ → Duosy → バッテリー → 制限なし';

  @override
  String get widgetHelpXiaomiAutostart => '設定 → アプリ → アプリの管理 → Duosy → 自動起動：オン';

  @override
  String get widgetHelpXiaomiBattery => 'バッテリーセーバー → 制限なし';

  @override
  String get widgetHelpOppoBattery => '設定 → バッテリー → Duosy → バックグラウンド動作を許可';

  @override
  String get widgetHelpOppoAutostart => '設定 → アプリ → Duosy → 自動起動：オン';

  @override
  String get widgetHelpVivoBattery => '設定 → バッテリー → バックグラウンドの電力消費 → Duosy：許可';

  @override
  String get widgetHelpVivoAutostart => 'i Manager → アプリ管理 → 自動起動 → Duosy：オン';

  @override
  String get widgetHelpPixelBattery => '設定 → アプリ → Duosy → アプリのバッテリー使用量 → 制限なし';

  @override
  String get startupTitle => 'もう一度試しましょう';

  @override
  String get startupErrorBody => 'Duosyを起動できませんでした。もう一度お試しください。';

  @override
  String get startupTimeoutBody => 'Duosyの起動に通常より時間がかかっています。もう一度お試しください。';

  @override
  String get diagTitle => 'ウィジェットの状態';

  @override
  String get diagIntro => 'ホーム画面のウィジェットの更新が遅れる原因を確認します。';

  @override
  String get diagLastUpdate => 'ウィジェットデータの最終更新';

  @override
  String get diagNever => '更新の記録はまだありません';

  @override
  String get diagSyncHint => 'この端末に保存された時刻です。ホーム画面への反映には時間がかかる場合があります。';

  @override
  String get diagPending => '送信待ち';

  @override
  String get diagQueueHint => '保存済みの送信はネット接続を待ちます。失敗したチャットメッセージはチャットから再送できます。';

  @override
  String get diagNotifications => '通知の許可';

  @override
  String get diagAllowed => '許可';

  @override
  String get diagBlocked => 'ブロック';

  @override
  String get diagUnknown => '確認できませんでした';

  @override
  String get diagBattery => 'バックグラウンド動作';

  @override
  String get diagBatteryRestricted => 'バックグラウンド使用が制限されています';

  @override
  String get diagBatterySaver => 'バッテリーセーバーがオン';

  @override
  String get diagBatteryExempt => '電池の最適化の対象外';

  @override
  String get diagBatteryOptimized => '電池の最適化が有効';

  @override
  String get diagBatteryHint => '端末独自のバッテリー設定や自動起動設定でも更新が遅れる場合があります。';

  @override
  String get diagRefresh => 'もう一度確認';

  @override
  String get diagChecking => '確認中…';

  @override
  String get diagSettingsFailed => '設定を開けませんでした。端末別のヘルプをご覧ください。';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending件待機中 · $failed件失敗';
  }

  @override
  String get metricsTitle => '利用状況とパフォーマンス';

  @override
  String get metricsBody =>
      'ペアリング、ウィジェット設定、速度をFirebaseで任意に測定します。アプリインスタンスIDを使用し、メッセージ、写真、名前、招待コードは送信しません。初期設定はオフで、いつでも変更できます。';

  @override
  String get metricsSaveFailed => '設定を保存できませんでした。もう一度お試しください。';

  @override
  String get previewTitle => '通知のプレビュー';

  @override
  String get previewHint =>
      'この端末のロック中・解除中の両方に適用されます。プライベートモードでは写真とチャットバブルを非表示にします。Androidがさらに制限する場合もあります。ウィジェットとアラーム画面は別設定です。';

  @override
  String get previewFull => 'すべて表示';

  @override
  String get previewFullHint => '送信者、本文、写真を表示します。';

  @override
  String get previewName => '名前のみ';

  @override
  String get previewNameHint => '名前と共通メッセージを表示します。送信者が不明な場合はDuosyと表示します。';

  @override
  String get previewGeneric => '共通メッセージ';

  @override
  String get previewGenericHint => '名前、個人的な本文、写真を隠し、Duosyと共通メッセージのみ表示します。';

  @override
  String get previewSaving => '保存中…';

  @override
  String get previewSaveFailed => '保存できませんでした。インターネットに接続して再試行してください。';

  @override
  String get ntPrivatePreview => 'Duosyを開いて通知を確認してください。';

  @override
  String get libraryTitle => 'チャットを検索';

  @override
  String get libraryRefresh => '更新';

  @override
  String get librarySearch => 'メッセージと説明文を検索';

  @override
  String get libraryAll => 'すべて';

  @override
  String get libraryStarred => 'スター付き';

  @override
  String get libraryText => 'テキスト';

  @override
  String get libraryPhotos => '写真';

  @override
  String get libraryVoice => '音声';

  @override
  String get libraryPrivateHint => 'スターは自分のアカウントに非公開で同期されます。消えるメッセージは保存されません。';

  @override
  String get libraryHint => '検索はこの端末で行います。さらに遡るには古いメッセージを読み込んでください。';

  @override
  String get libraryError => 'メッセージを読み込めませんでした。更新してください。';

  @override
  String get libraryStarEmpty => '表示できるスター付きメッセージはありません。';

  @override
  String get libraryEmpty => '読み込んだ履歴に一致するメッセージはありません。';

  @override
  String get libraryOffline => 'キャッシュした履歴を表示しています。接続して更新してください。';

  @override
  String get libraryStop => '停止';

  @override
  String get libraryOlder => '古いメッセージを検索';

  @override
  String get librarySearching => '古いメッセージを検索中…';

  @override
  String get libraryUnstar => 'スターを外す';

  @override
  String get libraryStar => '非公開のスターを付ける';

  @override
  String get libraryStarFailed => 'スターを更新できませんでした。もう一度お試しください。';

  @override
  String get libraryUnavailable => 'このメッセージまたはチャットは利用できません。';
}
