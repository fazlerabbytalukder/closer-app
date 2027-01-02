// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navTogether => 'Bên nhau';

  @override
  String get navSend => 'Gửi';

  @override
  String get navSendHint => 'Gửi đến tiện ích của người ấy';

  @override
  String get navMemories => 'Kỷ niệm';

  @override
  String get navMe => 'Tôi';

  @override
  String get commonCancel => 'Hủy';

  @override
  String get commonOk => 'OK';

  @override
  String get commonSomethingWrong => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get commonOn => 'Bật';

  @override
  String commonDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ngày',
      one: '$countString ngày',
    );
    return '$_temp0';
  }

  @override
  String get unknownPartner => 'người ấy';

  @override
  String discardTitle(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'letter': 'Bỏ lá thư này?',
      'surprise': 'Bỏ bất ngờ này?',
      'changes': 'Bỏ các thay đổi?',
      'question': 'Bỏ câu hỏi này?',
      'other': 'Bỏ nội dung này?',
    });
    return '$_temp0';
  }

  @override
  String get discardBody => 'Những gì bạn đã viết ở đây sẽ mất.';

  @override
  String get discardOk => 'Bỏ';

  @override
  String relationLabel(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'girlfriend': 'Bạn gái',
      'boyfriend': 'Bạn trai',
      'partner': 'Người yêu',
      'wife': 'Vợ',
      'husband': 'Chồng',
      'fiance': 'Vị hôn thê/phu',
      'best_friend': 'Bạn thân',
      'bff': 'BFF',
      'bestie': 'Bạn chí cốt',
      'sibling': 'Anh chị em',
      'other': 'Người yêu',
    });
    return '$_temp0';
  }

  @override
  String get meNotConnected => 'Chưa kết nối';

  @override
  String meIsYour(String name, String label) {
    return '$name là $label của bạn';
  }

  @override
  String meCoupleWith(String name) {
    return 'Cặp đôi với $name';
  }

  @override
  String meFriendsWith(String name) {
    return 'Bạn thân với $name';
  }

  @override
  String get meSinceToday => 'từ hôm nay';

  @override
  String meSinceDate(String date) {
    return 'từ $date';
  }

  @override
  String get meSetMood => 'Đặt tâm trạng';

  @override
  String meAddStatus(String name) {
    return 'Thêm trạng thái cho $name';
  }

  @override
  String get meWidgets => 'Tiện ích';

  @override
  String get meWidgetsThemes => 'Tiện ích và giao diện của tôi';

  @override
  String get widgetHelpTitle => 'Tiện ích không cập nhật?';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String mePartnerProfile(String name) {
    return 'Hồ sơ của $name';
  }

  @override
  String get settingsRelationship => 'Mối quan hệ';

  @override
  String get meInsights => 'Góc nhìn về hai bạn';

  @override
  String get meNotificationsAppearance => 'Thông báo và giao diện';

  @override
  String get privacyTitle => 'Quyền riêng tư và dữ liệu';

  @override
  String get helpTitle => 'Trợ giúp và góp ý';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get meDemoMode => 'chế độ dùng thử (trên máy này)';

  @override
  String get meEditProfile => 'Sửa hồ sơ';

  @override
  String get mePlusActive => 'Duosy Plus đang hoạt động';

  @override
  String get mePlusGet => 'Dùng Duosy Plus';

  @override
  String mePlusShared(String name) {
    return 'Dùng chung với $name';
  }

  @override
  String get mePlusPitch =>
      'Gửi không giới hạn, mọi bộ câu hỏi, mọi kỷ niệm — cho cả hai';

  @override
  String get settingsRelationshipRow =>
      'Loại quan hệ, cách gọi và ngày kỷ niệm';

  @override
  String get settingsCouple => 'Cặp đôi';

  @override
  String get settingsBestFriends => 'Bạn thân';

  @override
  String get settingsNicknameFriends => 'Biệt danh, làm bạn từ';

  @override
  String get settingsNicknameCouple => 'Biệt danh, bên nhau từ';

  @override
  String get settingsNotifications => 'Thông báo';

  @override
  String get settingsTaps => 'Cú chạm “nhớ bạn”';

  @override
  String get settingsDailyQuestion => 'Câu hỏi hằng ngày';

  @override
  String get settingsChat => 'Trò chuyện và chúc ngủ ngon';

  @override
  String get settingsReminders => 'Nhắc về cây và lịch';

  @override
  String get settingsPhotos => 'Ảnh, lời nhắn và hình vẽ';

  @override
  String get settingsPhotosHint =>
      'Luôn được gửi đến tiện ích của bạn. Đổi âm thanh trong cài đặt Android.';

  @override
  String get settingsAlwaysOn => 'Luôn bật';

  @override
  String get settingsQuietHours => 'Giờ yên tĩnh';

  @override
  String settingsQuietOn(String from, String to) {
    return '$from – $to · tiện ích vẫn cập nhật âm thầm';
  }

  @override
  String get settingsQuietOff => 'Tạm dừng thông báo ban đêm';

  @override
  String get settingsFrom => 'Từ';

  @override
  String get settingsTo => 'Đến';

  @override
  String get settingsQuietStartSame => 'Chọn giờ bắt đầu khác giờ kết thúc';

  @override
  String get settingsQuietEndSame => 'Chọn giờ kết thúc khác giờ bắt đầu';

  @override
  String get settingsAllowNotifications => 'Cho phép thông báo';

  @override
  String get settingsAndroidPermission => 'Quyền của Android';

  @override
  String get settingsNotificationsOn => 'Thông báo đang bật';

  @override
  String get settingsNotificationsOff =>
      'Thông báo đang tắt. Bạn có thể bật tại đây bất cứ lúc nào.';

  @override
  String get settingsTurnOnAllow => 'Bật “Cho phép thông báo” cho Duosy';

  @override
  String get settingsEnableInAndroid => 'Bật thông báo trong cài đặt Android';

  @override
  String get settingsCallPopup => 'Cửa sổ cuộc gọi đến';

  @override
  String get settingsCallPopupHint => 'Cho cuộc gọi hiện trên đầu màn hình';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageSheetHint =>
      'Cho Duosy trên điện thoại này. Người ấy vẫn giữ ngôn ngữ riêng.';

  @override
  String get settingsLanguagePhone => 'Theo điện thoại';

  @override
  String get settingsAppearance => 'Giao diện';

  @override
  String get settingsThemeSystem => 'Hệ thống';

  @override
  String get settingsThemeLight => 'Sáng';

  @override
  String get settingsThemeDark => 'Tối';

  @override
  String get settingsTextSize => 'Cỡ chữ theo cài đặt phông chữ của Android.';

  @override
  String get signOutTitle => 'Đăng xuất?';

  @override
  String get signOutBody =>
      'Tiện ích sẽ hiện “Mở Duosy để kết nối” cho đến khi bạn đăng nhập lại.';

  @override
  String get deleteTitle => 'Xóa tài khoản?';

  @override
  String get deleteBody =>
      'Thao tác này xóa vĩnh viễn hồ sơ, mọi thứ bạn đã gửi và kết nối của bạn. Không thể hoàn tác.';

  @override
  String get deleteOk => 'Xóa vĩnh viễn';

  @override
  String get deleteProgress => 'Đang xóa tài khoản… Có thể mất vài phút.';

  @override
  String get exportBusy => 'Bản xuất vẫn đang được tạo. Nó sẽ mở khi sẵn sàng.';

  @override
  String get exportStarted =>
      'Đang tạo bản xuất… Có thể mất vài phút. Nó sẽ mở khi sẵn sàng.';

  @override
  String get exportEmpty => 'Chưa có gì để xuất';

  @override
  String get exportShareText => 'Bản xuất kỷ niệm Duosy';

  @override
  String get privacyOnPhone => 'Trên điện thoại này';

  @override
  String get privacyAppLock => 'Khóa ứng dụng';

  @override
  String get privacyAppLockHint => 'Hỏi mã PIN khi mở Duosy';

  @override
  String get privacyYourMemories => 'Kỷ niệm của bạn';

  @override
  String get privacyExport => 'Xuất kỷ niệm của chúng mình';

  @override
  String get privacyExportHint => 'Ảnh + một tệp JSON';

  @override
  String privacyUnpair(String name) {
    return 'Ngắt kết nối với $name';
  }

  @override
  String get privacyUnpairHint => 'Kỷ niệm chung bị xóa sau 7 ngày';

  @override
  String privacyUnpairTitle(String name) {
    return 'Ngắt kết nối với $name?';
  }

  @override
  String privacyUnpairBody(String name) {
    return 'Kỷ niệm, câu hỏi, đếm ngược và cây chung sẽ bị xóa sau 7 ngày. Trước lúc đó cả hai vẫn có thể xuất chúng, hoặc kết nối lại với nhau để giữ tất cả. $name sẽ được thông báo.';
  }

  @override
  String get privacyUnpairOk => 'Ngắt kết nối';

  @override
  String get privacyAccount => 'Tài khoản';

  @override
  String get privacyDelete => 'Xóa tài khoản của tôi';

  @override
  String get privacyDeleteHint => 'Vĩnh viễn, cùng mọi thứ bạn đã gửi';

  @override
  String get privacyLegal => 'Pháp lý';

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get privacyTerms => 'Điều khoản sử dụng';

  @override
  String get privacyByDesign => 'Riêng tư ngay từ đầu';

  @override
  String privacyPromise(String name) {
    return 'Không hồ sơ công khai, không tìm kiếm, không người lạ. Chỉ bạn và $name thấy được những gì hai bạn chia sẻ. Dữ liệu vị trí trong ảnh được gỡ bỏ. Dữ liệu được mã hóa khi truyền và khi lưu (không phải mã hóa đầu cuối).';
  }

  @override
  String get privacyNoStrangers => 'Không người lạ';

  @override
  String get privacyNoLocation => 'Không vị trí ảnh';

  @override
  String get privacyEncrypted => 'Được mã hóa';

  @override
  String get helpCommon => 'Câu hỏi thường gặp';

  @override
  String get helpFastQ => 'Ảnh đến nhanh cỡ nào?';

  @override
  String get helpFastA =>
      'Thường chỉ vài giây. Một số điện thoại trì hoãn hoạt động nền để tiết kiệm pin — xem “Tiện ích không cập nhật?”.';

  @override
  String get helpPlusQ => 'Duosy Plus có dùng chung không?';

  @override
  String get helpPlusA =>
      'Có. Một gói dùng cho cả hai. Nếu ngắt kết nối, Plus thuộc về người đã mua.';

  @override
  String get helpConnectQ => 'Làm sao để kết nối?';

  @override
  String get helpConnectA =>
      'Một người chạm “Mời người ấy” và gửi mã 6 ký tự (hoặc liên kết). Người kia chạm “Tôi có mã” và nhập vào. Mã được chấp nhận là hai bạn kết nối ngay, là cặp đôi hay bạn thân tùy người mời đã chọn. Sau này bạn có thể đổi loại quan hệ trong Cài đặt → Mối quan hệ.';

  @override
  String get helpStreakQ => 'Điều gì được tính vào chuỗi?';

  @override
  String get helpStreakA =>
      'Gửi gì đó, một cú chạm tim, hoặc trả lời câu hỏi hằng ngày. Một ngày được tính khi cả hai cùng làm gì đó.';

  @override
  String get helpChangeQ => 'Tôi có thể đổi người khác không?';

  @override
  String get helpChangeA =>
      'Ngắt kết nối trong Quyền riêng tư và dữ liệu, rồi mời người mới.';

  @override
  String get helpTouch => 'Liên hệ';

  @override
  String get helpReport => 'Báo sự cố';

  @override
  String get helpReportHint => 'Cho chúng tôi biết điều gì bị lỗi';

  @override
  String get helpRate => 'Đánh giá Duosy';

  @override
  String get helpRateHint => 'Điều đó giúp chúng tôi rất nhiều';

  @override
  String get helpHeroTitle => 'Chúng tôi giúp gì được cho bạn?';

  @override
  String get helpHeroBody =>
      'Câu trả lời nhanh ở dưới, hoặc viết cho chúng tôi. Chúng tôi đọc mọi tin nhắn.';

  @override
  String get widgetHelpRefresh => 'Làm mới tiện ích ngay';

  @override
  String get widgetHelpRefreshed => 'Đã làm mới tiện ích';

  @override
  String get widgetHelpStuck =>
      'Vẫn chưa được? Gỡ tiện ích rồi thêm lại, hoặc khởi động lại điện thoại. Mở Duosy luôn làm mới tiện ích.';

  @override
  String get widgetHelpNote =>
      'Một số điện thoại tạm dừng ứng dụng chạy nền để tiết kiệm pin, nên tiện ích có thể bị trễ. Các bước này khắc phục trên hầu hết thiết bị:';

  @override
  String get chatHeads => 'Bong bóng chat';

  @override
  String get chatHeadsOff => 'Tin nhắn nổi trên ứng dụng khác, như Messenger';

  @override
  String get chatHeadsOn => 'Tin nhắn nổi trên ứng dụng khác · chạm để chat';

  @override
  String get chatHeadsBlocked =>
      'Bong bóng đang tắt cho Duosy · chạm “Cho phép”';

  @override
  String get chatHeadsAllow => 'Cho phép';

  @override
  String get bubbleNotPaired => 'Mở Duosy để kết nối với người ấy trước nhé 💞';

  @override
  String get widgetHelpSamsungSleeping =>
      'Cài đặt → Pin → Giới hạn sử dụng nền → gỡ Duosy khỏi “Ứng dụng ngủ”';

  @override
  String get widgetHelpXiaomiLock => 'Trong Gần đây, nhấn giữ Duosy → khóa lại';

  @override
  String get widgetHelpHuaweiManual =>
      'Cài đặt → Pin → Khởi chạy ứng dụng → Duosy → Quản lý thủ công, bật cả ba';

  @override
  String get widgetHelpPixel => 'Google Pixel và máy khác';

  @override
  String get homeFindWidgets => 'Tiện ích nằm trong tab Tôi';

  @override
  String homeLatestFrom(String name) {
    return 'Mới nhất từ $name';
  }

  @override
  String homeQueued(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mục chờ gửi · sẽ gửi khi bạn có mạng lại';
  }

  @override
  String homeFailedOne(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'photo': 'Không gửi được ảnh của bạn',
      'note': 'Không gửi được lời nhắn của bạn',
      'doodle': 'Không gửi được hình vẽ của bạn',
      'voice_message': 'Không gửi được tin thoại của bạn',
      'heart_tap': 'Không gửi được cú chạm tim của bạn',
      'letter': 'Không gửi được thư của bạn',
      'surprise': 'Không gửi được bất ngờ của bạn',
      'answer': 'Không gửi được câu trả lời của bạn',
      'snap': 'Không gửi được snap của bạn',
      'tap': 'Không gửi được cú chạm của bạn',
      'other': 'Không gửi được tin nhắn của bạn',
    });
    return '$_temp0';
  }

  @override
  String homeFailedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString mục không gửi được';
  }

  @override
  String get homeMorning => 'Chào buổi sáng';

  @override
  String get homeHey => 'Chào bạn';

  @override
  String get homeEvening => 'Chào buổi tối';

  @override
  String homeGreeting(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String homeFeels(String name, String mood) {
    return '$name đang thấy $mood';
  }

  @override
  String homeReady(String name) {
    return 'Sẵn sàng cho một ngày vui cùng $name chưa?';
  }

  @override
  String moodLabel(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'Happy': 'Vui vẻ',
      'Loved': 'Được yêu',
      'Sleepy': 'Buồn ngủ',
      'Sick': 'Ốm',
      'Stressed': 'Căng thẳng',
      'Excited': 'Háo hức',
      'Sad': 'Buồn',
      'Busy': 'Bận',
      'Calm': 'Bình yên',
      'Hungry': 'Đói',
      'Cold': 'Lạnh',
      'Tired': 'Mệt',
      'other': 'Vui vẻ',
    });
    return '$_temp0';
  }

  @override
  String get homeStreak => 'Chuỗi';

  @override
  String homeDayUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày',
      one: 'ngày',
    );
    return '$_temp0';
  }

  @override
  String get homePlant => 'Cây';

  @override
  String get homePlantWilted => 'cần yêu thương';

  @override
  String get homePlantOf => 'trên 8 đã lớn';

  @override
  String get homeCountdown => 'Đếm ngược';

  @override
  String get homeNextUp => 'Sắp tới';

  @override
  String get homeNextDate => 'Hẹn kế tiếp';

  @override
  String get homeToday => 'Hôm nay';

  @override
  String get homeAddOne => 'thêm ngay';

  @override
  String homeDaysLeftUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày nữa',
      one: 'ngày nữa',
    );
    return '$_temp0';
  }

  @override
  String homeYouAnd(String name) {
    return 'Bạn và $name';
  }

  @override
  String get homeSendPhoto => 'Gửi ảnh';

  @override
  String homeSendPhotoHint(String name) {
    return 'Hiện ngay trên màn hình chính của $name';
  }

  @override
  String get homeAnswerToday => 'Trả lời câu hỏi hôm nay';

  @override
  String get homeNewQuestion => 'Mỗi sáng một câu mới';

  @override
  String get homeSendTap => 'Gửi chạm tim';

  @override
  String get homeSendTapHint => 'Một rung nhẹ thay lời “đang nhớ bạn”';

  @override
  String homeWillFeel(String name, String emoji) {
    return '$name sẽ cảm nhận được $emoji';
  }

  @override
  String get homeProgress => 'Tiến độ hôm nay';

  @override
  String get homeAllDone => 'Xong hết rồi 🎉';

  @override
  String homeLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Còn $countString';
  }

  @override
  String homeNext(String title) {
    return 'Tiếp theo: $title';
  }

  @override
  String get homeRituals => 'Nghi thức hôm nay';

  @override
  String get homeWidgetNudge =>
      'Thêm tiện ích Duosy vào màn hình chính để không bỏ lỡ điều gì';

  @override
  String homeWaitingPhoto(String name) {
    return 'Đang chờ ảnh đầu tiên của $name';
  }

  @override
  String get homeSendFirst => 'Sao bạn không gửi trước nhỉ?';

  @override
  String get homeSecret => 'Người hâm mộ bí mật';

  @override
  String homeLatestSpoken(String name, String caption) {
    return 'Mới nhất từ $name. $caption. Mở để trả lời';
  }

  @override
  String get homeReply => 'Trả lời';

  @override
  String homeTapSent(String label, String emoji) {
    return 'Đã gửi “$label” $emoji';
  }

  @override
  String get homeHeartTap => 'Chạm tim';

  @override
  String get homeLoveTap => 'Chạm yêu';

  @override
  String homeThinkingOf(String name) {
    return 'Đang nhớ $name?';
  }

  @override
  String get homeTapHint => 'Chạm vào trái tim, hoặc gửi một lời nhắn nhỏ';

  @override
  String homeTapSpoken(String name) {
    return 'Gửi cú chạm nhớ thương đến $name';
  }

  @override
  String tapLabel(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'heart': 'Trái tim',
      'thinking': 'Đang nghĩ về cậu',
      'miss': 'Nhớ cậu',
      'hug': 'Ôm',
      'kiss': 'Hôn',
      'proud': 'Tự hào về cậu',
      'love': 'Yêu cậu',
      'other': 'Trái tim',
    });
    return '$_temp0';
  }

  @override
  String tapLine(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'thinking': '$name cứ nghĩ về bạn mãi',
      'miss': '$name nhớ bạn nhiều lắm',
      'hug': '$name gửi bạn một cái ôm thật ấm',
      'kiss': '$name gửi bạn một nụ hôn',
      'proud': '$name rất tự hào về bạn',
      'love': '$name yêu bạn',
      'other': '$name đang nghĩ về bạn',
    });
    return '$_temp0';
  }

  @override
  String get homeBothAnswered => 'Cả hai đã trả lời — chạm để xem! 👀';

  @override
  String homeWaitingFor(String name) {
    return 'Đang chờ $name…';
  }

  @override
  String homeTheyAnswered(String name) {
    return '$name đã trả lời. Đến lượt bạn!';
  }

  @override
  String homeUnlockAnswer(String name) {
    return 'Trả lời để mở câu trả lời của $name';
  }

  @override
  String get homeQuestionOfDay => 'Câu hỏi trong ngày';

  @override
  String get homeChat => 'Trò chuyện';

  @override
  String homeChatUnread(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Trò chuyện, $countString chưa đọc';
  }

  @override
  String homeSaidGoodnight(String name) {
    return '$name đã chúc ngủ ngon 💤';
  }

  @override
  String get homeGoodnight => 'Nghi thức ngủ ngon';

  @override
  String get homeGoodnightHint => 'Chia sẻ khoảnh khắc đẹp nhất trong ngày';

  @override
  String homeLetterOpened(String name) {
    return 'Một lá thư từ $name vừa mở';
  }

  @override
  String homeSurprise(String name) {
    return '$name gửi bạn một bất ngờ';
  }

  @override
  String homeReason(String name) {
    return 'Lý do hôm nay từ $name đã đến';
  }

  @override
  String get homeTapOpen => 'Chạm để mở';

  @override
  String homeTapOpenMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Chạm để mở · còn $countString mục đang chờ';
  }

  @override
  String get homeOnThisDay => 'Ngày này năm xưa';

  @override
  String homeYearsAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString năm trước',
      one: '$countString năm trước',
    );
    return '$_temp0';
  }

  @override
  String get agoNow => 'vừa xong';

  @override
  String agoMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString phút trước';
  }

  @override
  String agoHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString giờ trước';
  }

  @override
  String get agoYesterday => 'Hôm qua';

  @override
  String agoDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString ngày trước';
  }

  @override
  String get popupShow => 'Hiện sự kiện trên màn hình';

  @override
  String get popupShowHint =>
      'Để mỗi sự kiện tự mở đúng giờ, cả khi màn hình khóa. Chạm để cho phép.';

  @override
  String get popupAlarms => 'Cho phép báo thức';

  @override
  String get popupAlarmsHint =>
      'Để sự kiện mở và đổ chuông đúng giờ trên máy này. Chạm để cho phép.';

  @override
  String get popupLater => 'Bạn vẫn có thể bật sau trong lịch';

  @override
  String get popupAlarmTitle => 'Thấy báo thức khi nó reo';

  @override
  String get popupMissTitle => 'Không bao giờ bỏ lỡ';

  @override
  String get popupAlarmBody =>
      'Nó có thể mở trên màn hình, cả khi máy đang khóa, để bạn tắt hoặc hẹn reo lại sau.';

  @override
  String get popupMissBody =>
      'Khi đến giờ, Duosy có thể mở sự kiện trên màn hình, cả khi đang dùng ứng dụng khác hoặc khi máy khóa. Không có âm thanh.';

  @override
  String get popupOverlayStep =>
      'Cài đặt của điện thoại sẽ mở tiếp theo: tìm Duosy, bật “Cho phép hiển thị trên ứng dụng khác”, rồi quay lại.';

  @override
  String get popupExactTitle => 'Đúng từng phút';

  @override
  String get popupExactBody =>
      'Để sự kiện mở và đổ chuông đúng từng phút. Cài đặt của điện thoại sẽ mở tiếp theo: bật “Cho phép đặt báo thức và lời nhắc” cho Duosy, rồi quay lại.';

  @override
  String get popupOpenSettings => 'Mở cài đặt';

  @override
  String get popupNoSettings =>
      'Không mở được Cài đặt. Hãy tự mở và tìm Duosy trong mục Ứng dụng.';

  @override
  String get introBadge => 'Tiện ích cho cặp đôi và bạn thân';

  @override
  String get introHomeTitle => 'Ngay trên màn hình chính của người ấy';

  @override
  String get introHomeBody =>
      'Gửi ảnh, lời nhắn hay hình vẽ, hiện thẳng trên tiện ích của người ấy.';

  @override
  String get introTwoTitle => 'Cho cặp đôi và bạn thân';

  @override
  String get introTwoBody =>
      'Đếm ngược, chuỗi ngày, cây chung và câu hỏi hằng ngày, dành riêng cho hai người.';

  @override
  String get introPrivateTitle => 'Riêng tư, chỉ hai người';

  @override
  String get introPrivateBody =>
      'Không người lạ, không hồ sơ công khai. Chỉ bạn và người ấy.';

  @override
  String get introSkip => 'Bỏ qua';

  @override
  String get introStart => 'Bắt đầu';

  @override
  String get introNext => 'Tiếp';

  @override
  String get introNewNote => 'LỜI NHẮN MỚI';

  @override
  String get introThinking => 'Đang nghĩ\nvề cậu';

  @override
  String get introSent => 'Đã gửi';

  @override
  String get introCountdown => 'ĐẾM NGƯỢC';

  @override
  String get introDaysToGo => 'ngày nữa';

  @override
  String get introStreak => 'CHUỖI';

  @override
  String get introDaysRow => 'ngày liên tiếp';

  @override
  String get introPlant => 'CÂY CHUNG';

  @override
  String get introWatered => 'Đã tưới\nhôm nay';

  @override
  String get introQuestion => 'CÂU HỎI HẰNG NGÀY';

  @override
  String get introQuestionSample => 'Hôm nay điều gì làm cậu mỉm cười?';

  @override
  String get emailTypeFirst => 'Nhập email trước, rồi chạm “Quên mật khẩu?”';

  @override
  String get emailResetSent =>
      'Nếu email đó có tài khoản, liên kết đang được gửi đến. Kiểm tra cả thư rác nhé.';

  @override
  String get commonBack => 'Quay lại';

  @override
  String get emailCreateTitle => 'Tạo tài khoản';

  @override
  String get emailSignInTitle => 'Đăng nhập bằng email';

  @override
  String get emailCreateHint =>
      'Chúng tôi sẽ gửi liên kết để xác nhận email. Bạn có thể bắt đầu ngay.';

  @override
  String get emailSignInHint =>
      'Trước đây dùng Google? Quay lại và chạm Tiếp tục với Google.';

  @override
  String get emailEmail => 'Email';

  @override
  String get emailPassword => 'Mật khẩu';

  @override
  String emailAtLeast(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ít nhất $countString ký tự';
  }

  @override
  String get emailShow => 'Hiện';

  @override
  String get emailHide => 'Ẩn';

  @override
  String get emailCreate => 'Tạo tài khoản';

  @override
  String get emailSignIn => 'Đăng nhập';

  @override
  String get emailBusy => 'Đang chuẩn bị tài khoản. Có thể mất đến một phút.';

  @override
  String get emailHave => 'Đã có tài khoản? Đăng nhập';

  @override
  String get emailNew => 'Người mới? Tạo tài khoản';

  @override
  String get emailForgot => 'Quên mật khẩu?';

  @override
  String get welcomeAddGoogle => 'Thêm tài khoản Google';

  @override
  String get welcomeAddGoogleBody =>
      'Điện thoại này chưa có tài khoản Google. Hãy thêm trong cài đặt điện thoại, rồi quay lại và chạm Tiếp tục với Google.';

  @override
  String get welcomeAddAccount => 'Thêm tài khoản';

  @override
  String get welcomeOpenSettings =>
      'Mở Cài đặt › Tài khoản › Thêm tài khoản › Google';

  @override
  String get welcomeTitle =>
      'Người bạn thương nhất,\nngay trên màn hình\nchính của bạn';

  @override
  String get welcomeBody =>
      'Gửi ảnh, lời nhắn và hình vẽ hiện trên tiện ích của người ấy trong vài giây. Cho cặp đôi và bạn thân.';

  @override
  String get welcomeGoogle => 'Tiếp tục với Google';

  @override
  String get welcomeDemo =>
      'Chế độ dùng thử: tài khoản nằm trên máy này và một người ấy mô phỏng sẽ tham gia cùng bạn.';

  @override
  String get welcomeAgree => 'Khi tiếp tục, bạn đồng ý với ';

  @override
  String get welcomeTerms => 'Điều khoản';

  @override
  String get welcomeAnd => ' và ';

  @override
  String get welcomePrivacy => 'Chính sách quyền riêng tư';

  @override
  String get welcomeAge => '. Chỉ dành cho người từ 18 tuổi.';

  @override
  String get welcomeEmail => 'Đăng nhập hoặc đăng ký bằng email';

  @override
  String get welcomeMissYou => 'Nhớ cậu!';

  @override
  String get profileName => 'Tên của bạn';

  @override
  String get profileHint => 'vd: Minh Anh';

  @override
  String get profileSave => 'Lưu';

  @override
  String get profileTitle => 'Người ấy nên gọi bạn là gì?';

  @override
  String get profileShows => 'Tên này hiện trên tiện ích của người ấy.';

  @override
  String get profileContinue => 'Tiếp tục';

  @override
  String get profileDelete => 'Xóa tài khoản';

  @override
  String get profilePhoto => 'Đổi ảnh';

  @override
  String get profileTapPhoto => 'Chạm vào ảnh để đổi';

  @override
  String get profileAge => 'Tôi xác nhận tôi từ 18 tuổi trở lên';

  @override
  String connectedTitle(String name) {
    return 'Bạn và $name đã kết nối!';
  }

  @override
  String get connectedBody =>
      'Giờ hãy thêm tiện ích Duosy để ảnh của người ấy hiện ngay trên màn hình chính.';

  @override
  String get connectedSetUp => 'Thiết lập tiện ích';

  @override
  String askNotifyTitle(String name) {
    return 'Biết khi $name đang nghĩ về bạn';
  }

  @override
  String askNotifyBody(String name) {
    return 'Chúng tôi chỉ báo những điều từ $name: ảnh mới, chạm tim, câu trả lời được mở và cây của bạn. Bạn có thể chỉnh bất cứ lúc nào.';
  }

  @override
  String get askNotifyOn => 'Bật thông báo';

  @override
  String get commonNotNow => 'Để sau';

  @override
  String get askNotifySample => 'Ảnh mới 📸';

  @override
  String get pairWho => 'Bạn đang kết nối với ai?';

  @override
  String get pairWhoHint => 'Duosy chỉ dành cho hai người. Bạn có thể đổi sau.';

  @override
  String get pairPartner => 'Người yêu';

  @override
  String get pairPartnerHint =>
      'Chế độ cặp đôi — lời yêu, câu hỏi táo bạo, ngày kỷ niệm';

  @override
  String get pairFriend => 'Bạn thân';

  @override
  String get pairFriendHint =>
      'Chế độ bạn thân — chuyện cười riêng, câu hỏi BFF, chuyến đi';

  @override
  String pairSaveMemories(String name) {
    return 'Lưu lại kỷ niệm với $name';
  }

  @override
  String pairDeletedAfter(String date) {
    return 'Chúng sẽ bị xóa sau $date. Hãy xuất ảnh và câu trả lời trước ngày đó.';
  }

  @override
  String pairDeletedAfterOr(String date, String name) {
    return 'Chúng sẽ bị xóa sau $date. Hãy xuất ảnh và câu trả lời trước ngày đó, hoặc kết nối lại với $name để lấy lại tất cả.';
  }

  @override
  String get pairExport => 'Xuất kỷ niệm';

  @override
  String get pairTheyAre => 'Người ấy là… (không bắt buộc)';

  @override
  String get pairHow =>
      'Một người gửi mã mời, người kia nhập vào. Thế là hai bạn đã kết nối.';

  @override
  String get pairInvite => 'Mời người ấy';

  @override
  String get pairHaveCode => 'Tôi có mã';

  @override
  String pairInviteYour(String label) {
    return 'Mời $label của bạn';
  }

  @override
  String get pairInviteHint =>
      'Gửi mã này (hoặc liên kết). Khi người ấy nhập vào Duosy, hai bạn sẽ kết nối.';

  @override
  String get pairInviteFailed => 'Không tạo được mã mời';

  @override
  String get commonTryAgain => 'Thử lại';

  @override
  String get pairYourCode => 'Mã của bạn';

  @override
  String pairCodeSpoken(String code) {
    return 'Mã mời $code';
  }

  @override
  String get pairCodeCopied => 'Đã sao chép mã';

  @override
  String get pairCopyCode => 'Sao chép mã';

  @override
  String get pairNewCode => 'Lấy mã mới';

  @override
  String get pairShareLink => 'Chia sẻ liên kết mời';

  @override
  String pairShareText(String link, String code) {
    return 'Tham gia Duosy cùng mình 👋 để tụi mình gửi mọi thứ đến màn hình chính của nhau: $link (mã $code)';
  }

  @override
  String get pairWaiting => 'Đang chờ người ấy tham gia…';

  @override
  String get pairDemoJoin =>
      'Chế độ dùng thử: một người ấy mô phỏng sẽ tham gia sau vài giây.';

  @override
  String get pairEnterCode => 'Nhập mã của người ấy';

  @override
  String get pairDemoCode =>
      'Chế độ dùng thử: 6 ký tự bất kỳ sẽ kết nối bạn với một người ấy mô phỏng.';

  @override
  String get pairFindCode =>
      'Tìm mã trong Duosy của người ấy ở mục “Mời người ấy”.';

  @override
  String get pairInviteCode => 'Mã mời';

  @override
  String get pairConnect => 'Kết nối';

  @override
  String get pairExpired => 'Mã này đã hết hạn';

  @override
  String get pairExpiresMinute => 'Hết hạn sau một phút';

  @override
  String pairExpiresMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hết hạn sau $countString phút';
  }

  @override
  String pairExpiresHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hết hạn sau $countString giờ';
  }

  @override
  String tutorialSpoken(String name) {
    return 'Màn hình chính của điện thoại với ảnh từ $name trên tiện ích Duosy';
  }

  @override
  String get tutorialSentPhoto => 'đã gửi một ảnh';

  @override
  String get tutorialNow => 'vừa xong';

  @override
  String get tutorialPutBefore => 'Đặt ';

  @override
  String get tutorialPutAfter => ' lên màn hình chính';

  @override
  String get tutorialSetBefore => 'Xong rồi! ';

  @override
  String get tutorialSetAfter => ' đã ở trên màn hình chính';

  @override
  String get tutorialSetBody =>
      'Mọi thứ người ấy gửi giờ hiện ngay ở đó, không cần mở ứng dụng.';

  @override
  String get tutorialPutBody =>
      'Tiện ích là trái tim của Duosy. Mọi thứ người ấy gửi hiện ở đây ngay lập tức.';

  @override
  String get tutorialOrPlace => 'Hoặc tự đặt';

  @override
  String get tutorialHow => 'Cách thêm';

  @override
  String get tutorialBigger => 'Muốn ảnh to hơn?';

  @override
  String get tutorialBiggerHint => 'Nhấn giữ tiện ích rồi kéo các cạnh.';

  @override
  String get tutorialAdd => 'Thêm vào màn hình chính';

  @override
  String get commonDone => 'Xong';

  @override
  String get tutorialLater => 'Tôi sẽ làm sau';

  @override
  String get stepHold => 'Giữ';

  @override
  String get stepHoldHint => 'một chỗ trống trên màn hình chính';

  @override
  String get stepFind => 'Tìm';

  @override
  String get stepFindHint => '“Duosy” trong Tiện ích';

  @override
  String get stepDrop => 'Thả';

  @override
  String get stepDropHint => 'tiện ích ảnh vào vị trí';

  @override
  String ttlLabel(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Sau khi xem',
      'day': '24 giờ',
      'week': '7 ngày',
      'month': '1 tháng',
      'year': '1 năm',
      'other': 'Không bao giờ',
    });
    return '$_temp0';
  }

  @override
  String ttlShort(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'Xem',
      'day': '24h',
      'week': '7ng',
      'month': '1th',
      'year': '1n',
      'other': 'Tắt',
    });
    return '$_temp0';
  }

  @override
  String ttlChoice(String ttl) {
    String _temp0 = intl.Intl.selectLogic(ttl, {
      'viewed': 'sau khi xem',
      'day': '24 giờ',
      'week': '7 ngày',
      'month': '1 tháng',
      'year': '1 năm',
      'other': 'tắt',
    });
    return '$_temp0';
  }

  @override
  String ttlDefault(String label) {
    return '$label (mặc định)';
  }

  @override
  String get chatYou => 'Bạn';

  @override
  String get chatTtlTitle => 'Tin nhắn tự xóa';

  @override
  String get chatTtlFirst =>
      'Tin nhắn mới sẽ biến mất sau khoảng thời gian này, với cả hai. Khi bạn đặt rồi, chỉ bạn mới đổi được.';

  @override
  String get chatTtlMine =>
      'Tin nhắn mới sẽ biến mất sau khoảng thời gian này, với cả hai. Chỉ bạn mới đổi được.';

  @override
  String chatTtlTheirs(String name) {
    return '$name đã đặt mục này, nên chỉ $name đổi được. Chọn một mục để đề nghị $name.';
  }

  @override
  String get chatTtlViewedHint =>
      'Sau khi xem: biến mất khi đã xem và đóng trò chuyện.';

  @override
  String chatTtlAsked(String name) {
    return 'Đã đề nghị $name. Sẽ đổi khi $name đồng ý.';
  }

  @override
  String get chatSendPhoto => 'Gửi ảnh';

  @override
  String chatSendPhotoHint(String name) {
    return 'Ảnh hiện trong trò chuyện của bạn với $name.';
  }

  @override
  String chatSnapSeen(int count, String limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã mở $countString lần trên $limit',
      one: 'Đã mở 1 lần trên $limit',
      zero: 'Chưa mở lần nào trên $limit',
    );
    return '$_temp0';
  }

  @override
  String get chatSnapGone => 'Snap này không còn nữa';

  @override
  String get chatPhotoLocked => 'Bạn đã xem ảnh này. Nó đã khóa 🔒';

  @override
  String get chatSavedPhotos => 'Đã lưu vào ảnh của bạn';

  @override
  String get chatMicOff => 'Bật micrô để gửi tin thoại';

  @override
  String get chatRecordFailed => 'Không bắt đầu ghi âm được';

  @override
  String get chatHoldLonger => 'Giữ lâu hơn một chút để ghi âm';

  @override
  String get chatSavedToast => 'Đã lưu. Tin nhắn này sẽ không biến mất';

  @override
  String chatUnsaved(String what) {
    return 'Đã bỏ lưu. $what';
  }

  @override
  String chatGoesIn(String label) {
    return 'Nó sẽ biến mất sau $label';
  }

  @override
  String get chatGoesSeen => 'Nó sẽ biến mất khi đã được xem';

  @override
  String get chatStays => 'Nó ở lại cho đến khi bạn xóa';

  @override
  String chatDownloadNote(String name) {
    return '$name sẽ thấy nếu bạn tải ảnh xuống';
  }

  @override
  String get chatReply => 'Trả lời';

  @override
  String get chatCopy => 'Sao chép';

  @override
  String get chatDownload => 'Tải xuống';

  @override
  String get chatSave => 'Lưu';

  @override
  String get chatUnsave => 'Bỏ lưu';

  @override
  String get chatDelete => 'Xóa';

  @override
  String get chatCopied => 'Đã sao chép';

  @override
  String get chatMoreReactions => 'Thêm cảm xúc';

  @override
  String chatDeleteMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Xóa $countString tin nhắn?';
  }

  @override
  String get chatRemoveLine => 'Gỡ dòng này?';

  @override
  String get chatDeleteOne => 'Xóa tin nhắn này?';

  @override
  String get chatRemoveForMe => 'Gỡ ở phía tôi';

  @override
  String get chatDeleteForMe => 'Xóa ở phía tôi';

  @override
  String chatStillHasMany(String name) {
    return '$name vẫn còn chúng';
  }

  @override
  String chatStillHasOne(String name) {
    return '$name vẫn còn nó';
  }

  @override
  String get chatDeleteBoth => 'Xóa với cả hai';

  @override
  String chatDeletedMany(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Đã xóa $countString tin nhắn ở phía bạn';
  }

  @override
  String get chatDeletedOne => 'Đã xóa ở phía bạn';

  @override
  String get chatUndo => 'Hoàn tác';

  @override
  String get chatStopChoosing => 'Dừng chọn';

  @override
  String get chatDeleteMessages => 'Xóa tin nhắn';

  @override
  String chatDeleteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Xóa ($countString)';
  }

  @override
  String get chatTyping => 'đang nhập…';

  @override
  String get chatJustTwo => 'Chỉ hai bạn';

  @override
  String get chatAudioCall => 'Gọi thoại';

  @override
  String get chatOpenInDuosy => 'Mở trong Duosy';

  @override
  String get chatReplyingSelf => 'Đang trả lời chính bạn';

  @override
  String chatReplyingTo(String name) {
    return 'Đang trả lời $name';
  }

  @override
  String chatMessageHint(String name) {
    return 'Nhắn cho $name';
  }

  @override
  String get chatRecordVoice => 'Ghi tin thoại';

  @override
  String chatNounOf(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'snap': 'snap',
      'other': 'ảnh',
    });
    return '$_temp0';
  }

  @override
  String chatShotOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Bạn đã chụp màn hình $what của chính mình',
      'mineTheirs': 'Bạn đã chụp màn hình $what của $name',
      'theirsOwn': '$name đã chụp màn hình $what của chính mình',
      'other': '$name đã chụp màn hình $what của bạn',
    });
    return '$_temp0';
  }

  @override
  String chatRecordedOf(String who, String name, String what) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Bạn đã quay $what của chính mình',
      'mineTheirs': 'Bạn đã quay $what của $name',
      'theirsOwn': '$name đã quay $what của chính mình',
      'other': '$name đã quay $what của bạn',
    });
    return '$_temp0';
  }

  @override
  String chatSavedOf(String who, String name) {
    String _temp0 = intl.Intl.selectLogic(who, {
      'mineOwn': 'Bạn đã lưu ảnh của chính mình',
      'mineTheirs': 'Bạn đã lưu ảnh của $name',
      'theirsOwn': '$name đã lưu ảnh của chính mình',
      'other': '$name đã lưu ảnh của bạn',
    });
    return '$_temp0';
  }

  @override
  String chatEventYou(String event) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': 'Bạn đã chụp màn hình',
      'recording': 'Bạn đã quay màn hình',
      'saved': 'Bạn đã lưu một ảnh',
      'ttlOff': 'Bạn đã tắt tự xóa',
      'ttlAskOff': 'Bạn đề nghị tắt tự xóa',
      'other': 'Bạn giữ nguyên tự xóa',
    });
    return '$_temp0';
  }

  @override
  String chatEventThey(String event, String name) {
    String _temp0 = intl.Intl.selectLogic(event, {
      'screenshot': '$name đã chụp màn hình',
      'recording': '$name đã quay màn hình',
      'saved': '$name đã lưu một ảnh',
      'ttlOff': '$name đã tắt tự xóa',
      'ttlAskOff': '$name đề nghị tắt tự xóa',
      'other': '$name giữ nguyên tự xóa',
    });
    return '$_temp0';
  }

  @override
  String chatTtlYouSet(String choice) {
    return 'Bạn đặt tự xóa: $choice';
  }

  @override
  String chatTtlTheySet(String name, String choice) {
    return '$name đặt tự xóa: $choice';
  }

  @override
  String chatTtlYouAsked(String choice) {
    return 'Bạn đề nghị tự xóa: $choice';
  }

  @override
  String chatTtlTheyAsked(String name, String choice) {
    return '$name đề nghị tự xóa: $choice';
  }

  @override
  String get chatCallNotConnected => 'Cuộc gọi không kết nối được';

  @override
  String get chatCallNoAnswer => 'Cuộc gọi · Không trả lời';

  @override
  String get chatCallMissed => 'Cuộc gọi nhỡ';

  @override
  String chatCallTheyDeclined(String name) {
    return '$name đã từ chối cuộc gọi';
  }

  @override
  String get chatCallYouDeclined => 'Bạn đã từ chối cuộc gọi';

  @override
  String chatCallYou(String length) {
    return 'Bạn đã gọi · $length';
  }

  @override
  String chatCallThey(String name, String length) {
    return '$name đã gọi · $length';
  }

  @override
  String get chatUpdateApp => 'Cập nhật ứng dụng để xem';

  @override
  String get chatCallAgain => 'Gọi lại';

  @override
  String get chatCallBack => 'Gọi lại';

  @override
  String get chatView => 'Xem';

  @override
  String get chatTtlChanged => '✓ Đã đổi';

  @override
  String chatTtlTheyKept(String name) {
    return '$name giữ nguyên';
  }

  @override
  String get chatTtlYouKept => 'Bạn giữ nguyên';

  @override
  String chatTtlTheyOff(String name) {
    return '$name đã tắt';
  }

  @override
  String get chatTtlYouOff => 'Bạn đã tắt';

  @override
  String chatTtlTheyPicked(String name, String choice) {
    return '$name chọn $choice';
  }

  @override
  String chatTtlYouPicked(String choice) {
    return 'Bạn chọn $choice';
  }

  @override
  String get chatTtlReplaced => 'Đã thay thế';

  @override
  String get chatDecline => 'Từ chối';

  @override
  String get chatAccept => 'Đồng ý';

  @override
  String chatWaitingFor(String name) {
    return 'Đang chờ $name';
  }

  @override
  String get chatNotChanged => 'Không đổi';

  @override
  String get chatSnap => 'Snap';

  @override
  String get chatPhoto => 'Ảnh';

  @override
  String chatViewsLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $countString lần xem',
      one: 'Còn $countString lần xem',
    );
    return '$_temp0';
  }

  @override
  String get chatSending => 'Đang gửi…';

  @override
  String chatTimes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lần',
      two: 'hai lần',
      one: 'một lần',
    );
    return '$_temp0';
  }

  @override
  String get chatDelivered => 'Đã gửi đến';

  @override
  String chatDeliveredOpens(String times) {
    return 'Đã gửi đến · mở được $times';
  }

  @override
  String get chatOpened => 'Đã mở';

  @override
  String get chatSeenLocked => 'Đã xem · đã khóa';

  @override
  String chatSeenAllLocked(String seen, String limit) {
    return 'Đã xem $seen/$limit · đã khóa';
  }

  @override
  String chatSeenLeft(String seen, String limit, String left) {
    return 'Đã xem $seen/$limit · $left';
  }

  @override
  String chatSeenByMe(String seen, String limit, String left) {
    return '$seen/$limit đã xem · $left';
  }

  @override
  String get chatTapDownload => 'Chạm để tải xuống';

  @override
  String get chatDownloadsOnline => 'Tải xuống khi bạn có mạng';

  @override
  String chatLoadingPct(String percent) {
    return 'Đang tải… $percent%';
  }

  @override
  String get chatLoading => 'Đang tải…';

  @override
  String get chatTapView => 'Chạm để xem';

  @override
  String get chatTapViewPhoto => 'Chạm để xem ảnh';

  @override
  String chatPhotosFailed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ảnh chưa gửi được · chạm để thử lại',
      one: '$countString ảnh chưa gửi được · chạm để thử lại',
    );
    return '$_temp0';
  }

  @override
  String get chatWaitingInternet => 'Đang chờ mạng';

  @override
  String chatSendingPhotos(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Đang gửi $countString ảnh…';
  }

  @override
  String chatSendingOf(String number, String total) {
    return 'Đang gửi $number trên $total…';
  }

  @override
  String get chatRemove => 'Gỡ';

  @override
  String get chatStopSending => 'Dừng gửi';

  @override
  String chatTapRetry(String error) {
    return '$error · Chạm để thử lại';
  }

  @override
  String get chatWaiting => 'Đang chờ…';

  @override
  String chatPreparing(String percent) {
    return 'Đang chuẩn bị… $percent%';
  }

  @override
  String chatSendingPct(String percent) {
    return 'Đang gửi… $percent%';
  }

  @override
  String chatVoiceLength(String length) {
    return '🎤 Thoại · $length';
  }

  @override
  String chatPreview(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': '📷 Ảnh',
      'voice': '🎤 Tin thoại',
      'other': '🎥 Snap',
    });
    return '$_temp0';
  }

  @override
  String get chatDeletedMessage => '🚫 Tin nhắn đã xóa';

  @override
  String get chatSaved => 'Đã lưu';

  @override
  String get chatSeen => 'Đã xem';

  @override
  String chatTtlTip(String label) {
    return 'Tin nhắn tự xóa: $label';
  }

  @override
  String get chatCancelReply => 'Hủy trả lời';

  @override
  String get chatSendSnapTip => 'Gửi snap tự xóa';

  @override
  String callLengthSec(String s) {
    return '$s giây';
  }

  @override
  String callLengthMin(String m) {
    return '$m phút';
  }

  @override
  String callLengthMinSec(String m, String s) {
    return '$m phút $s giây';
  }

  @override
  String callLengthHr(String h) {
    return '$h giờ';
  }

  @override
  String callLengthHrMin(String h, String m) {
    return '$h giờ $m phút';
  }

  @override
  String get chatSaveToPhone => 'Lưu vào điện thoại';

  @override
  String get chatKept => 'Tin nhắn được giữ lại. Chạm để chúng tự xóa.';

  @override
  String get chatGoViewed => 'Tin nhắn biến mất khi đã xem và đóng trò chuyện.';

  @override
  String chatGoAfter(String label) {
    return 'Tin nhắn biến mất sau $label.';
  }

  @override
  String get chatStarterHeyCouple => 'Này cậu 💜';

  @override
  String get chatStarterThinking => 'Đang nghĩ về cậu 🥰';

  @override
  String get chatStarterDay => 'Hôm nay của cậu thế nào?';

  @override
  String get chatStarterHeyFriend => 'Này cậu 👋';

  @override
  String get chatStarterGuess => 'Đoán xem có chuyện gì 😄';

  @override
  String chatSayHi(String name) {
    return 'Chào $name đi nào';
  }

  @override
  String get chatOnlyTwo =>
      'Chỉ hai bạn thôi. Không ai khác thấy được cuộc trò chuyện này.';

  @override
  String get chatNewest => 'Tin nhắn mới nhất';

  @override
  String get snapNoCamera => 'Điện thoại này không có máy ảnh';

  @override
  String get snapAllowCamera => 'Cho phép máy ảnh trong Cài đặt để gửi snap';

  @override
  String get snapAllowMic => 'Cho phép micrô trong Cài đặt để gửi snap';

  @override
  String get snapCameraFailed => 'Không khởi động được máy ảnh';

  @override
  String get snapTapStart => 'Chạm để bắt đầu, chạm lần nữa để dừng';

  @override
  String get commonOpenSettings => 'Mở Cài đặt';

  @override
  String get commonClose => 'Đóng';

  @override
  String snapSeconds(String seconds) {
    return 'Snap $seconds giây';
  }

  @override
  String get snapStop => 'Dừng quay';

  @override
  String get snapStart => 'Bắt đầu quay';

  @override
  String get snapSwitch => 'Đổi máy ảnh';

  @override
  String get snapTapStop => 'Chạm để dừng';

  @override
  String snapTapRecord(String seconds) {
    return 'Chạm để quay, tối đa $seconds giây';
  }

  @override
  String get photoCamera => 'Máy ảnh';

  @override
  String get photoGallery => 'Thư viện';

  @override
  String get photoStaysHint =>
      'Ảnh ở lại trong trò chuyện như mọi tin nhắn khác.';

  @override
  String photoViewsHint(String name, String times) {
    return '$name có thể mở $times, rồi ảnh sẽ khóa. Người ấy không lưu được, và bạn sẽ biết nếu họ chụp màn hình.';
  }

  @override
  String get photoNoLimit => 'Không giới hạn';

  @override
  String photoTimesUnit(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'lần',
      one: 'lần',
    );
    return '$_temp0';
  }

  @override
  String photoViewTimes(String times) {
    return 'Xem $times';
  }

  @override
  String get photoSend => 'Gửi ảnh';

  @override
  String get snapSendTitle => 'Gửi snap';

  @override
  String snapSendHint(String name, String times) {
    return '$name có thể xem $times, rồi nó biến mất. Người ấy không lưu được, và bạn sẽ biết nếu họ chụp màn hình.';
  }

  @override
  String get snapSend => 'Gửi snap';

  @override
  String get snapOpenFailed => 'Không mở được. Thử lại nhé.';

  @override
  String snapFrom(String name) {
    return '🎥 Snap từ $name';
  }

  @override
  String photoFrom(String name) {
    return '📷 Ảnh từ $name';
  }

  @override
  String get snapLast => 'Lần cuối, rồi nó biến mất';

  @override
  String get photoLast => 'Lần xem cuối, rồi nó khóa 🔒';

  @override
  String snapLeftAfter(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Còn $countString lần xem sau lần này',
      one: 'Còn $countString lần xem sau lần này',
    );
    return '$_temp0';
  }

  @override
  String photoTapClose(String text) {
    return '$text · chạm để đóng';
  }

  @override
  String get voiceCancel => 'Hủy ghi âm';

  @override
  String get voiceSend => 'Gửi tin thoại';

  @override
  String get voiceFailed => 'Không phát được tin thoại đó';

  @override
  String get voicePause => 'Tạm dừng';

  @override
  String get voicePlay => 'Phát tin thoại';

  @override
  String voiceSpeed(String speed) {
    return 'Tốc độ phát $speed';
  }

  @override
  String get cameraOffTitle => 'Máy ảnh đang tắt với Duosy';

  @override
  String get cameraOffBody =>
      'Bật máy ảnh cho Duosy trong Cài đặt để chụp ảnh.';

  @override
  String reactedOne(String name, String emoji) {
    return '$name đã thả $emoji';
  }

  @override
  String reactedToo(String name, String emoji) {
    return '$name cũng đã thả $emoji';
  }

  @override
  String reactRemove(String emoji) {
    return 'Gỡ cảm xúc $emoji';
  }

  @override
  String reactWith(String emoji) {
    return 'Thả $emoji';
  }

  @override
  String get replyLove => 'Thích quá 😍';

  @override
  String get replyMissFriend => 'Nhớ cậu 🤗';

  @override
  String get replyMissCouple => 'Nhớ cậu 💕';

  @override
  String get replyHaha => 'Haha 😂';

  @override
  String get replyCallMe => 'Gọi mình nhé? 📞';

  @override
  String get replyAww => 'Dễ thương ghê 🥺';

  @override
  String get replySame => 'Mình cũng vậy! ✨';

  @override
  String get sendQueued => 'Không có mạng. Nó sẽ tự gửi khi bạn có mạng lại 📶';

  @override
  String replySent(String name, String emoji) {
    return 'Đã gửi cho $name $emoji';
  }

  @override
  String get replyFromSecret => 'Từ người hâm mộ bí mật 🕵️';

  @override
  String replyFrom(String name) {
    return 'Từ $name';
  }

  @override
  String get replyNothing => 'Chưa có gì';

  @override
  String get replyNothingHint =>
      'Khi người ấy gửi gì đó, nó hiện ở đây và trên tiện ích của bạn.';

  @override
  String get replyQuick => 'Trả lời nhanh';

  @override
  String get replyHeart => 'Gửi trái tim';

  @override
  String stickerPack(String pack) {
    String _temp0 = intl.Intl.selectLogic(pack, {
      'Besties': 'Bạn thân',
      'Love': 'Tình yêu',
      'Fun': 'Vui nhộn',
      'Cozy': 'Ấm cúng',
      'other': 'Theo mùa',
    });
    return '$_temp0';
  }

  @override
  String get sendAnotherPhoto => 'Ảnh khác';

  @override
  String get sendAnotherHint => 'Nhãn dán và chú thích vẫn được giữ.';

  @override
  String get sendLocationBuild =>
      'Bản dựng này chưa sẵn sàng cho vị trí — dừng ứng dụng rồi chạy lại.';

  @override
  String sendLocationOpenFailed(String error) {
    return 'Không mở được máy ảnh hoặc vị trí ($error).';
  }

  @override
  String get sendLocationNotFound =>
      'Không tìm thấy vị trí của bạn. Thử lại nhé.';

  @override
  String get sendAnonymous =>
      'Đã gửi ẩn danh 🕵️ Tiết lộ từ Kỷ niệm khi bạn sẵn sàng';

  @override
  String sendDone(String name, String emoji) {
    return 'Đã gửi đến tiện ích của $name $emoji';
  }

  @override
  String sendLimitTitle(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Hôm nay bạn đã gửi $countString';
  }

  @override
  String sendLimitAd(String number) {
    return 'Gửi không giới hạn với Duosy Plus — cho cả hai. Hoặc xem một quảng cáo ngắn để có thêm +$number hôm nay.';
  }

  @override
  String get sendLimitTomorrow =>
      'Gửi không giới hạn với Duosy Plus — cho cả hai. Hoặc gửi tiếp vào ngày mai.';

  @override
  String sendWatchAd(String number) {
    return 'Xem quảng cáo để có +$number';
  }

  @override
  String sendUnlocked(String number) {
    return 'Đã mở thêm +$number lượt gửi cho hôm nay';
  }

  @override
  String get sendSaveMemories => 'Lưu cả vào Kỷ niệm';

  @override
  String get sendSecret => 'Gửi như người hâm mộ bí mật 🕵️';

  @override
  String sendSecretHint(String name) {
    return '$name sẽ không biết là bạn cho đến khi bạn tiết lộ';
  }

  @override
  String sendToWidget(String name) {
    return 'Gửi đến tiện ích của $name';
  }

  @override
  String sendLeftToday(String left, String total) {
    return 'Hôm nay còn $left trên $total';
  }

  @override
  String get sendNote => 'Lời nhắn';

  @override
  String get sendDoodle => 'Hình vẽ';

  @override
  String get sendLocation => 'Vị trí';

  @override
  String get sendPhotoHint =>
      'Chụm để đổi cỡ, kéo để di chuyển, chạm hai lần để vừa khung hoặc lấp đầy';

  @override
  String get sendStickerHint =>
      'Kéo nhãn dán để di chuyển, chụm để đổi cỡ, nhấn giữ để gỡ';

  @override
  String get sendShareMoment => 'Chia sẻ khoảnh khắc';

  @override
  String get sendRotate => 'Xoay';

  @override
  String get sendAddSticker => 'Thêm nhãn dán';

  @override
  String get sendOtherPhoto => 'Chọn ảnh khác';

  @override
  String get sendPenSize => 'Cỡ bút';

  @override
  String get sendEraser => 'Tẩy';

  @override
  String get sendDrawOver => 'Vẽ lên ảnh';

  @override
  String get sendRemovePhoto => 'Gỡ ảnh';

  @override
  String get sendWhere => 'Cho thấy bạn đang ở đâu';

  @override
  String get sendWhereHint =>
      'Chụp một tấm — chúng tôi sẽ đóng dấu địa điểm và giờ của bạn.';

  @override
  String get sendOpenCamera => 'Mở máy ảnh';

  @override
  String get sendUpdateLocation => 'Cập nhật vị trí';

  @override
  String get sendRetake => 'Chụp lại';

  @override
  String get sendFinding => 'Đang tìm vị trí của bạn…';

  @override
  String get sendNoLocation => 'Không có vị trí';

  @override
  String get sendHere => 'Đang ở đây';

  @override
  String get sendPenColour => 'Màu bút';

  @override
  String get sendCaption => 'Thêm chú thích';

  @override
  String get sendWriteSweet => 'Viết gì đó ngọt ngào…';

  @override
  String sendBackground(String name) {
    return 'Nền $name';
  }

  @override
  String sendFont(String font) {
    String _temp0 = intl.Intl.selectLogic(font, {
      'rounded': 'Tròn',
      'serif': 'Có chân',
      'other': 'Đơn cách',
    });
    return '$_temp0';
  }

  @override
  String get memTitle => 'Kỷ niệm';

  @override
  String memKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'photo': 'Ảnh',
      'note': 'Lời nhắn',
      'doodle': 'Hình vẽ',
      'location': 'Vị trí',
      'other': 'Kỷ niệm',
    });
    return '$_temp0';
  }

  @override
  String get memSampleHaha => 'Haha mình thích cái này 😂';

  @override
  String get memStart => 'Sổ kỷ niệm của bạn bắt đầu từ đây';

  @override
  String get memStartBody =>
      'Mọi thứ hai bạn gửi được lưu ở đây, theo từng tháng.';

  @override
  String get memSend => 'Gửi gì đó';

  @override
  String get memAdmirer => 'Một người hâm mộ bí mật 🕵️';

  @override
  String get commonShare => 'Chia sẻ';

  @override
  String get memTakeBack => 'Thu hồi';

  @override
  String get memTakeBackTitle => 'Thu hồi mục này?';

  @override
  String memTakeBackBody(String name) {
    return 'Nó sẽ biến mất với cả hai, và khỏi tiện ích của $name.';
  }

  @override
  String get memTakenBack => 'Đã thu hồi';

  @override
  String get memNotFound => 'Không tìm thấy';

  @override
  String get memYouRevealed => 'Bạn đã lộ diện 💘';

  @override
  String memAdmirerWas(String name) {
    return 'Người hâm mộ bí mật của bạn là $name 💘';
  }

  @override
  String get memGuess => 'Từ một người hâm mộ bí mật… đoán xem ai? 👀';

  @override
  String get memSentSecret => 'Đã gửi ẩn danh · Tiết lộ đó là bạn';

  @override
  String get memRevealTitle => 'Tiết lộ bản thân?';

  @override
  String memRevealBody(String name) {
    return '$name sẽ biết cái này là từ bạn.';
  }

  @override
  String get memReveal => 'Tiết lộ';

  @override
  String get memRevealed => 'Đã tiết lộ! 💘';

  @override
  String get calTitle => 'Lịch của chúng mình';

  @override
  String get commonAdd => 'Thêm';

  @override
  String get calComingUp => 'Sắp tới';

  @override
  String get calTodayBang => 'Hôm nay!';

  @override
  String get calNothing => 'Chưa có kế hoạch';

  @override
  String get calNothingHint => 'Chạm để lên kế hoạch cùng nhau 💫';

  @override
  String get calPlanSomething => 'Lên kế hoạch';

  @override
  String get calPrevMonth => 'Tháng trước';

  @override
  String get calNextMonth => 'Tháng sau';

  @override
  String calEvents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString sự kiện',
      one: '$countString sự kiện',
    );
    return '$_temp0';
  }

  @override
  String calTimeFor(String time, String name) {
    return '$time với $name';
  }

  @override
  String get calDeleteTitle => 'Xóa mục này?';

  @override
  String calDeleteBody(String title) {
    return '“$title” sẽ bị gỡ với cả hai.';
  }

  @override
  String calUntilIn(String date) {
    return 'đến $date';
  }

  @override
  String get calAllDay => 'Cả ngày';

  @override
  String get calAllDayIn => 'cả ngày';

  @override
  String get calEveryYearIn => 'mỗi năm';

  @override
  String get calOnlineIn => 'trực tuyến';

  @override
  String get calInPersonIn => 'gặp trực tiếp';

  @override
  String calDaysShort(String days) {
    return '$days ngày';
  }

  @override
  String calDeleteNamed(String title) {
    return 'Xóa $title';
  }

  @override
  String get unitMin => 'phút';

  @override
  String unitHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giờ',
      one: 'giờ',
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
      other: 'ngày',
      one: 'ngày',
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
      other: 'tuần',
      one: 'tuần',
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
      other: '$countString phút',
      one: '$countString phút',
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
      other: '$countString giờ',
      one: '$countString giờ',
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
      other: '$countString tuần',
      one: '$countString tuần',
    );
    return '$_temp0';
  }

  @override
  String get remindAtTime => 'Đúng giờ';

  @override
  String get remindOnDay => 'Trong ngày đó';

  @override
  String get remindAtTimeIn => 'đúng giờ';

  @override
  String get remindOnDayIn => 'trong ngày đó';

  @override
  String remindBefore(String span) {
    return 'trước $span';
  }

  @override
  String remindDayAt(int count, String time) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trước $countString ngày lúc $time',
      one: 'Trước $countString ngày lúc $time',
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
      other: 'trước $countString ngày lúc $time',
      one: 'trước $countString ngày lúc $time',
    );
    return '$_temp0';
  }

  @override
  String remindWhenAt(String when, String clock) {
    return '$when lúc $clock';
  }

  @override
  String get remindTitle => 'Nhắc chúng mình trước';

  @override
  String remindNow(String when, String again) {
    return 'Hiện tại: $when, và lần nữa $again.';
  }

  @override
  String remindBoth(String again) {
    return 'Cả hai đều nhận thông báo, và lần nữa $again.';
  }

  @override
  String get remindCustom => 'Tùy chỉnh';

  @override
  String remindWholeDays(String when) {
    return 'Lời nhắc cả ngày tính theo ngày trọn: $when';
  }

  @override
  String get calPickEmoji => 'Chọn emoji';

  @override
  String get calPickEmojiHint => 'Hiện trên lịch và đếm ngược';

  @override
  String get calPlanWhat => 'Kế hoạch là gì?';

  @override
  String get calChangeEmoji => 'Đổi emoji';

  @override
  String get calPlaceOnline => 'Liên kết hoặc ứng dụng gọi (không bắt buộc)';

  @override
  String get calPlace => 'Ở đâu (không bắt buộc)';

  @override
  String get calSetNotes => 'Ghi chú';

  @override
  String get calSetYearly => 'Mỗi năm';

  @override
  String get calSetCountdown => 'Đếm ngược';

  @override
  String get calMoreDate => 'Ghi chú, lặp lại, đếm ngược';

  @override
  String get calMoreAll => 'Địa điểm, ghi chú, lặp lại, đếm ngược';

  @override
  String get calNameFirst => 'Đặt tên trước đã';

  @override
  String get calHintDate => 'Ăn tối ở quán quen';

  @override
  String get calHintTrip => 'Chuyến đi Đà Lạt';

  @override
  String get calHintCall => 'Gọi điện thật lâu';

  @override
  String get calHintBirthday => 'Sinh nhật của An';

  @override
  String get calHintOther => 'Có chuyện gì vậy?';

  @override
  String get calAddOurs => 'Thêm vào lịch chung';

  @override
  String get commonEdit => 'Sửa';

  @override
  String calPlanA(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Lên kế hoạch đi chơi',
      'other': 'Lên kế hoạch hẹn hò',
    });
    return '$_temp0';
  }

  @override
  String get calAdd => 'Thêm vào lịch';

  @override
  String get calPassed => 'Thời điểm này đã qua. Chạm để đổi.';

  @override
  String calTheirsNote(String theirs) {
    return 'Tức là $theirs. Lời nhắc đến cả hai cùng một lúc.';
  }

  @override
  String get calInPerson => 'Gặp trực tiếp';

  @override
  String get calOnline => 'Trực tuyến';

  @override
  String get calRemindUs => 'Nhắc chúng mình';

  @override
  String get calAlarm => 'Reo như báo thức';

  @override
  String get calAlarmHint => 'Cả hai điện thoại reo cho đến khi tắt';

  @override
  String calRings(String when) {
    return 'Điện thoại của hai bạn reo $when, cả khi không có mạng.';
  }

  @override
  String calNotified(String when) {
    return 'Cả hai nhận thông báo $when.';
  }

  @override
  String calNotifiedTwice(String when, String again) {
    return 'Cả hai nhận thông báo $when, và lần nữa $again.';
  }

  @override
  String calOpensDay(String clock) {
    return 'Trong ngày lúc $clock, nó cũng mở trên màn hình của cả hai, không có âm thanh.';
  }

  @override
  String get calOpensTime =>
      'Đúng giờ, nó cũng mở trên màn hình của cả hai, không có âm thanh.';

  @override
  String get calMore => 'Thêm tùy chọn';

  @override
  String get calRepeats => 'Lặp lại mỗi năm';

  @override
  String get calRepeatsHint => 'Sinh nhật, ngày kỷ niệm';

  @override
  String get calShowCountdown => 'Hiện dưới dạng đếm ngược';

  @override
  String calCountdownFree(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gói miễn phí gồm $countString đếm ngược',
      one: 'Gói miễn phí gồm $countString đếm ngược',
    );
    return '$_temp0';
  }

  @override
  String get calCountdownHint => 'To trên Trang chủ và trên tiện ích đếm ngược';

  @override
  String get calNotesHint => 'Ghi chú (không bắt buộc)';

  @override
  String get remindTooClose => 'Gần quá rồi: cả hai sẽ được nhắc trong ngày đó';

  @override
  String get remindPassed => 'Thời điểm này đã qua';

  @override
  String get remindHelpOn => 'Nhắc vào ngày';

  @override
  String get remindHelpAt => 'Nhắc lúc';

  @override
  String get remindErrBefore => 'Chọn thời điểm trước sự kiện';

  @override
  String get remindErrMax => 'Chọn tối đa 60 ngày trước';

  @override
  String get remindErrPassed => 'Thời điểm đó đã qua';

  @override
  String get remindErrMidnight => 'Chọn giờ sau nửa đêm';

  @override
  String get remindAskDays => 'Nhắc cả hai trước bao nhiêu ngày?';

  @override
  String get remindAskLong => 'Nhắc cả hai trước bao lâu?';

  @override
  String get remindLongHint => 'Trước bao lâu';

  @override
  String remindUnit(String unit) {
    String _temp0 = intl.Intl.selectLogic(unit, {
      'minutes': 'phút',
      'hours': 'giờ',
      'other': 'ngày',
    });
    return '$_temp0';
  }

  @override
  String get remindMax => 'Chọn tối đa 60 ngày';

  @override
  String get remindOrDay => 'Hoặc chọn thứ và giờ';

  @override
  String get remindOrDate => 'Hoặc chọn ngày và giờ';

  @override
  String get commonSet => 'Đặt';

  @override
  String eventCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'romantic': 'Hẹn hò',
      'hangout': 'Đi chơi',
      'meetup': 'Gặp mặt',
      'trip': 'Chuyến đi',
      'call': 'Gọi điện',
      'birthday': 'Sinh nhật',
      'anniversary': 'Kỷ niệm',
      'other': 'Khác',
    });
    return '$_temp0';
  }

  @override
  String get whenTitle => 'Khi nào?';

  @override
  String get whenTime => 'Vào một giờ';

  @override
  String get whenDays => 'Nhiều ngày';

  @override
  String whenFrom(String date) {
    return 'Từ $date';
  }

  @override
  String whenUntil(String date) {
    return 'Đến $date';
  }

  @override
  String get whenHour => 'Giờ';

  @override
  String get whenMinute => 'Phút';

  @override
  String get opensReady => 'Sẵn sàng mở';

  @override
  String opensWhen(String when) {
    return 'Mở $when';
  }

  @override
  String opensForWhen(String name, String when) {
    return 'Mở cho $name $when';
  }

  @override
  String opensMin(String minutes) {
    return 'sau $minutes phút';
  }

  @override
  String opensDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sau $countString ngày',
      one: 'sau $countString ngày',
    );
    return '$_temp0';
  }

  @override
  String opensToday(String time) {
    return 'hôm nay lúc $time';
  }

  @override
  String opensTomorrow(String time) {
    return 'ngày mai lúc $time';
  }

  @override
  String opensDayAt(String day, String time) {
    return '$day lúc $time';
  }

  @override
  String timeTheirs(String time) {
    return '$time giờ của người ấy';
  }

  @override
  String get photoAdd => 'Thêm ảnh';

  @override
  String get photoChange => 'Đổi ảnh';

  @override
  String get capsuleFailed => 'Không mở được. Thử lại sau nhé.';

  @override
  String get lettersTitle => 'Thư từ tương lai';

  @override
  String get lettersEmpty => 'Viết cho tương lai';

  @override
  String lettersEmptyBody(String name) {
    return 'Niêm phong một lá thư, một tấm ảnh hay một lời hứa cho $name. Nó mở vào ngày bạn chọn: ngày kỷ niệm, một chuyến đi, hay một thứ Ba bất kỳ.';
  }

  @override
  String get lettersWrite => 'Viết thư';

  @override
  String lettersForYou(String name) {
    return 'Cho bạn từ $name';
  }

  @override
  String letterFrom(String name) {
    return 'Thư từ $name';
  }

  @override
  String letterFor(String name) {
    return 'Thư cho $name';
  }

  @override
  String letterOpened(String date) {
    return 'Đã mở $date';
  }

  @override
  String get lettersByYou => 'Bạn đã viết';

  @override
  String letterRead(String name, String date, String emoji) {
    return '$name đã đọc $date $emoji';
  }

  @override
  String letterDelivered(String name) {
    return 'Đã đến — chờ $name mở';
  }

  @override
  String get letterTitleMiss => 'Mở khi cậu nhớ mình';

  @override
  String get letterTitleSad => 'Mở khi cậu buồn';

  @override
  String get letterTitleSleep => 'Mở khi cậu không ngủ được';

  @override
  String get letterTitleFriends => 'Mở vào ngày kỷ niệm tình bạn';

  @override
  String get letterTitleCouple => 'Mở vào ngày kỷ niệm của chúng mình';

  @override
  String get letterTitleLaugh => 'Mở khi cậu cần một trận cười';

  @override
  String get letterTitleBirthday => 'Mở vào sinh nhật cậu';

  @override
  String get letterTomorrow => 'Ngày mai';

  @override
  String get letterInWeek => 'Một tuần nữa';

  @override
  String get letterInMonth => 'Một tháng nữa';

  @override
  String get letterInYear => 'Một năm nữa';

  @override
  String get letterOurFriends => 'Kỷ niệm tình bạn 👯';

  @override
  String get letterOurCouple => 'Ngày kỷ niệm 💞';

  @override
  String get letterWhenHelp => 'Khi nào thì mở?';

  @override
  String get letterFuture => 'Chọn một thời điểm trong tương lai';

  @override
  String get letterChoose => 'Chọn lúc thư mở';

  @override
  String letterSealed(String emoji, String when) {
    return 'Đã niêm phong $emoji mở $when';
  }

  @override
  String get letterEnvelope => 'Trên phong bì';

  @override
  String get letterYours => 'Thư của bạn';

  @override
  String letterDear(String name) {
    return '$name thân yêu,';
  }

  @override
  String get letterPhoto => 'Kẹp một tấm ảnh bên trong';

  @override
  String get letterWhen => 'Khi nào thư mở?';

  @override
  String get letterPickDate => 'Chọn ngày';

  @override
  String get letterSeal => 'Niêm phong thư';

  @override
  String letterSealHint(String name) {
    return '$name sẽ thấy phong bì, nhưng không thấy bên trong, cho đến khi thư mở.';
  }

  @override
  String get letterTitle => 'Thư';

  @override
  String get letterGone => 'Lá thư này không còn nữa';

  @override
  String get letterGoneBody => 'Nó đã bị xóa, nên không có gì để mở ở đây.';

  @override
  String get letterMe => 'Tôi';

  @override
  String letterYoursFor(String name) {
    return 'Thư của bạn cho $name';
  }

  @override
  String get letterDelete => 'Xóa thư';

  @override
  String get letterDeleteTitle => 'Xóa lá thư này?';

  @override
  String letterDeleteBody(String name) {
    return '$name sẽ không nhận được nó.';
  }

  @override
  String get letterYou => 'bạn';

  @override
  String get letterShare => 'Chia sẻ lá thư này';

  @override
  String get letterNoPeek => 'Không nhìn trộm nha! 🙈';

  @override
  String letterLeftDays(String n) {
    return '$n ngày';
  }

  @override
  String letterLeftHours(String n) {
    return '$n giờ';
  }

  @override
  String letterLeftMin(String n) {
    return '$n phút';
  }

  @override
  String letterSealedUntil(String date) {
    return 'Niêm phong đến $date';
  }

  @override
  String letterToGo(String left) {
    return 'còn $left';
  }

  @override
  String letterWritten(String date) {
    return 'Viết $date';
  }

  @override
  String get letterOpen => 'Mở thư';

  @override
  String letterShareText(String emoji, String url) {
    return 'Một lá thư đã chờ đến đúng ngày của nó $emoji\nDuosy là ứng dụng cho cặp đôi và bạn thân: viết thư bây giờ, và nó mở vào ngày bạn chọn. Thử cùng người ấy nhé: $url';
  }

  @override
  String get letterSharePicture => 'Đây là hình mọi người sẽ thấy';

  @override
  String get plusBanner =>
      'Gửi không giới hạn và hơn thế với Duosy Plus — cho cả hai ✨';

  @override
  String get todoNewList => 'Danh sách mới';

  @override
  String get todoEditList => 'Sửa danh sách';

  @override
  String get todoNewListHint =>
      'Đi chợ, chuẩn bị chuyến đi, việc nhà… mỗi thứ một danh sách';

  @override
  String get todoEditListHint => 'Đổi tên hoặc chọn emoji mới';

  @override
  String get todoListExample => 'Đi chợ, Chuẩn bị chuyến đi…';

  @override
  String get commonEmoji => 'Emoji';

  @override
  String get todoSaveList => 'Lưu danh sách';

  @override
  String get todoDeleteList => 'Xóa danh sách';

  @override
  String commonDeleteNamed(String title) {
    return 'Xóa “$title”?';
  }

  @override
  String get todoDeleteListBody => 'Các việc trong đó cũng bị xóa, với cả hai.';

  @override
  String get todoTitle => 'Việc cần làm';

  @override
  String get todoNewTask => 'Việc mới';

  @override
  String get todoEditTask => 'Sửa việc';

  @override
  String get todoForWho => 'Cho bạn, cho người ấy, hoặc cho cả hai';

  @override
  String get todoShowAll => 'Hiện tất cả';

  @override
  String get todoShowMine => 'Chỉ hiện việc của tôi';

  @override
  String get commonAll => 'Tất cả';

  @override
  String get todoToDo => 'Cần làm';

  @override
  String todoForYou(String num) {
    return '$num cho bạn';
  }

  @override
  String todoOverdueCount(String num) {
    return '$num quá hạn';
  }

  @override
  String get todoAllDone => 'Xong hết rồi!';

  @override
  String todoLeft(String num) {
    return 'Còn $num việc';
  }

  @override
  String get todoTeamwork => 'Không còn gì ở đây. Phối hợp tốt lắm 💜';

  @override
  String get todoJustYours => 'Chỉ việc của bạn';

  @override
  String get todoTogether => 'Cùng nhau đánh dấu xong nhé';

  @override
  String get todoNoneYou => 'Không có gì cho bạn!';

  @override
  String get todoNone => 'Không có gì phải làm!';

  @override
  String get todoNoneBody =>
      'Thêm một việc cho bạn, cho người ấy, hoặc cho cả hai.';

  @override
  String get todoBoth => 'Cả hai';

  @override
  String get todoFirst => 'Thêm việc đầu tiên';

  @override
  String get commonAllDoneHere => 'Ở đây xong hết rồi';

  @override
  String get todoTicked => 'Mọi việc trong danh sách đã xong';

  @override
  String todoDoneCount(String num) {
    return 'Đã xong ($num)';
  }

  @override
  String todoOverdue(String date) {
    return 'Quá hạn · $date';
  }

  @override
  String todoDoneBy(String name) {
    return '$name đã làm xong';
  }

  @override
  String get todoMarkUndone => 'Đánh dấu chưa xong';

  @override
  String get todoMarkDone => 'Đánh dấu đã xong';

  @override
  String get todoAdd => 'Thêm việc';

  @override
  String get todoWeekend => 'Cuối tuần này';

  @override
  String get todoWhat => 'Cần làm gì?';

  @override
  String get todoList => 'Danh sách';

  @override
  String get todoWho => 'Ai làm?';

  @override
  String get commonWhen => 'Khi nào?';

  @override
  String get todoNoDate => 'Không có ngày';

  @override
  String get todoAddTask => 'Thêm việc';

  @override
  String get todoDeleteTask => 'Xóa việc';

  @override
  String get wishTitle => 'Điều ước';

  @override
  String get wishTogether => 'Cùng nhau';

  @override
  String get wishGifts => 'Quà tặng';

  @override
  String get wishIdeas => 'Ý tưởng để thử';

  @override
  String get wishNothing => 'Ở đây chưa có gì';

  @override
  String get wishAddBelow => 'Thêm bằng nút bên dưới';

  @override
  String get wishAllDone => 'Hai bạn đã cùng làm hết danh sách này';

  @override
  String wishTheirs(String name) {
    return '$name ước có';
  }

  @override
  String get wishHint => 'Gợi ý nhẹ là có danh sách này đi 😉';

  @override
  String get wishYours => 'Bạn ước có';

  @override
  String get wishAddLove => 'Thêm những thứ bạn muốn được tặng';

  @override
  String wishOnlyYou(String name) {
    return 'Chỉ bạn sửa được. $name thấy danh sách này.';
  }

  @override
  String get wishDreamsDone => 'Mọi ước mơ đã xong!';

  @override
  String wishToTry(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ý tưởng để thử',
      one: '$countString ý tưởng để thử',
    );
    return '$_temp0';
  }

  @override
  String get wishPick => 'Chọn một điều và biến nó thành thật 💫';

  @override
  String wishDoneSoFar(String num, String emoji) {
    return 'Đã cùng làm $num điều $emoji';
  }

  @override
  String get wishSecretTitle => 'Danh sách quà bí mật 🤫';

  @override
  String wishSecretBody(String name) {
    return '$name có thể bí mật đánh dấu “Mình sẽ mua món này”. Bạn sẽ không bao giờ thấy là món nào.';
  }

  @override
  String get wishDream => 'Mơ về những điều sẽ làm';

  @override
  String wishDreamBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Quán để thử, nơi để đi, ý tưởng đi chơi, trải nghiệm. Thêm vào đây rồi cùng nhau đánh dấu xong.',
      'other': 'Quán để thử, nơi để đi, ý tưởng hẹn hò, trải nghiệm. Thêm vào đây rồi cùng nhau đánh dấu xong.',
    });
    return '$_temp0';
  }

  @override
  String get wishAdd => 'Thêm điều ước';

  @override
  String get wishOrStart => 'Hoặc bắt đầu với…';

  @override
  String wishDoneTogether(String num) {
    return 'Đã cùng làm ($num)';
  }

  @override
  String get wishClaimed => 'Bạn sẽ mua món này 🤫';

  @override
  String get wishClaim => 'Mình sẽ mua món này';

  @override
  String get wishGot => 'Có rồi 🎉';

  @override
  String get wishDone => 'Xong ✓';

  @override
  String get wishIGot => 'Tôi có rồi';

  @override
  String get wishWeDid => 'Đã làm được!';

  @override
  String get commonOpenLink => 'Mở liên kết';

  @override
  String get wishAddGift => 'Thêm món quà mong ước';

  @override
  String get wishDeleteTitle => 'Xóa điều ước này?';

  @override
  String get commonRemovedBoth => 'Nó bị gỡ với cả hai.';

  @override
  String get wishNewGift => 'Món quà mong ước mới';

  @override
  String get wishNew => 'Điều ước mới';

  @override
  String get wishGiftIdea => 'Ý tưởng quà';

  @override
  String get wishEdit => 'Sửa điều ước';

  @override
  String get wishKind => 'Loại nào?';

  @override
  String get wishGiftForMe => 'Quà cho tôi';

  @override
  String get wishOnlyYouTitle => 'Chỉ bạn sửa được';

  @override
  String wishCanSay(String name) {
    return '$name có thể bí mật nói “Mình sẽ mua món này”.';
  }

  @override
  String get wishWhatGift => 'Bạn muốn được tặng gì?';

  @override
  String get wishWhichRestaurant => 'Quán nào?';

  @override
  String get wishWhereTo => 'Đi đâu?';

  @override
  String get wishWhatIsIt => 'Đó là gì?';

  @override
  String get wishNotes => 'Ghi chú (cỡ, màu, lý do…)';

  @override
  String get wishLink => 'Liên kết (không bắt buộc)';

  @override
  String get wishPrice => 'Giá (không bắt buộc)';

  @override
  String get wishAddTo => 'Thêm vào điều ước';

  @override
  String dateWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Đi chơi kiểu gì?',
      'other': 'Hẹn hò kiểu gì?',
    });
    return '$_temp0';
  }

  @override
  String get datePickIdea => 'Chọn một ý tưởng, hoặc tự nghĩ ra';

  @override
  String get dateGoalHangout => 'Mục tiêu đi chơi';

  @override
  String get dateGoalDate => 'Mục tiêu hẹn hò';

  @override
  String get dateOftenHangout => 'Bạn muốn đi chơi bao lâu một lần?';

  @override
  String get dateOftenDate => 'Bạn muốn hẹn hò bao lâu một lần?';

  @override
  String get datePerWeek => 'Mỗi tuần';

  @override
  String get datePerMonth => 'Mỗi tháng';

  @override
  String get dateFewer => 'Ít hơn';

  @override
  String get dateMore => 'Nhiều hơn';

  @override
  String get dateSaveGoal => 'Lưu mục tiêu';

  @override
  String get dateRemoveGoal => 'Bỏ mục tiêu';

  @override
  String get dateHangouts => 'Đi chơi';

  @override
  String get dateNight => 'Hẹn hò';

  @override
  String get dateThisMonth => 'tháng này';

  @override
  String get dateHangoutsIn => 'lần đi chơi';

  @override
  String get dateDatesIn => 'lần hẹn hò';

  @override
  String get dateSoFar => 'lần hẹn đến nay';

  @override
  String get dateAvg => 'điểm trung bình';

  @override
  String get dateHow => 'Thế nào?';

  @override
  String dateRate(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Chấm điểm buổi đi chơi, chỉ hai bạn biết',
      'other': 'Chấm điểm buổi hẹn, chỉ hai bạn biết',
    });
    return '$_temp0';
  }

  @override
  String get dateCalendar => 'Lịch';

  @override
  String get dateOurHangouts => 'Những lần đi chơi';

  @override
  String get dateOurDates => 'Những buổi hẹn';

  @override
  String get datePlanHangout => 'Lên kế hoạch đi chơi';

  @override
  String get datePlanDate => 'Lên kế hoạch hẹn hò';

  @override
  String get dateSetHangout => 'Đặt mục tiêu đi chơi';

  @override
  String get dateSetDate => 'Đặt mục tiêu hẹn hò';

  @override
  String dateLikeOne(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Ví dụ mỗi tuần đi chơi một lần. Mình cùng theo dõi nhé.',
      'other': 'Ví dụ mỗi tuần hẹn hò một lần. Mình cùng theo dõi nhé.',
    });
    return '$_temp0';
  }

  @override
  String get dateSetGoal => 'Đặt mục tiêu';

  @override
  String dateReached(String period, String emoji) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Đã đạt mục tiêu tháng này! $emoji',
      'other': 'Đã đạt mục tiêu tuần này! $emoji',
    });
    return '$_temp0';
  }

  @override
  String datePlanned(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Còn $n đã lên lịch tháng này',
      'other': 'Còn $n đã lên lịch tuần này',
    });
    return '$_temp0';
  }

  @override
  String dateToGo(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': 'Còn $n nữa trong tháng này',
      'other': 'Còn $n nữa trong tuần này',
    });
    return '$_temp0';
  }

  @override
  String dateStreak(String period, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '🔥 $n tháng liên tiếp',
      'other': '🔥 $n tuần liên tiếp',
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
      other: '$countString lần đi chơi mỗi tháng',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lần đi chơi mỗi tuần',
    );
    String _temp2 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString buổi hẹn mỗi tháng',
    );
    String _temp3 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString buổi hẹn mỗi tuần',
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
      other: '$countString trái tim',
      one: '$countString trái tim',
    );
    return '$_temp0';
  }

  @override
  String dateGreat(String emoji) {
    return 'Nghe tuyệt quá $emoji';
  }

  @override
  String get dateNoted => 'Cảm ơn! Đã ghi nhớ cho lần sau';

  @override
  String get dateNoneHangout => 'Chưa có buổi đi chơi nào';

  @override
  String get dateNoneDate => 'Chưa có buổi hẹn nào';

  @override
  String get datePutIn => 'Chọn một ý tưởng và cho vào lịch 💫';

  @override
  String get dateFromWish => 'Từ danh sách điều ước';

  @override
  String get dateIdeas => 'Ý tưởng';

  @override
  String get dateOwn => 'Ý tưởng của tôi';

  @override
  String get surTitle => 'Bất ngờ';

  @override
  String surFor(String name) {
    return 'Bất ngờ cho $name';
  }

  @override
  String get surForYou => 'Cho bạn';

  @override
  String get surUnwrapped => 'Đã mở';

  @override
  String get surSent => 'Bạn đã gửi';

  @override
  String surTheyUnwrapped(String name, String emoji) {
    return '$name đã mở $emoji';
  }

  @override
  String surDelivered(String date) {
    return 'Đã đến $date';
  }

  @override
  String surArrives(String when) {
    return 'Sẽ bất ngờ đến $when';
  }

  @override
  String get surCallOffTitle => 'Hủy bất ngờ này?';

  @override
  String surCallOffBody(String name) {
    return 'Nó sẽ không đến. $name chưa từng biết là sắp có.';
  }

  @override
  String get surCallOff => 'Hủy bất ngờ';

  @override
  String get surCalledOff => 'Đã hủy';

  @override
  String surSentYou(String name) {
    return '$name gửi bạn một bất ngờ!';
  }

  @override
  String get surTap => 'Chạm để mở quà';

  @override
  String surFrom(String name, String emoji) {
    return 'Từ $name $emoji';
  }

  @override
  String get surHeartBack => 'Gửi lại trái tim';

  @override
  String get surScheduled => 'Đã hẹn giờ 🤫 Người ấy sẽ không ngờ đâu';

  @override
  String get surSentToast => 'Đã gửi bất ngờ 🎁';

  @override
  String surNoteFor(String name) {
    return 'Lời nhắn bí mật cho $name…';
  }

  @override
  String get surPickPhoto => 'Chọn ảnh';

  @override
  String get surMessage => 'Thêm lời nhắn (không bắt buộc)';

  @override
  String get surCompliment => 'Viết một lời khen';

  @override
  String get surOrPick => 'Hoặc chọn một câu';

  @override
  String get surNow => 'Ngay bây giờ';

  @override
  String get surThem => 'Gây bất ngờ';

  @override
  String surRandom(String name) {
    return 'Nó đến vào một lúc ngẫu nhiên trong 24 giờ tới. $name sẽ không biết khi nào.';
  }

  @override
  String surStraight(String name) {
    return '$name nhận được ngay lập tức.';
  }

  @override
  String get surSchedule => 'Hẹn giờ bất ngờ';

  @override
  String get surSend => 'Gửi bất ngờ';

  @override
  String get timeFriends => 'Dòng thời gian tình bạn';

  @override
  String get timeLove => 'Dòng thời gian tình yêu';

  @override
  String get timeFriendsHint =>
      'Thêm những khoảnh khắc quan trọng: ngày gặp nhau, chuyến đi đầu tiên, những đêm đến giờ vẫn cười. Cả hai đều thêm và sửa được.';

  @override
  String get timeLoveHint =>
      'Thêm những khoảnh khắc quan trọng: lần trò chuyện đầu, buổi hẹn đầu, những chuyến đi, ngày mọi thứ thay đổi. Cả hai đều thêm và sửa được.';

  @override
  String get timeAdd => 'Thêm khoảnh khắc';

  @override
  String get timeDelete => 'Xóa khoảnh khắc này?';

  @override
  String get commonGoneBoth => 'Nó biến mất với cả hai.';

  @override
  String get timeEdit => 'Sửa khoảnh khắc';

  @override
  String get timeNew => 'Khoảnh khắc mới';

  @override
  String get timeWhat => 'Chuyện gì đã xảy ra?';

  @override
  String get timeStory => 'Câu chuyện (không bắt buộc)';

  @override
  String get timeAddOurs => 'Thêm vào dòng thời gian';

  @override
  String get timeTapDate => 'Chạm để đổi ngày';

  @override
  String get togTitle => 'Bên nhau';

  @override
  String get togQuestion => 'Câu hỏi trong ngày';

  @override
  String get togNewEvery => 'Mỗi sáng một câu hỏi mới';

  @override
  String get togRevealedAnswers => 'Đã mở — xem cả hai câu trả lời';

  @override
  String commonWaitingFor(String name) {
    return 'Đang chờ $name';
  }

  @override
  String get togKnowMe => 'Cậu hiểu mình đến đâu?';

  @override
  String togGamesWaiting(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trò chơi đang chờ bạn',
      one: '$countString trò chơi đang chờ bạn',
    );
    return '$_temp0';
  }

  @override
  String togAnswerSelf(String name) {
    return 'Trả lời về bản thân, $name sẽ đoán';
  }

  @override
  String get togAdmirer => 'Người hâm mộ bí mật';

  @override
  String togAdmirerBody(String name) {
    return 'Gửi $name lời nhắn hoặc ảnh ẩn danh, tiết lộ sau';
  }

  @override
  String get togPast => 'Câu hỏi đã qua';

  @override
  String get commonSeeAll => 'Xem tất cả';

  @override
  String get togChat => 'Trò chuyện';

  @override
  String togUnread(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tin nhắn mới từ $name',
      one: '$countString tin nhắn mới từ $name',
    );
    return '$_temp0';
  }

  @override
  String get togChatBody => 'Tin nhắn, ảnh và tin thoại, chỉ cho hai bạn';

  @override
  String get togNightRitual => 'Nghi thức ngủ ngon';

  @override
  String get togBothSaid => 'Hai bạn đã chúc nhau ngủ ngon 💫';

  @override
  String togSaidTurn(String name) {
    return '$name đã chúc ngủ ngon. Đến lượt bạn!';
  }

  @override
  String togNightBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Lời chúc ngủ ngon, khoảnh khắc đẹp nhất và một cái ôm',
      'other': 'Lời chúc ngủ ngon, khoảnh khắc đẹp nhất và một nụ hôn',
    });
    return '$_temp0';
  }

  @override
  String get reasonsLove => '100 lý do mình yêu cậu';

  @override
  String get reasonsSpecial => '100 lý do cậu thật đặc biệt';

  @override
  String togNewReason(String name) {
    return 'Một lý do mới từ $name đang chờ!';
  }

  @override
  String togReasonsOf(String num, String name) {
    return '$num trên 100 từ $name · mỗi ngày mở một';
  }

  @override
  String get togLetters => 'Thư từ tương lai';

  @override
  String get togLetterOpened => 'Một lá thư vừa mở cho bạn!';

  @override
  String togSealed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString lá thư niêm phong đang chờ bạn',
      one: '$countString lá thư niêm phong đang chờ bạn',
    );
    return '$_temp0';
  }

  @override
  String togWriteLater(String name) {
    return 'Viết điều gì đó để $name mở sau';
  }

  @override
  String get togToUnwrap => 'Bạn có một bất ngờ chưa mở!';

  @override
  String get togSurBody => 'Lời nhắn, ảnh, lời khen và quà bí mật';

  @override
  String togTimelineEmpty(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Lần chat đầu, chuyến đi đầu, mọi khoảnh khắc lớn',
      'other': 'Lần chat đầu, buổi hẹn đầu, mọi khoảnh khắc lớn',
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
      other: '$countString khoảnh khắc đến nay',
      one: '$countString khoảnh khắc đến nay',
    );
    return '$_temp0';
  }

  @override
  String get shrineFriends => 'Góc tình bạn';

  @override
  String get shrineLove => 'Góc yêu thương';

  @override
  String togShrineBuilt(String name) {
    return '$name đã tạo một góc riêng cho bạn ✨';
  }

  @override
  String togShrineBody(String name) {
    return 'Một góc nhỏ dành riêng cho $name';
  }

  @override
  String get alwaysTitle => 'Luôn bên mình';

  @override
  String get togCalendar => 'Lịch của chúng mình';

  @override
  String togCalendarBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Đi chơi, chuyến đi, sinh nhật và đếm ngược',
      'other': 'Hẹn hò, chuyến đi, sinh nhật và đếm ngược',
    });
    return '$_temp0';
  }

  @override
  String get lowToday => 'hôm nay';

  @override
  String get lowTomorrow => 'ngày mai';

  @override
  String inDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sau $countString ngày',
      one: 'sau $countString ngày',
    );
    return '$_temp0';
  }

  @override
  String togGoalSoFar(String period, String goal, String n) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'month': '$goal · $n đến nay trong tháng này',
      'other': '$goal · $n đến nay trong tuần này',
    });
    return '$_temp0';
  }

  @override
  String togNext(String title) {
    return 'Tiếp theo: $title';
  }

  @override
  String togPlanWith(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Lên kế hoạch đi chơi với $name, gặp trực tiếp hoặc trực tuyến',
      'other': 'Lên kế hoạch hẹn hò với $name, gặp trực tiếp hoặc trực tuyến',
    });
    return '$_temp0';
  }

  @override
  String get togTodosBody =>
      'Danh sách chung cho việc nhà, chuyến đi và kế hoạch';

  @override
  String togOpen(String num) {
    return '$num việc chưa xong';
  }

  @override
  String togOpenMine(String num, String num2) {
    return '$num việc chưa xong · $num2 cho bạn';
  }

  @override
  String get insightsTitle => 'Góc nhìn về hai bạn';

  @override
  String get togInsightsBody => 'Cột mốc, tâm trạng và ai làm gì';

  @override
  String togWishBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends': 'Quà, quán ăn, chuyến đi và ý tưởng đi chơi',
      'other': 'Quà, quán ăn, chuyến đi và ý tưởng hẹn hò',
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
      other: '$countString điều ước chờ thành thật',
      one: '$countString điều ước chờ thành thật',
    );
    return '$_temp0';
  }

  @override
  String get plantTitle => 'Cây của bạn';

  @override
  String togStreak(String num, String num2) {
    return '🔥 Chuỗi $num ngày · tốt nhất $num2';
  }

  @override
  String togNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tin nhắn mới',
      one: '$countString tin nhắn mới',
    );
    return '$_temp0';
  }

  @override
  String commonFrom(String name) {
    return 'Từ $name';
  }

  @override
  String get togReadLetter => 'Đọc thư của bạn';

  @override
  String togLetterFrom(String name) {
    return 'Một lá từ $name vừa mở';
  }

  @override
  String get togUnwrap => 'Mở bất ngờ của bạn';

  @override
  String get togIsToday => 'Hôm nay rồi';

  @override
  String get togYourTurn => 'Đến lượt bạn chơi';

  @override
  String togGamesWith(int count, String name) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trò chơi với $name đang chờ',
      one: '$countString trò chơi với $name đang chờ',
    );
    return '$_temp0';
  }

  @override
  String get togAnswerToday => 'Trả lời câu hỏi hôm nay';

  @override
  String get togNightBack => 'Chúc ngủ ngon lại';

  @override
  String togAlready(String name) {
    return '$name đã chúc rồi';
  }

  @override
  String get togOpenReason => 'Mở lý do hôm nay';

  @override
  String togNewOne(String name) {
    return 'Một lý do mới từ $name';
  }

  @override
  String togTodosFor(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString việc cho bạn',
      one: '$countString việc cho bạn',
    );
    return '$_temp0';
  }

  @override
  String get togSharedList => 'Trong danh sách chung';

  @override
  String togSayMiss(String name) {
    return 'Nói bạn nhớ $name nhiều thế nào';
  }

  @override
  String get togSecond => 'Chỉ mất một giây';

  @override
  String get togForToday => 'Cho hôm nay';

  @override
  String get togPlay => 'Chơi';

  @override
  String get togLove => 'Yêu';

  @override
  String get togPlan => 'Kế hoạch';

  @override
  String get togBothPick => 'Cả hai chọn mức độ, rồi cùng xem';

  @override
  String get togWhoMore => 'Đã mở — xem ai nhớ ai hơn';

  @override
  String togWaitDots(String name) {
    return 'Đang chờ $name…';
  }

  @override
  String togAnswered(String name) {
    return '$name đã trả lời. Đến lượt bạn!';
  }

  @override
  String get togHowMiss => 'Cậu nhớ mình nhiều cỡ nào?';

  @override
  String get togCollect => 'Các câu hỏi đã trả lời sẽ ở đây.';

  @override
  String togDayStreak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $countString ngày',
      one: 'Chuỗi $countString ngày',
    );
    return '$_temp0';
  }

  @override
  String get togStartStreak => 'Bắt đầu chuỗi';

  @override
  String togBestFreezes(int count, String best) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tốt nhất $best · còn $countString đóng băng',
      one: 'Tốt nhất $best · còn $countString đóng băng',
    );
    return '$_temp0';
  }

  @override
  String get togBothSend => 'Hôm nay cả hai gửi gì đó để bắt đầu';

  @override
  String togFreezeCovered(String days) {
    return '❄️ Đóng băng đã cứu $days';
  }

  @override
  String commonAnd(String a, String b) {
    return '$a và $b';
  }

  @override
  String togCoveredBy(String num) {
    return '$num, được đóng băng cứu';
  }

  @override
  String plantStreak(String num) {
    return '🔥 Chuỗi $num ngày';
  }

  @override
  String get plantBest => 'Chuỗi tốt nhất';

  @override
  String get plantStage => 'Giai đoạn';

  @override
  String get plantFreezes => 'Đóng băng còn lại';

  @override
  String get plantToday => 'Hôm nay';

  @override
  String get plantYou => 'Bạn đã tương tác';

  @override
  String plantThem(String name) {
    return '$name đã tương tác';
  }

  @override
  String get plantCounts =>
      'Gửi gì đó, chạm tim, hoặc trả lời câu hỏi hằng ngày đều được tính. Một ngày được tính khi cả hai có mặt trước nửa đêm.';

  @override
  String get plantFreezesTitle => 'Đóng băng chuỗi';

  @override
  String plantRefills(String date) {
    return 'Nạp lại $date';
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
          'Bạn có $countString lượt đóng băng mỗi tháng$extra. Nếu lỡ một ngày, một lượt tự động được dùng và chuỗi được giữ. Lượt chưa dùng không cộng dồn.',
      one:
          'Bạn có $countString lượt đóng băng mỗi tháng$extra. Nếu lỡ một ngày, một lượt tự động được dùng và chuỗi được giữ. Lượt chưa dùng không cộng dồn.',
    );
    return '$_temp0';
  }

  @override
  String get plantWithPlus => ' (3 với Plus)';

  @override
  String get plantGetMore => 'Thêm lượt đóng băng với Plus';

  @override
  String get plantMilestones => 'Cột mốc';

  @override
  String get commonYear1 => '1 năm';

  @override
  String plantYears(String num) {
    return '🌸 $num năm';
  }

  @override
  String get plantHow => 'Cây hoạt động thế nào?';

  @override
  String get plantThirsty =>
      'Cây của bạn đang khát. Hôm nay cả hai cùng tương tác để cứu cây 💧';

  @override
  String get plantBloomKeep => 'Nở rộ 🌸 Cùng giữ chuỗi tiếp nhé';

  @override
  String plantBloomLeft(int count, String year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Năm nở hoa $year: còn $countString ngày 🌸',
      one: 'Năm nở hoa $year: còn $countString ngày 🌸',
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
      other: 'Còn $countString ngày nữa là lớn thành $stage',
      one: 'Còn $countString ngày nữa là lớn thành $stage',
    );
    return '$_temp0';
  }

  @override
  String get lowYesterday => 'hôm qua';

  @override
  String plantEnded(String num, String day) {
    return 'Chuỗi $num ngày đã kết thúc $day';
  }

  @override
  String get plantEndedBody =>
      'Không còn lượt đóng băng. Cây vẫn giữ kích thước và chuỗi tốt nhất đã được lưu. Hôm nay cả hai cùng có mặt để cứu cây.';

  @override
  String plantCovered(String day) {
    return 'Đóng băng đã cứu $day';
  }

  @override
  String plantCoveredBody(String num) {
    return 'Không ai mất gì cả: chuỗi $num ngày vẫn an toàn.';
  }

  @override
  String get plantTodayCounts => 'Hôm nay đã được tính!';

  @override
  String plantComeBack(String num) {
    return 'Ngày mai quay lại để thành $num ngày.';
  }

  @override
  String get plantBothNeed => 'Cả hai vẫn cần có mặt.';

  @override
  String plantTheyIn(String name) {
    return '$name đã có mặt. Đến lượt bạn!';
  }

  @override
  String plantYouIn(String name) {
    return 'Bạn đã có mặt. Đang chờ $name.';
  }

  @override
  String get plantRevive => 'Cứu cây của bạn hôm nay';

  @override
  String get plantStart => 'Bắt đầu chuỗi hôm nay';

  @override
  String plantTimeLeft(String time) {
    return 'Hôm nay còn $time';
  }

  @override
  String plantHm(String num, String num2) {
    return '$num giờ $num2 phút';
  }

  @override
  String plantM(String num) {
    return '$num phút';
  }

  @override
  String plantRisky(String who) {
    return '$who Hết lượt đóng băng: nếu lỡ hôm nay, chuỗi sẽ kết thúc.';
  }

  @override
  String plantSafe(String who) {
    return '$who Nếu lỡ hôm nay, một lượt đóng băng sẽ tự động được dùng.';
  }

  @override
  String get plantG1 => 'Có mặt mỗi ngày, cả hai bạn';

  @override
  String plantG1b(String name) {
    return 'Gửi ảnh, lời nhắn hoặc tin thoại, chạm trái tim, hoặc trả lời câu hỏi hằng ngày. Một ngày được tính khi bạn VÀ $name đều làm một trong số đó trước nửa đêm.';
  }

  @override
  String get plantG2 => 'Chuỗi tăng thêm một mỗi ngày';

  @override
  String get plantG2b =>
      'Làm nhiều hơn trong cùng ngày không cộng thêm. Một ngày bên nhau = +1.';

  @override
  String get plantG3 => 'Cây lớn lên ở các cột mốc';

  @override
  String get plantG3b =>
      '1, 3, 7, 14, 30, 60 và 100 ngày, rồi nở rộ sau 1 năm (365 ngày). Nó không bao giờ nhỏ lại.';

  @override
  String get plantG4 => 'Lời nhắc lúc 8 giờ tối';

  @override
  String get plantG4b =>
      'Nếu chuỗi đang chạy mà ai đó chưa có mặt, họ nhận một lời nhắc nhẹ nhàng.';

  @override
  String get plantG5 => 'Lỡ một ngày? Đóng băng cứu bạn';

  @override
  String plantG5b(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'plus': 'Một lượt đóng băng tự động được dùng và chuỗi được giữ (chỉ là không tăng trong ngày đó). Bạn có 3 lượt mỗi tháng. Chúng được nạp lại vào ngày 1 và không cộng dồn.',
      'other': 'Một lượt đóng băng tự động được dùng và chuỗi được giữ (chỉ là không tăng trong ngày đó). Bạn có 1 lượt (3 với Plus) mỗi tháng. Chúng được nạp lại vào ngày 1 và không cộng dồn.',
    });
    return '$_temp0';
  }

  @override
  String get plantG6 => 'Hết lượt đóng băng? Cây sẽ khát';

  @override
  String get plantG6b =>
      'Chuỗi về 0 và cây héo đi. Cây không bao giờ chết, vẫn giữ kích thước, và chuỗi tốt nhất được lưu. Ngày hôm sau cùng có mặt để cứu cây. Cây lại lớn khi chuỗi mới đạt cột mốc tiếp theo.';

  @override
  String get plantG7 => 'Sau một năm: những năm nở hoa';

  @override
  String get plantG7b =>
      'Đến 365 ngày cây nở rộ. Cứ tiếp tục, mỗi năm thêm bên nhau là một năm nở hoa: 2 năm ở 730 ngày, 3 năm ở 1.095 ngày, cứ thế. Cả hai nhận thông báo mỗi lần.';

  @override
  String get plantHowTitle => 'Cây của bạn hoạt động thế nào';

  @override
  String get plantHowBody => 'Hai bạn cùng nuôi nó lớn, từng ngày một.';

  @override
  String get commonGotIt => 'Đã hiểu';

  @override
  String plantThirstyStage(String stage) {
    return '💧 $stage đang khát';
  }

  @override
  String plantBloomYear(String num) {
    return '🌸 Nở rộ · năm $num';
  }

  @override
  String plantStageOf(String num, String stage) {
    return 'Giai đoạn $num · $stage';
  }

  @override
  String gameGuessed(String guess) {
    return 'Đã đoán $guess';
  }

  @override
  String get gameAnswer5 => 'Trả lời 5 câu hỏi về bản thân';

  @override
  String gameSwap(String name) {
    return '$name thử đoán câu trả lời của bạn. Rồi đổi lượt!';
  }

  @override
  String get gameStart => 'Bắt đầu trò chơi mới';

  @override
  String get gameMine => 'Câu hỏi của tôi';

  @override
  String get gameWriteOwn => 'Tự viết câu hỏi';

  @override
  String gameWritten(String num) {
    return 'Đã viết $num';
  }

  @override
  String get gameSchedule => 'Lịch chơi';

  @override
  String get gameNone => 'Chưa có trò chơi nào.';

  @override
  String get gameAboutYou => 'Về bạn';

  @override
  String gameAbout(String name) {
    return 'Về $name';
  }

  @override
  String get gameYourTurn => 'Đến lượt bạn';

  @override
  String get gameScores => 'Điểm của hai bạn';

  @override
  String gameCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString trò chơi',
      one: '$countString trò chơi',
    );
    return '$_temp0';
  }

  @override
  String gamePerfect(String num) {
    return '$num hoàn hảo';
  }

  @override
  String gameYouKnow(String name) {
    return 'Bạn hiểu $name';
  }

  @override
  String gameKnowsYou(String name) {
    return '$name hiểu bạn';
  }

  @override
  String get gameSAnswer => 'Trả lời về bản thân';

  @override
  String gameSWaitAnswer(String name) {
    return 'Đang chờ $name trả lời';
  }

  @override
  String gameSGuess(String name) {
    return 'Đoán câu trả lời của $name';
  }

  @override
  String gameSWaitGuess(String name) {
    return 'Đang chờ $name đoán';
  }

  @override
  String gameSScore(String num, String total) {
    return 'Điểm $num/$total';
  }

  @override
  String get gameSExpired => 'Hết hạn · 2 ngày không ai chơi';

  @override
  String get gameSYou => 'Bạn đã hủy';

  @override
  String gameSThey(String name) {
    return '$name đã hủy';
  }

  @override
  String get commonOff => 'Tắt';

  @override
  String get commonSoon => 'Sắp tới';

  @override
  String get commonTomorrow => 'Ngày mai';

  @override
  String gameNext(String when) {
    return 'Tiếp theo: $when';
  }

  @override
  String gameNextAboutYou(String when) {
    return 'Tiếp theo: $when · về bạn';
  }

  @override
  String gameNextAbout(String when, String name) {
    return 'Tiếp theo: $when · về $name';
  }

  @override
  String gameChatIScored(
    String num,
    String total,
    String name,
    String verdict,
  ) {
    return '🎯 Cậu hiểu mình đến đâu? Mình được $num/$total về $name. $verdict';
  }

  @override
  String gameChatTheyScored(
    String name,
    String num,
    String total,
    String verdict,
  ) {
    return '🎯 Cậu hiểu mình đến đâu? $name được $num/$total về mình. $verdict';
  }

  @override
  String get gameSent => 'Đã gửi vào trò chuyện';

  @override
  String get gameCancelTitle => 'Hủy trò chơi này?';

  @override
  String get gameCancelBody =>
      'Không ai có điểm. Bạn có thể bắt đầu trò mới bất cứ lúc nào.';

  @override
  String get gameCancel => 'Hủy trò chơi';

  @override
  String get gameKeep => 'Chơi tiếp';

  @override
  String get gameNotFound => 'Không tìm thấy trò chơi';

  @override
  String get gameNotFoundBody => 'Có thể nó thuộc lần kết nối trước.';

  @override
  String get gameExpired => 'Trò chơi này đã hết hạn';

  @override
  String get gameCancelled => 'Trò chơi đã hủy';

  @override
  String get commonSending => 'Đang gửi…';

  @override
  String get gameGuessesSent => 'Đã gửi phần đoán';

  @override
  String get gameGetting => 'Đang lấy điểm của bạn…';

  @override
  String get gameAllAnswered => 'Đã trả lời hết';

  @override
  String get gameSendThem => 'Gửi đi, hoặc quay lại để đổi câu cuối.';

  @override
  String get gameSendMine => 'Gửi câu trả lời';

  @override
  String get gameChangeLast => 'Đổi câu trả lời cuối';

  @override
  String gameAsked(String name) {
    return '$name hỏi bạn ✍️';
  }

  @override
  String gameWhatSay(String name) {
    return '$name sẽ nói gì?';
  }

  @override
  String get gamePrev => 'Câu trước';

  @override
  String gameLeaveGuess(String name) {
    return 'Bạn có thể rời đi, trò chơi vẫn mở. Chúng tôi sẽ báo khi $name đoán xong.';
  }

  @override
  String get gameLeaveTurn =>
      'Bạn có thể rời đi, trò chơi vẫn mở. Chúng tôi sẽ báo khi đến lượt bạn đoán.';

  @override
  String get gameLeave => 'Tạm rời đi';

  @override
  String gameV1(String emoji) {
    return 'Tri kỷ! $emoji';
  }

  @override
  String get gameV2 => 'Gần như hoàn hảo ✨';

  @override
  String get gameV3 => 'Khá gần rồi 😊';

  @override
  String get gameV4 => 'Còn phải tìm hiểu thêm 😅';

  @override
  String get gameV5 => 'Đến lúc tâm sự sâu rồi 🙈';

  @override
  String get gameYouScored => 'Bạn được';

  @override
  String gameTheyScored(String name) {
    return '$name được';
  }

  @override
  String get gameAnswers => 'Các câu trả lời';

  @override
  String get gameShare => 'Chia sẻ kết quả';

  @override
  String gameShareText(String link) {
    return 'Chúng mình hiểu nhau đến đâu? Tụi mình đã chơi trên Duosy, ứng dụng cho cặp đôi và bạn thân. Thử cùng người ấy nhé: $link';
  }

  @override
  String get gameToChat => 'Gửi vào trò chuyện';

  @override
  String get gameAgain => 'Chơi lại — đến lượt bạn trả lời';

  @override
  String get gsWhich => 'Câu hỏi nào?';

  @override
  String get gsGuesses => 'Người ấy đoán câu trả lời của bạn.';

  @override
  String get gs5of100 => '5 trong 100 câu hỏi của chúng tôi, mỗi lần một khác';

  @override
  String get gsWriteFirst => 'Viết câu hỏi của bạn trước';

  @override
  String get gsUpTo5 =>
      'Chọn tối đa 5 câu của bạn. Câu của chúng tôi bù phần còn lại';

  @override
  String get gs2plus3 => '2 câu của bạn + 3 câu của chúng tôi';

  @override
  String get gsWriteOne => 'Viết một câu hỏi của bạn trước';

  @override
  String gsPickUpTo(String num) {
    return 'Chọn tối đa $num';
  }

  @override
  String gsPicked(String num, String num2) {
    return 'Đã chọn $num · thêm $num2 câu của chúng tôi cho đủ 5';
  }

  @override
  String get gsPicked5 => 'Đã chọn 5 · tất cả là của bạn';

  @override
  String get gsPickOne => 'Chọn ít nhất một câu';

  @override
  String get gsStart => 'Bắt đầu chơi';

  @override
  String get gsNew => 'Câu hỏi mới';

  @override
  String get gsAskSelf => 'Hỏi về bản thân bạn';

  @override
  String gsAskSelfBody(String name) {
    return 'Viết những câu chỉ bạn biết đáp án. $name sẽ đoán trong trò chơi.';
  }

  @override
  String gsOnlyYou(String name) {
    return 'Chỉ bạn thấy những câu này. $name sẽ gặp chúng trong trò chơi.';
  }

  @override
  String get gsTapTrue => 'Giờ chạm vào câu trả lời đúng với bạn';

  @override
  String get gsWriteQ => 'Viết câu hỏi';

  @override
  String get gsFillAll => 'Điền đủ các lựa chọn';

  @override
  String get gsTapAnswer => 'Chạm vào câu trả lời đúng với bạn';

  @override
  String get gsDelete => 'Xóa câu hỏi này?';

  @override
  String get gsDeleteBody => 'Nó sẽ không xuất hiện trong trò chơi nữa.';

  @override
  String get gsEdit => 'Sửa câu hỏi';

  @override
  String get gsIdea => 'Cần ý tưởng? Chạm một câu';

  @override
  String get gsQuestion => 'Câu hỏi';

  @override
  String get gsOptions => 'Lựa chọn · chạm câu đúng với bạn';

  @override
  String gsHasToGuess(String name) {
    return '$name phải đoán câu này.';
  }

  @override
  String get gsAddOption => 'Thêm lựa chọn';

  @override
  String get gsAdd => 'Thêm câu hỏi';

  @override
  String get gsPickDay => 'Chọn ít nhất một ngày';

  @override
  String gsWillArrive(String days, String time) {
    return 'Trò chơi sẽ đến $days lúc $time';
  }

  @override
  String get gsOff => 'Đã tắt lịch chơi';

  @override
  String get gsTitle => 'Lịch trò chơi';

  @override
  String get gsAuto => 'Tự động gửi trò chơi';

  @override
  String gsTurns(String name) {
    return 'Lần lượt: về bạn, rồi về $name.';
  }

  @override
  String get gsDays => 'Ngày';

  @override
  String get gsEveryDay => 'Mỗi ngày';

  @override
  String get gsTime => 'Giờ';

  @override
  String get commonChange => 'Đổi';

  @override
  String get gsQuestions => 'Câu hỏi';

  @override
  String get gs5short => '5 trong 100 câu hỏi của chúng tôi';

  @override
  String get gsEach =>
      'Câu hỏi riêng của mỗi người (của chúng tôi nếu chưa có)';

  @override
  String get gs2their => '2 câu của họ + 3 câu của chúng tôi';

  @override
  String get gsWaits => 'Trò mới chờ đến khi trò trước kết thúc.';

  @override
  String get gsMyAnswer => 'Đây là câu trả lời của tôi';

  @override
  String gsOption(String num) {
    return 'Lựa chọn $num';
  }

  @override
  String get gsRemoveOption => 'Gỡ lựa chọn';

  @override
  String get missTitle => 'Thước đo nỗi nhớ';

  @override
  String get missPast => 'Những ngày qua';

  @override
  String missHow(String name) {
    return 'Hôm nay bạn nhớ $name nhiều cỡ nào?';
  }

  @override
  String missAlready(String name) {
    return '$name đã trả lời rồi 👀 Đến lượt bạn!';
  }

  @override
  String missSecret(String name) {
    return 'Câu trả lời của bạn được giữ kín đến khi $name cũng trả lời';
  }

  @override
  String get missLock => 'Chốt câu trả lời';

  @override
  String missLocked(String num, String emoji) {
    return 'Đã chốt: $num% $emoji';
  }

  @override
  String missWaiting(String name) {
    return 'Đang chờ $name trả lời. Cả hai sẽ thấy kết quả cùng lúc.';
  }

  @override
  String missSync(String emoji) {
    return 'Đồng điệu hoàn hảo $emoji Hai bạn nhớ nhau như nhau.';
  }

  @override
  String missWin(String name) {
    return 'Bạn thắng lượt này — bạn nhớ $name hơn 🥺';
  }

  @override
  String missTheyMore(String name) {
    return 'Hôm nay $name nhớ bạn hơn 🥺';
  }

  @override
  String get missIn => 'Có kết quả rồi!';

  @override
  String get missTomorrow => 'Ngày mai quay lại chơi lượt mới nhé';

  @override
  String missPillYou(String num, String emoji) {
    return 'Bạn $num% $emoji';
  }

  @override
  String missPill(String name, String num, String emoji) {
    return '$name $num% $emoji';
  }

  @override
  String qYear(String num) {
    return 'Năm $num';
  }

  @override
  String qDay(String num) {
    return 'Ngày $num';
  }

  @override
  String qDayOf(String num, String total) {
    return 'Ngày $num trên $total';
  }

  @override
  String qYearDay(String num, String num2, String total) {
    return 'Năm $num · Ngày $num2 trên $total';
  }

  @override
  String qCount(String num) {
    return '$num câu hỏi';
  }

  @override
  String get qUpdated => 'Đã cập nhật câu trả lời';

  @override
  String qShare(String emoji, String link) {
    return 'Câu hỏi trong ngày của tụi mình trên Duosy $emoji\nỨng dụng cho cặp đôi và bạn thân: mỗi ngày một câu hỏi mới, và chỉ thấy câu trả lời của nhau khi cả hai đã trả lời. Thử cùng người ấy nhé: $link';
  }

  @override
  String get qChangePack => 'Đổi bộ câu hỏi';

  @override
  String get qStillOpen => 'CÒN MỞ TỪ HÔM QUA';

  @override
  String get qOfDay => 'CÂU HỎI TRONG NGÀY';

  @override
  String qEarlier(String name) {
    return '$name đã trả lời câu này trước đó — trả lời để mở';
  }

  @override
  String qAnswered(String name) {
    return '$name đã trả lời — trả lời để mở';
  }

  @override
  String get qHint => 'Câu trả lời của bạn… chỉ hiện khi cả hai trả lời';

  @override
  String get qUpdate => 'Cập nhật câu trả lời';

  @override
  String get qEditMine => 'Sửa câu trả lời';

  @override
  String qNudge(String name) {
    return 'Nhắc $name';
  }

  @override
  String qNudged(String name, String emoji) {
    return 'Đã nhắc $name $emoji';
  }

  @override
  String qReacted(String emoji) {
    return 'Đã thả $emoji';
  }

  @override
  String get qShareCard => 'Chia sẻ thẻ này';

  @override
  String get qStayOpen => 'Câu chưa trả lời được mở thêm vài ngày.';

  @override
  String get qArrives => 'Mỗi sáng có một câu hỏi mới.';

  @override
  String qReact(String emoji) {
    return 'Thả $emoji';
  }

  @override
  String get qNoPast => 'Chưa có câu hỏi nào đã qua';

  @override
  String get qNoPastBody => 'Mỗi ngày cùng trả lời để làm đầy bộ sưu tập.';

  @override
  String get q18 => 'Bạn đã 18 tuổi trở lên chưa?';

  @override
  String get q18Body => 'Bộ Táo bạo có câu hỏi dành cho người lớn.';

  @override
  String get q18Ok => 'Tôi từ 18 tuổi';

  @override
  String qConfirmToo(String name) {
    return '$name cũng cần xác nhận';
  }

  @override
  String qConfirmBody(String pack, String name) {
    return '$pack dành cho người lớn, nên cả hai xác nhận đã từ 18 tuổi. Chúng tôi sẽ mời $name cùng chọn.';
  }

  @override
  String qAsk(String name) {
    return 'Hỏi $name';
  }

  @override
  String qAskedNow(String name) {
    return 'Đã hỏi $name 🌶️';
  }

  @override
  String qConfirmed(String name, String pack) {
    return '$name đã xác nhận. Chọn lại $pack nhé.';
  }

  @override
  String qNight(String name) {
    return 'Chỗ $name đang là ban đêm. Thử lại vào buổi sáng của người ấy.';
  }

  @override
  String qAlreadyAsked(String name) {
    return 'Hôm nay bạn đã hỏi $name rồi.';
  }

  @override
  String qPackNext(String pack) {
    return '$pack bắt đầu từ câu hỏi tiếp theo';
  }

  @override
  String qPackOn(String pack) {
    return 'Đã chọn bộ $pack';
  }

  @override
  String get qPacks => 'Các bộ câu hỏi';

  @override
  String get qPacksBody => 'Hai bạn sẽ nhận loại câu hỏi nào';

  @override
  String get gnTitle => 'Ngủ ngon';

  @override
  String get gnSweet => 'Mơ đẹp nhé, hai bạn 💫';

  @override
  String get gnTime => 'Đến giờ chúc ngủ ngon';

  @override
  String get gnBoth => 'Tối nay hai bạn đã chúc nhau ngủ ngon.';

  @override
  String gnShare(String name) {
    return 'Chia sẻ phần đẹp nhất trong ngày với $name.';
  }

  @override
  String get gnEarly =>
      'Nghi thức dành cho buổi tối, nhưng bạn có thể chúc sớm.';

  @override
  String gnNotYet(String name) {
    return '$name chưa chúc ngủ ngon';
  }

  @override
  String gnWaiting(String name) {
    return 'Đang chờ lời chúc của $name…';
  }

  @override
  String get gnPast => 'Những đêm trước';

  @override
  String get gnP1 => 'Mơ đẹp nhé 💤';

  @override
  String get gnP2 => 'Ngủ ngon nhé, bạn của mình 🌙';

  @override
  String get gnP3 => 'Ngủ ngon, yêu cậu 🌙';

  @override
  String get gnP4 => 'Mong đến ngày mai quá ✨';

  @override
  String get gnP5 => 'Ngủ thật say nhé 🧸';

  @override
  String get gnMic => 'Cho phép micrô để ghi tin thoại';

  @override
  String get gnNoRecord => 'Không bắt đầu ghi âm được';

  @override
  String get gnSent => 'Đã gửi lời chúc ngủ ngon 🌙';

  @override
  String get gnYours => 'Lời chúc của bạn';

  @override
  String gnFor(String name) {
    return 'Lời chúc ngủ ngon cho $name';
  }

  @override
  String get gnBest => 'Khoảnh khắc đẹp nhất trong ngày';

  @override
  String get gnSmile => 'Điều làm bạn mỉm cười hôm nay';

  @override
  String get gnRemoveVoice => 'Gỡ tin thoại';

  @override
  String get gnVoice => 'Tin thoại';

  @override
  String gnIncluded(String kind, String emoji) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Kèm một cái ôm $emoji',
      'other': 'Kèm một nụ hôn $emoji',
    });
    return '$_temp0';
  }

  @override
  String gnAddKiss(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hug': 'Thêm cái ôm ngủ ngon',
      'other': 'Thêm nụ hôn ngủ ngon',
    });
    return '$_temp0';
  }

  @override
  String get gnSay => 'Chúc ngủ ngon';

  @override
  String get gnBestMoment => '✨ Khoảnh khắc đẹp nhất';

  @override
  String get rsByYou => 'Bạn đã viết';

  @override
  String get rsNone => 'Chưa có lý do nào';

  @override
  String rsNoneBody(String name) {
    return 'Khi $name viết lý do cho bạn, mỗi ngày một lý do sẽ mở ở đây.';
  }

  @override
  String get rsSoFar => 'Các lý do đến nay';

  @override
  String rsOf(String num, String total) {
    return '$num trên $total lý do';
  }

  @override
  String rsMore(String name) {
    return '$name còn viết tiếp ✍️';
  }

  @override
  String rsWaiting(String num, String when) {
    return '$num đang chờ · kế tiếp $when';
  }

  @override
  String rsHere(String num) {
    return 'Lý do #$num đã đến!';
  }

  @override
  String get rsTap => 'Chạm để mở';

  @override
  String get rsI1 => 'Cách cậu…';

  @override
  String get rsI2 => 'Cậu luôn…';

  @override
  String get rsI3 => 'Mình thích khi cậu…';

  @override
  String get rsI4 => 'Cậu làm mình thấy…';

  @override
  String get rsI5 => 'Không ai khác có thể…';

  @override
  String rsToast(String when, String name, String emoji) {
    return '$when cho $name $emoji';
  }

  @override
  String get rsFirst => 'Viết lý do đầu tiên';

  @override
  String rsFirstBody(String name) {
    return 'Thêm bao nhiêu tùy thích, tối đa 100. Mỗi sáng $name nhận một lý do.';
  }

  @override
  String get rsAdd => 'Thêm lý do';

  @override
  String get rsDelete => 'Xóa lý do này?';

  @override
  String rsDeleteBody(String name) {
    return '$name sẽ không nhận được nó.';
  }

  @override
  String rsWritten(String num, String total, String num2, String name) {
    return 'Đã viết $num trên $total · $name đã đọc $num2';
  }

  @override
  String rsRead(String name) {
    return '$name đã đọc ✓';
  }

  @override
  String get rsDelivered => 'Đã đến, chưa đọc';

  @override
  String rsNumber(String num) {
    return 'Lý do #$num';
  }

  @override
  String get rsWhy => 'Vì sao người ấy đặc biệt?';

  @override
  String get rsAddBtn => 'Thêm lý do';

  @override
  String shFor(String name) {
    return 'Cho $name';
  }

  @override
  String shMade(String name) {
    return '$name làm cho bạn';
  }

  @override
  String shBestie(String name) {
    return 'Cho $name, bạn chí cốt của mình';
  }

  @override
  String shWithLove(String name) {
    return 'Cho $name, với yêu thương';
  }

  @override
  String shNotBuilt(String name) {
    return '$name chưa tạo góc riêng cho bạn';
  }

  @override
  String get shBuildHint => 'Hãy tạo cho người ấy trước. Biết đâu họ hiểu ý 😉';

  @override
  String get shBuild => 'Tạo góc cho người ấy';

  @override
  String get shFavTitle => 'Một điều yêu thích';

  @override
  String get shFavSub => 'Về điều gì của người ấy?';

  @override
  String shFav(String thing) {
    return '$thing yêu thích';
  }

  @override
  String shTheirFav(String thing) {
    return '$thing yêu thích của người ấy';
  }

  @override
  String get shWriteHere => 'Viết ở đây';

  @override
  String get shMessage => 'Lời nhắn cho người ấy';

  @override
  String get shHeart => 'Đôi lời từ trái tim';

  @override
  String get shName => 'Đặt tên góc này';

  @override
  String get shRemovePhoto => 'Gỡ ảnh này?';

  @override
  String get shLeaves => 'Nó sẽ rời khỏi góc này.';

  @override
  String get commonRemove => 'Gỡ';

  @override
  String get commonPhotos => 'Ảnh';

  @override
  String shAddUpTo(String num) {
    return 'Thêm tối đa $num ảnh của người ấy';
  }

  @override
  String shPhotosOf(String num, String total) {
    return '$num trên $total ảnh';
  }

  @override
  String get shFavs => 'Những điều yêu thích';

  @override
  String get shFavsBody => 'Bài hát, món ăn, nơi chốn yêu thích…';

  @override
  String get shMessages => 'Lời nhắn';

  @override
  String get shMessagesBody => 'Để lại lời nhắn nhỏ để đọc bất cứ lúc nào';

  @override
  String get shMemories => 'Kỷ niệm chung';

  @override
  String get shMemoriesBody => 'Ghim những kỷ niệm yêu thích đã gửi cho nhau';

  @override
  String get shLongPress =>
      'Nhấn giữ bất cứ thứ gì để gỡ. Người ấy thấy góc này trong tab “Từ bạn” của họ.';

  @override
  String get shNoPhotos => 'Chưa có ảnh';

  @override
  String get shNoMessages => 'Chưa có lời nhắn';

  @override
  String get shNoPinned => 'Chưa ghim kỷ niệm nào';

  @override
  String get commonRename => 'Đổi tên';

  @override
  String shTheme(String name) {
    return 'Giao diện $name';
  }

  @override
  String get shPin => 'Ghim kỷ niệm';

  @override
  String get shPinBody => 'Chọn một cái hai bạn đã gửi cho nhau';

  @override
  String get shNoMemories => 'Chưa có kỷ niệm nào';

  @override
  String get inOnDuosy => 'trên Duosy';

  @override
  String get inTogether => 'bên nhau';

  @override
  String get inFriendship => 'tình bạn';

  @override
  String get tallyTogether => 'bên nhau';

  @override
  String get tallyFriends => 'làm bạn';

  @override
  String get inWeeks => 'Thời gian bên nhau, theo tuần';

  @override
  String get inWho => 'Ai làm gì';

  @override
  String get inMood => 'Tâm trạng, 2 tuần qua';

  @override
  String get inNumbers => 'Qua những con số';

  @override
  String get inMoments => 'Khoảnh khắc đáng nhớ';

  @override
  String inStreak(String num, String num2) {
    return 'Chuỗi $num ngày · tốt nhất $num2';
  }

  @override
  String inTaps(String kind, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chạm tim',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString chạm yêu',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'friends': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String get inConnected => 'Kết nối trên Duosy';

  @override
  String get inFirstPhoto => 'Ảnh đầu tiên';

  @override
  String get inSendOne => 'Gửi một tấm!';

  @override
  String get in7 => 'Chuỗi 7 ngày';

  @override
  String get in30 => 'Chuỗi 30 ngày';

  @override
  String get in100 => 'Chuỗi 100 ngày';

  @override
  String get inYear => 'Tròn một năm';

  @override
  String get inBloom => 'Nở rộ!';

  @override
  String get in100Mem => '100 kỷ niệm chung';

  @override
  String get inFirstHang => 'Buổi đi chơi đầu tiên đã xong';

  @override
  String get inFirstDate => 'Buổi hẹn đầu tiên đã xong';

  @override
  String get inPlanOne => 'Lên kế hoạch';

  @override
  String get inFirstLetter => 'Mở lá thư đầu tiên';

  @override
  String get inWriteOne => 'Viết một lá';

  @override
  String get in25 => 'Đã mở 25 lý do';

  @override
  String get in50 => '50 câu hỏi hằng ngày';

  @override
  String inReached(String num, String total) {
    return 'Đạt $num trên $total';
  }

  @override
  String get inOffline =>
      'Mục này cần mạng. Kiểm tra kết nối rồi chạm để thử lại.';

  @override
  String get inCounting => 'Đang đếm';

  @override
  String inShared(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString điều được chia sẻ trong 8 tuần',
      one: '$countString điều được chia sẻ trong 8 tuần',
    );
    return '$_temp0';
  }

  @override
  String inSharedWhat(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'friends':
          'Ảnh, lời nhắn, tin nhắn, thư, lời chúc ngủ ngon và việc đã xong',
      'other': 'Ảnh, lời nhắn, tin nhắn, thư tình, lời chúc ngủ ngon và việc đã xong',
    });
    return '$_temp0';
  }

  @override
  String inBar(String name, String num) {
    return '$name: $num';
  }

  @override
  String get inW1 => 'Ảnh và lời nhắn';

  @override
  String get inW2 => 'Tin nhắn chat';

  @override
  String get inW3 => 'Lý do, thư và bất ngờ';

  @override
  String get inW4 => 'Chúc ngủ ngon';

  @override
  String get inW5 => 'Việc đã xong';

  @override
  String get inWNone => 'Bắt đầu chia sẻ và bạn sẽ thấy ai làm gì ở đây.';

  @override
  String get inMoodNone =>
      'Đặt tâm trạng mỗi ngày và xu hướng sẽ hiện ở đây 😊';

  @override
  String inCommonYou(String mood) {
    return 'Tâm trạng thường gặp của bạn: $mood';
  }

  @override
  String inCommon(String name, String mood) {
    return 'Tâm trạng thường gặp của $name: $mood';
  }

  @override
  String get inN1 => 'ảnh, lời nhắn và hình vẽ';

  @override
  String get inN2 => 'chạm tim';

  @override
  String get inN3 => 'chạm yêu';

  @override
  String get inN4 => 'câu hỏi đã cùng trả lời';

  @override
  String get inN5 => 'điểm đố trung bình';

  @override
  String inN6(String name) {
    return 'thước đo nỗi nhớ (bạn · $name)';
  }

  @override
  String inAvg(String what, String avg) {
    return '$what · trung bình $avg ❤️';
  }

  @override
  String get inN7 => 'đêm cả hai chúc ngủ ngon';

  @override
  String get inN8 => 'lý do, thư và bất ngờ';

  @override
  String get inMomentsNone =>
      'Thả cảm xúc cho ảnh và thêm khoảnh khắc vào dòng thời gian để thấy chúng ở đây.';

  @override
  String get clSpeaker => 'Loa ngoài';

  @override
  String get clPhone => 'Điện thoại';

  @override
  String get clHeadphones => 'Tai nghe';

  @override
  String clBusy(String name) {
    return '$name đang bận';
  }

  @override
  String clLeft(String time) {
    return 'Hôm nay còn $time';
  }

  @override
  String get clGoChat => 'Đến trò chuyện (cuộc gọi vẫn tiếp tục)';

  @override
  String clOffline(String name) {
    return 'Điện thoại của $name có thể đang ngoại tuyến';
  }

  @override
  String clMuted(String name) {
    return '$name đã tắt tiếng';
  }

  @override
  String get clWeakYou => 'Kết nối của bạn yếu';

  @override
  String clWeak(String name) {
    return 'Kết nối của $name yếu';
  }

  @override
  String get clSettings => 'Mở cài đặt';

  @override
  String get clPath => 'Quyền › Micrô › Cho phép';

  @override
  String get clUnmute => 'Bật tiếng';

  @override
  String get clMute => 'Tắt tiếng';

  @override
  String get clEnd => 'Kết thúc';

  @override
  String get haOff =>
      'Thông báo đang tắt với Duosy nên cuộc gọi không đổ chuông được. Bật lên để cuộc gọi hiện trên cùng.';

  @override
  String get haFull =>
      'Android cần bạn đồng ý để hiện cuộc gọi trên đầu màn hình và trên màn hình khóa. Bật “Cho phép thông báo toàn màn hình” cho Duosy.';

  @override
  String get haQuiet =>
      'Cuộc gọi đang được đặt đến trong im lặng. Trong “Cuộc gọi đến”, bật cửa sổ nổi (hoặc đặt thành Khẩn cấp).';

  @override
  String get haFloat =>
      'Trên máy này, ứng dụng mới không hiện cửa sổ nổi được cho đến khi bạn cho phép. Trong “Cuộc gọi đến”, bật “Thông báo nổi” / “Biểu ngữ” (và màn hình khóa) để cuộc gọi hiện trên cùng.';

  @override
  String get haFine =>
      'Cuộc gọi đáng lẽ đã hiện trên cùng. Nếu không, kiểm tra “Cuộc gọi đến” trong cài đặt thông báo của Duosy.';

  @override
  String get haTitle => 'Cho cuộc gọi hiện lên';

  @override
  String get haHint => 'Mở Cài đặt › Thông báo › Duosy › Cuộc gọi đến';

  @override
  String ocSemantics(String name, String status) {
    return 'Cuộc gọi với $name, $status. Chạm để quay lại cuộc gọi.';
  }

  @override
  String get ocTap => 'Chạm để quay lại';

  @override
  String get pwCalls => '1 giờ gọi mỗi ngày';

  @override
  String get pwPhotos => 'Ảnh, lời nhắn và hình vẽ không giới hạn';

  @override
  String pwPacks(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'Mọi bộ câu hỏi — tâm sự sâu, yêu xa, táo bạo',
      'other': 'Mọi bộ câu hỏi — tâm sự sâu, ở xa nhau',
    });
    return '$_temp0';
  }

  @override
  String get pwCountdowns => 'Đếm ngược không giới hạn';

  @override
  String get pwMemories => 'Mọi kỷ niệm, mãi mãi';

  @override
  String get pwThemes => 'Mọi giao diện tiện ích và bộ nhãn dán';

  @override
  String get pwFreezes => '3 lượt đóng băng chuỗi mỗi tháng';

  @override
  String get pwH1 => 'Nghe tiếng nhau mỗi ngày';

  @override
  String get pwH2 => 'Giữ tình cảm luôn đầy';

  @override
  String get pwH3 => 'Đếm ngược đến mọi điều';

  @override
  String get pwH4 => 'Giữ trọn mọi kỷ niệm';

  @override
  String get pwH5 => 'Mở mọi bộ câu hỏi';

  @override
  String get pwH6 => 'Biến tiện ích thành của riêng bạn';

  @override
  String pwWelcome(String name) {
    return 'Chào mừng đến Duosy Plus ✨ — $name cũng có rồi';
  }

  @override
  String pwOne(String name) {
    return 'Một gói cho cả bạn và $name.';
  }

  @override
  String get pwYearly => 'Hằng năm';

  @override
  String get pwPerYear => '/ năm';

  @override
  String pwNote(String price) {
    return '$price / tháng · tiết kiệm 50%';
  }

  @override
  String get pwBest => 'Đáng giá nhất';

  @override
  String get pwMonthly => 'Hằng tháng';

  @override
  String get pwPerMonth => '/ tháng';

  @override
  String get pwCancel => 'Hủy bất cứ lúc nào';

  @override
  String pwHave(String name, String emoji) {
    return 'Bạn và $name có Duosy Plus $emoji';
  }

  @override
  String get pwManage => 'Quản lý gói';

  @override
  String get pwDemoTurnOff => 'Bản demo: tắt Plus';

  @override
  String get pwSubscribe => 'Đăng ký';

  @override
  String pwPriceYear(String price) {
    return '$price/năm. Hủy bất cứ lúc nào trong Google Play.';
  }

  @override
  String pwPriceMonth(String price) {
    return '$price/tháng. Hủy bất cứ lúc nào trong Google Play.';
  }

  @override
  String get pwRestoring => 'Đang khôi phục giao dịch mua…';

  @override
  String get pwRestore => 'Khôi phục giao dịch mua';

  @override
  String get pwOn => 'Plus đang bật';

  @override
  String get lkOffPin => 'Nhập mã PIN để tắt khóa';

  @override
  String get lkOff => 'Khóa ứng dụng đang tắt';

  @override
  String get lkOn => 'Khóa ứng dụng đang bật';

  @override
  String get lkNow => 'Nhập mã PIN hiện tại';

  @override
  String get lkChanged => 'Đã đổi mã PIN';

  @override
  String get lkTitle => 'Khóa ứng dụng';

  @override
  String get lkLock => 'Khóa Duosy';

  @override
  String get lkAsk => 'Hỏi mã PIN khi mở trên điện thoại này';

  @override
  String get lkFinger => 'Vân tay hoặc khuôn mặt';

  @override
  String get lkQuicker => 'Nhanh hơn mã PIN, mã PIN vẫn dùng được';

  @override
  String get lkChange => 'Đổi mã PIN';

  @override
  String get lkAgain => 'Hỏi lại sau khi rời đi';

  @override
  String get lkRight => 'Ngay lập tức';

  @override
  String get lkWidgets =>
      'Tiện ích và thông báo vẫn hiện trên màn hình chính và màn hình khóa. Quên mã PIN? Đăng nhập lại sẽ tắt khóa.';

  @override
  String lkTooMany(String time) {
    return 'Thử quá nhiều lần. Thử lại sau $time.';
  }

  @override
  String get lkWrong => 'Mã PIN không đúng';

  @override
  String get lkChoose => 'Chọn mã PIN';

  @override
  String get lkOnce => 'Nhập lại một lần nữa';

  @override
  String get lk4 => '4 chữ số bạn sẽ nhớ';

  @override
  String get lkSure => 'Để chắc là đúng';

  @override
  String get lkNoMatch => 'Hai mã không khớp. Chọn lại mã PIN.';

  @override
  String get lkOpen => 'Mở Duosy';

  @override
  String get lkLocked => 'Duosy đang khóa';

  @override
  String get lkEnter => 'Nhập mã PIN';

  @override
  String get lkForgot => 'Quên mã PIN?';

  @override
  String get lkForgotYour => 'Quên mã PIN?';

  @override
  String get lkForgotBody =>
      'Đăng xuất, rồi đăng nhập lại bằng tài khoản của bạn. Khóa sẽ tắt, và không mất gì bạn đã chia sẻ.';

  @override
  String lkTyped(String num, String total) {
    return 'Đã nhập $num trên $total chữ số';
  }

  @override
  String get lkUseFinger => 'Dùng vân tay hoặc khuôn mặt';

  @override
  String waitSeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString giây',
      one: '$countString giây',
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
      other: '$countString phút',
      one: '$countString phút',
    );
    return '$_temp0';
  }

  @override
  String get tallyDay1 => 'Ngày 1';

  @override
  String tallyWords(int count, String what) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày $what',
      one: 'ngày $what',
    );
    return '$_temp0';
  }

  @override
  String plantArt(String num) {
    return 'Cây ở giai đoạn $num';
  }

  @override
  String plantArtWilted(String num) {
    return 'Cây ở giai đoạn $num, đang héo';
  }

  @override
  String get relToCouple => 'Chuyển sang cặp đôi?';

  @override
  String get relToFriends => 'Chuyển sang bạn thân?';

  @override
  String relSwitchBody(String name) {
    return 'Thay đổi này áp dụng cho cả hai: màu sắc, bộ câu hỏi và cách ứng dụng nói về hai bạn. $name cũng sẽ thấy thay đổi.';
  }

  @override
  String get relSwitch => 'Chuyển';

  @override
  String get relNowCouple => 'Hai bạn giờ là một cặp 💑';

  @override
  String get relNowFriends => 'Hai bạn giờ là bạn thân 👯';

  @override
  String get relTogetherSince => 'Bên nhau từ';

  @override
  String get relFriendsSince => 'Làm bạn từ';

  @override
  String get relDateSaved => 'Đã lưu ngày';

  @override
  String get relAnniversary => 'Ngày kỷ niệm của chúng mình';

  @override
  String get relFriendiversary => 'Kỷ niệm tình bạn';

  @override
  String get relAdded => 'Đã thêm vào đếm ngược 📅';

  @override
  String get relTitle => 'Mối quan hệ';

  @override
  String relYouAnd(String name) {
    return 'Bạn và $name';
  }

  @override
  String relSinceToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'couple': 'bên nhau từ hôm nay',
      'other': 'làm bạn từ hôm nay',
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
      other: 'bên nhau $countString ngày',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'làm bạn $countString ngày',
    );
    String _temp2 = intl.Intl.selectLogic(kind, {
      'couple': '$_temp0',
      'other': '$_temp1',
    });
    return '$_temp2';
  }

  @override
  String relConnected(String date) {
    return 'kết nối $date';
  }

  @override
  String get relType => 'Loại quan hệ';

  @override
  String get relCouple => 'Cặp đôi';

  @override
  String get relBestFriends => 'Bạn thân';

  @override
  String relShared(String name) {
    return 'Dùng chung với $name. Nó quyết định màu sắc, bộ câu hỏi và cách Duosy nói về hai bạn.';
  }

  @override
  String relIsMy(String name) {
    return '$name là … của tôi';
  }

  @override
  String relNotPicked(String name) {
    return '$name chưa chọn bạn là gì của họ.';
  }

  @override
  String relCallsYou(String name, String label, String emoji) {
    return '$name gọi bạn là $label $emoji';
  }

  @override
  String get relNickname => 'Biệt danh';

  @override
  String get relTheirNick => 'Biệt danh của người ấy';

  @override
  String get relRemoveNick => 'Gỡ biệt danh';

  @override
  String get relNickRemoved => 'Đã gỡ biệt danh';

  @override
  String get relNickSaved => 'Đã lưu biệt danh';

  @override
  String get relSaveNick => 'Lưu biệt danh';

  @override
  String get relOnlyYou =>
      'Chỉ bạn thấy. Nó thay tên người ấy trong ứng dụng và trên tiện ích của bạn.';

  @override
  String get relAddDate => 'Thêm ngày hai bạn đến với nhau';

  @override
  String get relRemoveDate => 'Gỡ ngày';

  @override
  String get relDateRemoved => 'Đã gỡ ngày';

  @override
  String get relCountAnn => 'Đếm ngược đến ngày kỷ niệm';

  @override
  String get relCountFr => 'Đếm ngược đến kỷ niệm tình bạn';

  @override
  String relConnectedOn(String date) {
    return 'Kết nối trên Duosy ngày $date.';
  }

  @override
  String get relConnection => 'Kết nối';

  @override
  String relUnpairQ(String name) {
    return 'Ngắt kết nối với $name?';
  }

  @override
  String relUnpairBody(String name) {
    return 'Kỷ niệm, câu hỏi, đếm ngược và cây chung sẽ bị xóa sau 7 ngày. Trước lúc đó cả hai vẫn có thể xuất chúng, hoặc kết nối lại với nhau để giữ tất cả. $name sẽ được thông báo.';
  }

  @override
  String get relUnpair => 'Ngắt kết nối';

  @override
  String relUnpairFrom(String name) {
    return 'Ngắt kết nối với $name';
  }

  @override
  String get relUnpairWhat => 'Xóa kỷ niệm, câu hỏi, đếm ngược và cây chung';

  @override
  String get ppProfile => 'Hồ sơ';

  @override
  String get ppNot => 'Chưa kết nối';

  @override
  String get ppNotBody => 'Kết nối với người ấy để xem hồ sơ của họ.';

  @override
  String get ppPhoto => 'Ảnh hồ sơ';

  @override
  String ppYour(String emoji, String label) {
    return '$emoji $label của bạn';
  }

  @override
  String ppCallsYou(String label) {
    return 'Gọi bạn là $label';
  }

  @override
  String get ppCoupleChip => '💞 Cặp đôi';

  @override
  String get ppFriendsChip => '✨ Bạn thân';

  @override
  String get ppMessage => 'Nhắn tin';

  @override
  String get ppCall => 'Gọi';

  @override
  String get ppSnap => 'Gửi snap';

  @override
  String get ppLove => 'Gửi yêu thương';

  @override
  String ppHow(String name) {
    return '$name thế nào';
  }

  @override
  String get ppNoMood => 'Hôm nay chưa có tâm trạng';

  @override
  String get ppNotSet => 'Chưa đặt';

  @override
  String ppSet(String when) {
    return 'Đặt $when';
  }

  @override
  String get ppYouTwo => 'Hai bạn';

  @override
  String ppSince(String date) {
    return 'Từ $date';
  }

  @override
  String ppStreakBest(String num, String num2) {
    return 'Chuỗi $num ngày · tốt nhất $num2';
  }

  @override
  String ppStreakYet(String num) {
    return 'Chuỗi $num ngày · tốt nhất từ trước đến nay';
  }

  @override
  String ppLast(String date) {
    return 'Lần gặp cuối $date';
  }

  @override
  String get ppNick => 'Biệt danh và cách gọi nhau';

  @override
  String get ppInSettings => 'Trong cài đặt mối quan hệ';

  @override
  String get ppSameTime => 'Cùng giờ với bạn';

  @override
  String ppH(String num) {
    return '$num giờ';
  }

  @override
  String ppMin(String num) {
    return '$num phút';
  }

  @override
  String ppAhead(String span) {
    return 'Sớm hơn bạn $span';
  }

  @override
  String ppBehind(String span) {
    return 'Chậm hơn bạn $span';
  }

  @override
  String ppIts(String time) {
    return 'Ở đó đang là $time';
  }

  @override
  String ppStatus(String when) {
    return 'Trạng thái · $when';
  }

  @override
  String mdSee(String name) {
    return 'Giờ $name thấy được rồi';
  }

  @override
  String get mdTitle => 'Tâm trạng và trạng thái';

  @override
  String mdTheirs(String name, String mood) {
    return 'Tâm trạng của $name: $mood';
  }

  @override
  String get mdHow => 'Bạn đang cảm thấy thế nào?';

  @override
  String get mdStatus => 'Trạng thái';

  @override
  String get mdUpTo => 'Bạn đang làm gì?';

  @override
  String get commonClear => 'Xóa';

  @override
  String mdShare(String name) {
    return 'Chia sẻ với $name';
  }

  @override
  String get alWhen => 'Lần cuối hai bạn gặp nhau là khi nào?';

  @override
  String alSaved(String emoji) {
    return 'Đã lưu $emoji';
  }

  @override
  String alTell(String name) {
    return 'Cho Duosy biết lần cuối bạn gặp $name, tiện ích sẽ đếm thời gian giúp bạn.';
  }

  @override
  String alLast(String when) {
    return 'Gặp lần cuối $when';
  }

  @override
  String alNow(String emoji) {
    return 'Chúng mình đang ở bên nhau $emoji';
  }

  @override
  String alEnjoy(String emoji) {
    return 'Tận hưởng từng phút nhé $emoji';
  }

  @override
  String get alPick => 'Chọn lần gặp cuối';

  @override
  String get alShows => 'Nó hiện những gì';

  @override
  String get alS1 =>
      'Mỗi ngày một ảnh kỷ niệm khác, từ những gì hai bạn đã lưu';

  @override
  String alS2(String name) {
    return 'Một câu ngọt ngào trong ngày, hoặc lời nhắn một chạm mới nhất của $name';
  }

  @override
  String get alS3 => 'Đã bao lâu kể từ lần gặp cuối';

  @override
  String get wdAdd => 'Thêm vào màn hình chính';

  @override
  String get alPath =>
      'Nhấn giữ màn hình chính → Tiện ích → Duosy → Luôn bên mình';

  @override
  String alChip(String emoji) {
    return '$emoji Luôn bên mình';
  }

  @override
  String get asNever => 'Lần cuối gặp là khi nào?';

  @override
  String asNow(String emoji) {
    return 'Đang ở bên nhau $emoji';
  }

  @override
  String asHours(String num) {
    return 'Gặp nhau $num giờ trước';
  }

  @override
  String asDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ngày kể từ lần gặp',
      one: '$countString ngày kể từ lần gặp',
    );
    return '$_temp0';
  }

  @override
  String wdOnHome(String title, String emoji) {
    return '$title đã ở trên màn hình chính $emoji';
  }

  @override
  String get wdTheme => 'Giao diện';

  @override
  String wdUnlock(String name) {
    return 'Mở $name với Plus';
  }

  @override
  String get wdAd => 'Xem quảng cáo để thử trong 24 giờ';

  @override
  String wdTrying(String name, String emoji) {
    return 'Đang thử $name trong 24 giờ $emoji';
  }

  @override
  String wdUse(String name) {
    return 'Dùng $name cho tiện ích của tôi';
  }

  @override
  String wdNow(String name, String emoji) {
    return 'Tiện ích của bạn giờ là $name $emoji';
  }

  @override
  String get wdHelp => 'Trợ giúp tiện ích';

  @override
  String wdOnYour(String name) {
    return '$name, trên màn hình chính của bạn';
  }

  @override
  String get wdTapSizes => 'Chạm tiện ích để xem các cỡ, hoặc + để thêm';

  @override
  String get wdLatest => 'Ảnh mới nhất';

  @override
  String get wdLove => 'Ảnh yêu thương';

  @override
  String wdLatestBody(String name) {
    return 'Ảnh, lời nhắn hoặc hình vẽ mới nhất của $name';
  }

  @override
  String get wdCountdown => 'Đếm ngược';

  @override
  String get wdCountBody => 'Số ngày đến khi bên nhau';

  @override
  String get wdStreakPlant => 'Cây chuỗi ngày';

  @override
  String get wdLovePlant => 'Cây tình yêu';

  @override
  String get wdPlantBody => 'Cây và chuỗi chung của hai bạn';

  @override
  String get wdAlwaysBody =>
      'Một kỷ niệm, một câu ngọt ngào, thời gian xa nhau';

  @override
  String get wdAdded => 'Đã thêm';

  @override
  String wdSizes(String num) {
    return '$num cỡ';
  }

  @override
  String wdIsAdded(String title) {
    return 'Đã thêm $title';
  }

  @override
  String wdAddNamed(String title) {
    return 'Thêm $title';
  }

  @override
  String wdWaiting(String name) {
    return 'Đang chờ ảnh đầu tiên của $name';
  }

  @override
  String get wdAddDate => 'Thêm một ngày';

  @override
  String get wdToday => 'Hôm nay!';

  @override
  String wdDaysTo(int count, String title) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ngày đến $title',
      one: 'ngày đến $title',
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
      other: 'ngày',
      one: 'ngày',
    );
    return '$_temp0';
  }

  @override
  String get wdDay1 => '🌱 Ngày 1';

  @override
  String get wdThinking => 'Đang nghĩ về cậu 💭';

  @override
  String get wdNextUp => '🎉 Sắp tới';

  @override
  String get wdNextDate => '💕 Hẹn kế tiếp';

  @override
  String get wdOurStreak => '🌱 Cây chuỗi của chúng mình';

  @override
  String get wdOurLove => '🌱 Cây tình yêu của chúng mình';

  @override
  String get wdStartStreak => 'Bắt đầu chuỗi hôm nay 🌱';

  @override
  String get wdNeeds => 'Cần chút yêu thương 💧';

  @override
  String get wdAtSize => 'Đã thêm ở cỡ này. Nhấn giữ ở đó để đổi cỡ.';

  @override
  String wdAddedSize(String size) {
    return 'Đã thêm cỡ $size. Nhấn giữ rồi kéo các cạnh.';
  }

  @override
  String get wdAnother => 'Thêm một cái nữa';

  @override
  String get wdHow => 'Cách thêm';

  @override
  String wdDrop(String title) {
    return '“$title” vào vị trí';
  }

  @override
  String get wdSetMet => 'Đặt lần gặp cuối';

  @override
  String get ugTime => 'Đến lúc cập nhật';

  @override
  String get ugBody =>
      'Phiên bản Duosy này quá cũ để đồng bộ với người ấy. Cập nhật để tiếp tục — mọi thứ bạn đã chia sẻ vẫn an toàn.';

  @override
  String get ugUpdate => 'Cập nhật Duosy';

  @override
  String get uiLoading => 'Đang tải';

  @override
  String get uiOffline =>
      'Không có mạng · Những gì bạn gửi sẽ đi khi có mạng lại';

  @override
  String get uiOnline => 'Đã có mạng lại';

  @override
  String get uiHide => 'Ẩn mục này';

  @override
  String get uiNotNow => 'Để sau';

  @override
  String uiOf(String num, String total) {
    return 'Xong $num trên $total';
  }

  @override
  String get wdOnHomeShort => 'Trên màn hình chính';

  @override
  String get appTagline => 'Ứng dụng cho cặp đôi và bạn thân';

  @override
  String get ntPerson => 'Người ấy';

  @override
  String ntCallWith(String name) {
    return 'Cuộc gọi với $name';
  }

  @override
  String get ntMissedCall => 'Cuộc gọi nhỡ';

  @override
  String get ntCallBack => 'Gọi lại';

  @override
  String ntNewMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString tin nhắn mới',
      one: '$countString tin nhắn mới',
    );
    return '$_temp0';
  }

  @override
  String get ntAdmirer => 'Người hâm mộ bí mật 🕵️';

  @override
  String ntSent(String what, String name) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': '$name gửi bạn một lời nhắn',
      'doodle': '$name gửi bạn một hình vẽ',
      'location': '$name gửi bạn nơi họ đang ở',
      'other': '$name gửi bạn một ảnh',
    });
    return '$_temp0';
  }

  @override
  String ntAdmirerSent(String what) {
    String _temp0 = intl.Intl.selectLogic(what, {
      'note': 'Người hâm mộ bí mật gửi bạn một lời nhắn 🕵️',
      'doodle': 'Người hâm mộ bí mật gửi bạn một hình vẽ 🕵️',
      'location': 'Người hâm mộ bí mật gửi bạn nơi họ đang ở 🕵️',
      'other': 'Người hâm mộ bí mật gửi bạn một ảnh 🕵️',
    });
    return '$_temp0';
  }

  @override
  String get ntOnHome => 'Giờ nó ở trên màn hình chính của bạn';

  @override
  String get ntTapOneBack => 'Chạm để gửi lại một cái';

  @override
  String get ntTapBack => 'Chạm lại để người ấy biết.';

  @override
  String get ntRevealed => 'Câu trả lời đã mở! 👀';

  @override
  String ntSeeWhat(String name, String question) {
    return 'Xem $name nói gì về “$question”';
  }

  @override
  String get ntMissRevealed => 'Thước đo nỗi nhớ đã mở 🥺';

  @override
  String ntMissHow(String name) {
    return 'Bạn nhớ $name nhiều cỡ nào?';
  }

  @override
  String get ntMissWho => 'Xem ai nhớ ai hơn';

  @override
  String ntMissAnswered(String name) {
    return '$name đã trả lời rồi. Trả lời để xem của người ấy 👀';
  }

  @override
  String ntReason(String name, String emoji) {
    return 'Lý do mới từ $name $emoji';
  }

  @override
  String get ntReasonReady => 'Lý do hôm nay đã sẵn sàng. Chạm để đọc.';

  @override
  String ntLetter(String name, String emoji) {
    return 'Một lá thư từ $name vừa mở $emoji';
  }

  @override
  String get ntRead => 'Chạm để đọc';

  @override
  String ntSurprise(String name) {
    return '$name gửi bạn một bất ngờ 🎁';
  }

  @override
  String get ntUnwrap => 'Chạm để mở quà';

  @override
  String ntGoodnight(String name) {
    return '$name đã chúc ngủ ngon 🌙';
  }

  @override
  String get ntSweet => 'Mơ đẹp nhé, hai bạn 💫';

  @override
  String get ntSayBack => 'Chúc ngủ ngon lại';

  @override
  String ntGuessed(String name) {
    return '$name đoán xong rồi 🎯';
  }

  @override
  String ntGameSent(String name) {
    return '$name gửi bạn một trò chơi — đến lượt bạn!';
  }

  @override
  String ntGameTurn(String name) {
    return '$name xong rồi — đến lượt bạn!';
  }

  @override
  String ntGameScore(String num, String total) {
    return 'Người ấy được $num/$total. Xem kết quả';
  }

  @override
  String get ntGameHow => 'Bạn hiểu người ấy đến đâu?';

  @override
  String ntBegan(String time) {
    return 'Đã bắt đầu lúc $time';
  }

  @override
  String get ntOnline => 'Trực tuyến';

  @override
  String get ntInPerson => 'Gặp trực tiếp';

  @override
  String ntTime(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Đến giờ đi chơi rồi!',
      'romantic': 'Đến giờ hẹn hò rồi!',
      'meetup': 'Đến giờ gặp nhau rồi!',
      'trip': 'Đến giờ lên đường rồi!',
      'call': 'Đến giờ gọi điện rồi!',
      'birthday': 'Hôm nay là sinh nhật!',
      'anniversary': 'Hôm nay là ngày kỷ niệm!',
      'other': 'Đến giờ rồi!',
    });
    return '$_temp0';
  }

  @override
  String ntToday(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'hangout': 'Hôm nay hai bạn đi chơi!',
      'romantic': 'Hôm nay hai bạn hẹn hò!',
      'meetup': 'Hôm nay hai bạn gặp nhau!',
      'trip': 'Chuyến đi bắt đầu hôm nay!',
      'call': 'Hôm nay hai bạn gọi điện!',
      'birthday': 'Hôm nay là sinh nhật!',
      'anniversary': 'Hôm nay là ngày kỷ niệm!',
      'other': 'Là hôm nay!',
    });
    return '$_temp0';
  }

  @override
  String onDate(String date) {
    return 'ngày $date';
  }

  @override
  String get adSponsored => 'Được tài trợ';

  @override
  String adRewardCountdown(String seconds) {
    return 'Quảng cáo thử nghiệm — phần thưởng mở sau $seconds giây';
  }

  @override
  String get adSkipNoReward => 'Bỏ qua (không nhận thưởng)';

  @override
  String get pwDemoNoCharge => 'Chế độ demo: không thu tiền thật.';

  @override
  String get pwDemoNothingRestore =>
      'Không có giao dịch để khôi phục trong chế độ demo';

  @override
  String get widgetHelpSamsungBattery =>
      'Cài đặt → Ứng dụng → Duosy → Pin → Không hạn chế';

  @override
  String get widgetHelpXiaomiAutostart =>
      'Cài đặt → Ứng dụng → Quản lý ứng dụng → Duosy → Tự khởi động: Bật';

  @override
  String get widgetHelpXiaomiBattery => 'Tiết kiệm pin → Không hạn chế';

  @override
  String get widgetHelpOppoBattery =>
      'Cài đặt → Pin → Duosy → Cho phép hoạt động nền';

  @override
  String get widgetHelpOppoAutostart =>
      'Cài đặt → Ứng dụng → Duosy → Tự khởi chạy: Bật';

  @override
  String get widgetHelpVivoBattery =>
      'Cài đặt → Pin → Tiêu thụ điện năng nền → Duosy: Cho phép';

  @override
  String get widgetHelpVivoAutostart =>
      'i Manager → Quản lý ứng dụng → Tự khởi động → Duosy: Bật';

  @override
  String get widgetHelpPixelBattery =>
      'Cài đặt → Ứng dụng → Duosy → Mức sử dụng pin của ứng dụng → Không hạn chế';

  @override
  String get startupTitle => 'Cùng thử lại nhé';

  @override
  String get startupErrorBody =>
      'Duosy không thể khởi động xong. Vui lòng thử lại.';

  @override
  String get startupTimeoutBody =>
      'Duosy đang khởi động lâu hơn dự kiến. Vui lòng thử lại.';

  @override
  String get diagTitle => 'Trạng thái tiện ích';

  @override
  String get diagIntro =>
      'Kiểm tra điều gì có thể làm chậm tiện ích trên màn hình chính.';

  @override
  String get diagLastUpdate => 'Lần cập nhật dữ liệu gần nhất';

  @override
  String get diagNever => 'Chưa ghi nhận cập nhật nào';

  @override
  String get diagSyncHint =>
      'Đã lưu trên điện thoại này; màn hình chính có thể cập nhật sau.';

  @override
  String get diagPending => 'Đang chờ gửi';

  @override
  String get diagQueueHint =>
      'Nội dung đã lưu đang chờ mạng. Thử gửi lại tin nhắn lỗi trong Trò chuyện.';

  @override
  String get diagNotifications => 'Quyền thông báo';

  @override
  String get diagAllowed => 'Được phép';

  @override
  String get diagBlocked => 'Bị chặn';

  @override
  String get diagUnknown => 'Không thể kiểm tra';

  @override
  String get diagBattery => 'Hoạt động nền';

  @override
  String get diagBatteryRestricted => 'Sử dụng nền bị hạn chế';

  @override
  String get diagBatterySaver => 'Đang bật tiết kiệm pin';

  @override
  String get diagBatteryExempt => 'Được miễn tối ưu hóa pin';

  @override
  String get diagBatteryOptimized => 'Đang tối ưu hóa pin';

  @override
  String get diagBatteryHint =>
      'Cài đặt pin hoặc tự khởi động riêng của điện thoại vẫn có thể làm chậm cập nhật.';

  @override
  String get diagRefresh => 'Kiểm tra lại';

  @override
  String get diagChecking => 'Đang kiểm tra…';

  @override
  String get diagSettingsFailed =>
      'Không thể mở cài đặt. Xem trợ giúp dành cho điện thoại của bạn.';

  @override
  String diagPendingCount(String pending, String failed) {
    return '$pending đang chờ · $failed thất bại';
  }

  @override
  String get metricsTitle => 'Sử dụng và hiệu năng';

  @override
  String get metricsBody =>
      'Đo lường Firebase tùy chọn về ghép đôi, cài tiện ích và tốc độ. Dùng mã phiên bản cài đặt ứng dụng, không dùng tin nhắn, ảnh, tên hay mã mời của bạn. Mặc định tắt; có thể đổi bất cứ lúc nào.';

  @override
  String get metricsSaveFailed => 'Không lưu được lựa chọn. Vui lòng thử lại.';

  @override
  String get previewTitle => 'Xem trước thông báo';

  @override
  String get previewHint =>
      'Cho điện thoại này, cả khi khóa và mở khóa. Chế độ riêng tư ẩn ảnh và bong bóng chat. Android có thể ẩn thêm. Tiện ích và màn hình báo thức là riêng biệt.';

  @override
  String get previewFull => 'Toàn bộ nội dung';

  @override
  String get previewFullHint => 'Hiện người gửi, nội dung tin nhắn và ảnh.';

  @override
  String get previewName => 'Chỉ tên';

  @override
  String get previewNameHint =>
      'Hiện tên cùng thông báo chung. Nếu không rõ người gửi, hiện Duosy.';

  @override
  String get previewGeneric => 'Thông báo chung';

  @override
  String get previewGenericHint =>
      'Hiện Duosy và thông báo chung, không có tên, nội dung riêng tư hay ảnh.';

  @override
  String get previewSaving => 'Đang lưu…';

  @override
  String get previewSaveFailed =>
      'Không thể lưu. Hãy kết nối Internet rồi thử lại.';

  @override
  String get ntPrivatePreview => 'Mở Duosy để xem thông báo.';

  @override
  String get libraryTitle => 'Tìm trong trò chuyện';

  @override
  String get libraryRefresh => 'Làm mới';

  @override
  String get librarySearch => 'Tìm tin nhắn và chú thích';

  @override
  String get libraryAll => 'Tất cả';

  @override
  String get libraryStarred => 'Đã gắn sao';

  @override
  String get libraryText => 'Văn bản';

  @override
  String get libraryPhotos => 'Ảnh';

  @override
  String get libraryVoice => 'Giọng nói';

  @override
  String get libraryPrivateHint =>
      'Dấu sao đồng bộ riêng tư với tài khoản của bạn. Chúng không giữ lại tin nhắn tự biến mất.';

  @override
  String get libraryHint =>
      'Tìm kiếm trên thiết bị này. Tải tin nhắn cũ để tìm xa hơn.';

  @override
  String get libraryError => 'Không thể tải tin nhắn. Vui lòng làm mới.';

  @override
  String get libraryStarEmpty => 'Không có tin nhắn gắn sao khả dụng.';

  @override
  String get libraryEmpty => 'Không có kết quả trong lịch sử đã tải.';

  @override
  String get libraryOffline =>
      'Đang hiển thị lịch sử lưu đệm. Kết nối và làm mới để có kết quả mới nhất.';

  @override
  String get libraryStop => 'Dừng';

  @override
  String get libraryOlder => 'Tìm tin nhắn cũ';

  @override
  String get librarySearching => 'Đang tìm tin nhắn cũ…';

  @override
  String get libraryUnstar => 'Bỏ gắn sao';

  @override
  String get libraryStar => 'Gắn sao riêng tư';

  @override
  String get libraryStarFailed => 'Không thể cập nhật dấu sao. Hãy thử lại.';

  @override
  String get libraryUnavailable =>
      'Tin nhắn hoặc cuộc trò chuyện này không còn khả dụng.';
}
