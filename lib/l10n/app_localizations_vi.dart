// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get templatesEmpty =>
      'Chưa có mẫu. Nhấn + để tạo hoặc thêm các mẫu mặc định trong phần Cài đặt.';

  @override
  String get generateKeyFile => 'Tạo tệp khóa';

  @override
  String get errorCreateKeyFile => 'Không thể lưu và xác minh tệp khóa.';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsLanguageSystem => 'Theo hệ thống';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Trang chủ';

  @override
  String get navigationGenerate => 'Tạo';

  @override
  String get navigationCheck => 'Kiểm tra';

  @override
  String get demoDatabaseSubtitle => 'Cơ sở dữ liệu mẫu · Mật khẩu: demo1234';

  @override
  String get demoDatabasePassword => 'Mật khẩu mẫu: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Xóa cơ sở dữ liệu mẫu';

  @override
  String get demoDatabaseRemoveMessage =>
      'Xóa cơ sở dữ liệu mẫu? Sau khi xóa sẽ không thể khôi phục.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Tắt “Ghi nhớ tệp gần đây” cũng sẽ xóa cơ sở dữ liệu mẫu và không thể khôi phục. Tiếp tục?';

  @override
  String get demoDatabaseRemoveConfirm => 'Xác nhận';

  @override
  String get fileSelectTitle => 'Mở cơ sở dữ liệu';

  @override
  String get fileSelectOpenMenu => 'Thao tác cơ sở dữ liệu';

  @override
  String get fileSelectOpenFile => 'Mở tệp';

  @override
  String get fileSelectNewDatabase => 'Tạo CSDL';

  @override
  String get fileSelectRecentFiles => 'Tệp gần đây';

  @override
  String get fileSelectNoRecent =>
      'Chưa có tệp gần đây. Hãy mở cơ sở dữ liệu KeePass (.kdbx) để bắt đầu.';

  @override
  String get fileSelectRemove => 'Xóa khỏi danh sách tệp gần đây';

  @override
  String get remoteOpenTitle => 'Mở từ máy chủ';

  @override
  String get remoteServerType => 'Loại máy chủ';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Địa chỉ';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'Tên người dùng';

  @override
  String get remotePassword => 'Mật khẩu';

  @override
  String get remoteRemember => 'Ghi nhớ thông tin đăng nhập';

  @override
  String get remoteRememberHint =>
      'Thông tin được lưu trong vùng lưu trữ bảo mật của thiết bị. Nếu không lưu, bạn sẽ phải nhập lại mỗi lần mở tệp.';

  @override
  String get remoteConnect => 'Kết nối';

  @override
  String get remoteUp => 'Thư mục cha';

  @override
  String get remoteEmptyFolder => 'Thư mục trống';

  @override
  String get remoteCancel => 'Hủy';

  @override
  String get remoteSignIn => 'Đăng nhập';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Đăng nhập vào $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'Máy chủ đã từ chối tên người dùng hoặc mật khẩu.';

  @override
  String get remoteCertificateTitle => 'Chứng chỉ không được nhận diện';

  @override
  String remoteCertificateBody(String server) {
    return 'Hệ thống không nhận diện được chứng chỉ của $server. Chỉ chấp nhận nếu dấu vân tay SHA-256 dưới đây khớp với dấu vân tay của máy chủ:';
  }

  @override
  String get remoteCertificateAccept => 'Chấp nhận';

  @override
  String get errorRemoteAuth =>
      'Máy chủ đã từ chối tên người dùng hoặc mật khẩu.';

  @override
  String get errorRemoteUnreachable =>
      'Không thể kết nối với máy chủ. Hãy kiểm tra kết nối và địa chỉ.';

  @override
  String get errorRemoteNotFound =>
      'Không tìm thấy tệp hoặc thư mục trên máy chủ.';

  @override
  String errorRemoteServer(int status) {
    return 'Máy chủ trả về lỗi ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Kết nối phải được mã hóa. Hãy dùng địa chỉ bắt đầu bằng https://.';

  @override
  String get errorRemoteCanceled => 'Đã hủy truy cập máy chủ.';

  @override
  String get errorRemoteAddress => 'Địa chỉ không hợp lệ.';

  @override
  String get unlockPassword => 'Mật khẩu chính';

  @override
  String get unlockShowPassword => 'Hiện mật khẩu';

  @override
  String get unlockHidePassword => 'Ẩn mật khẩu';

  @override
  String get unlockKeyFile => 'Tệp khóa';

  @override
  String get unlockNoKeyFile => 'Không có tệp khóa';

  @override
  String get unlockChooseKeyFile => 'Chọn tệp khóa';

  @override
  String get unlockRemoveKeyFile => 'Bỏ tệp khóa';

  @override
  String get unlockButton => 'Mở khóa';

  @override
  String get unlockInProgress => 'Đang mở khóa…';

  @override
  String get errorInvalidCredentials => 'Mật khẩu hoặc tệp khóa không đúng.';

  @override
  String get errorFileCorrupted =>
      'Tệp bị hỏng hoặc không phải cơ sở dữ liệu KeePass.';

  @override
  String get errorUnsupported =>
      'Định dạng cơ sở dữ liệu hoặc thuật toán không được hỗ trợ.';

  @override
  String get errorFileTooLarge => 'Tệp vượt quá giới hạn 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'Cơ sở dữ liệu sau khi giải nén vượt quá giới hạn kích thước.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Thiết lập dẫn xuất khóa vượt quá giới hạn bộ nhớ hoặc tính toán được hỗ trợ.';

  @override
  String get errorKeyFileUnavailable =>
      'Không thể đọc tệp khóa. Hãy chọn lại tệp.';

  @override
  String get errorFileUnavailable =>
      'Không thể đọc cơ sở dữ liệu. Hãy mở lại tệp.';

  @override
  String get errorGeneric => 'Không thể mở cơ sở dữ liệu.';

  @override
  String get groupLock => 'Khóa cơ sở dữ liệu';

  @override
  String get groupEmpty => 'Nhóm này trống.';

  @override
  String get entryUntitled => '(không có tiêu đề)';

  @override
  String get cancel => 'Hủy';

  @override
  String get saving => 'Đang lưu…';

  @override
  String get searchTitle => 'Tìm kiếm';

  @override
  String get searchHint => 'Tìm mục';

  @override
  String get searchClear => 'Xóa nội dung tìm kiếm';

  @override
  String get searchNoResults => 'Không tìm thấy mục nào.';

  @override
  String get favoritesTitle => 'Yêu thích';

  @override
  String get recentPasswordsTitle => 'Mật khẩu gần đây';

  @override
  String get settingsRecentPasswordsHint =>
      'Hiển thị mục trên trang chủ sau khi bạn sao chép một trường hoặc mã OTP của mục đó.';

  @override
  String get settingsRecentPasswordLimit => 'Số mật khẩu gần đây';

  @override
  String get favoritesEmpty => 'Chưa có mục yêu thích.';

  @override
  String get entryFavoriteAdd => 'Thêm vào yêu thích';

  @override
  String get entryFavoriteRemove => 'Bỏ khỏi yêu thích';

  @override
  String get groupAddEntry => 'Thêm mục hoặc nhóm';

  @override
  String get entryTitle => 'Tiêu đề';

  @override
  String get entryUserName => 'Tên người dùng';

  @override
  String get entryPassword => 'Mật khẩu';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'Ghi đè URL';

  @override
  String get entryNotes => 'Ghi chú';

  @override
  String entryCopy(String field) {
    return 'Sao chép $field';
  }

  @override
  String get entryShow => 'Hiện';

  @override
  String get entryHide => 'Ẩn';

  @override
  String get entryHiddenValue => 'Giá trị đã ẩn';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Đã sao chép. Bảng nhớ tạm sẽ được xóa sau $seconds giây.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Chỉnh sửa';

  @override
  String get entryDelete => 'Xóa';

  @override
  String itemsSelected(int count) {
    return 'Đã chọn $count mục';
  }

  @override
  String get itemsSelectAll => 'Chọn tất cả';

  @override
  String get itemsSelectAllShort => 'Chọn hết';

  @override
  String get itemsDeleteRecycle =>
      'Chuyển các mục đã chọn và nội dung bên trong vào thùng rác?';

  @override
  String get itemsDeletePermanent =>
      'Xóa vĩnh viễn các mục đã chọn và nội dung bên trong? Không thể hoàn tác thao tác này.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Xóa mục này? Mục sẽ được chuyển vào thùng rác.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Xóa vĩnh viễn mục này? Không thể hoàn tác.';

  @override
  String get entryEditTitleNew => 'Mục mới';

  @override
  String get entryEditTitle => 'Chỉnh sửa mục';

  @override
  String get entryEditSave => 'Lưu';

  @override
  String get entryEditAddField => 'Thêm trường';

  @override
  String get entryEditFieldName => 'Tên trường';

  @override
  String get entryEditFieldValue => 'Giá trị';

  @override
  String get entryEditFieldProtected => 'Được bảo vệ';

  @override
  String get entryEditRemoveField => 'Xóa trường';

  @override
  String get entryEditFieldNameRequired => 'Nhập tên';

  @override
  String get entryEditFieldNameDuplicate => 'Tên này đã được dùng';

  @override
  String get entryEditFieldNameReserved =>
      'Tên này dành riêng cho trường chuẩn';

  @override
  String get entryEditDiscardTitle => 'Bỏ các thay đổi?';

  @override
  String get entryEditDiscard => 'Bỏ thay đổi';

  @override
  String get entryEditKeepEditing => 'Tiếp tục chỉnh sửa';

  @override
  String get errorSaveUnavailable =>
      'Không thể truy cập tệp nữa. Các thay đổi chưa được lưu.';

  @override
  String get errorSaveFailed => 'Lưu thất bại. Các thay đổi chưa được lưu.';

  @override
  String get errorSaveBusy => 'Đang có thao tác lưu khác.';

  @override
  String get errorSaveLocked => 'Cơ sở dữ liệu đã bị khóa.';

  @override
  String get entryEditGenerate => 'Tạo mật khẩu';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds giây';
  }

  @override
  String get entryTotpInvalid => 'Thiết lập TOTP không hợp lệ.';

  @override
  String get generatorTitle => 'Trình tạo mật khẩu';

  @override
  String get generatorUse => 'Sử dụng';

  @override
  String get generatorRegenerate => 'Tạo lại';

  @override
  String generatorEntropy(int bits) {
    return 'Entropy: $bits bit';
  }

  @override
  String get generatorInvalid =>
      'Chọn ít nhất một loại ký tự hoặc chỉ định số từ.';

  @override
  String get generatorNoValue => 'Tạo mật khẩu mới';

  @override
  String get generatorProfile => 'Cấu hình';

  @override
  String get generatorProfileCustom => 'Tùy chỉnh';

  @override
  String get generatorCharacters => 'Ký tự';

  @override
  String get generatorLength => 'Độ dài';

  @override
  String get generatorUpperCase => 'Chữ hoa (A-Z)';

  @override
  String get generatorLowerCase => 'Chữ thường (a-z)';

  @override
  String get generatorDigits => 'Chữ số (0-9)';

  @override
  String get generatorMinus => 'Dấu trừ (-)';

  @override
  String get generatorUnderline => 'Gạch dưới (_)';

  @override
  String get generatorSpace => 'Dấu cách';

  @override
  String get generatorSpecials => 'Ký tự đặc biệt';

  @override
  String get generatorSpecialsExtended => 'Ký tự đặc biệt mở rộng';

  @override
  String generatorBrackets(String chars) {
    return 'Dấu ngoặc ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Loại ký tự dễ nhầm ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Ít nhất một ký tự mỗi nhóm';

  @override
  String get generatorPassphrase => 'Cụm mật khẩu';

  @override
  String get generatorWordCount => 'Số từ';

  @override
  String get generatorSeparator => 'Dấu phân cách';

  @override
  String get generatorCaseLower => 'chữ thường';

  @override
  String get generatorCaseUpper => 'CHỮ HOA';

  @override
  String get generatorCasePascal => 'Viết hoa chữ đầu';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsDatabase => 'Cơ sở dữ liệu';

  @override
  String get settingsSecurity => 'Bảo mật';

  @override
  String get settingsDisplay => 'Giao diện';

  @override
  String get settingsFiles => 'Tệp';

  @override
  String get settingsSourceCode => 'Mã nguồn';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get settingsAbout => 'Giới thiệu';

  @override
  String get settingsAppVersion => 'Phiên bản ứng dụng';

  @override
  String get settingsClipboardTimeout => 'Thời gian chờ xóa bảng nhớ tạm';

  @override
  String get settingsLockTimeout => 'Khóa sau khi không hoạt động';

  @override
  String get settingsLockNever => 'Không bao giờ';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds giây',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Khóa khi màn hình tắt';

  @override
  String get settingsLockOnScreenOffHint =>
      'Trên iOS, cơ sở dữ liệu chỉ khóa cùng thiết bị nếu bạn đã đặt mật mã thiết bị.';

  @override
  String get settingsSecureScreen => 'Bảo vệ màn hình';

  @override
  String get screenProtectionWarning =>
      'Không thể bật bảo vệ màn hình. Nếu tiếp tục, nội dung cơ sở dữ liệu có thể xuất hiện trong ảnh chụp hoặc bản ghi màn hình.';

  @override
  String get screenProtectionContinue => 'Chấp nhận rủi ro và tiếp tục';

  @override
  String get settingsSecureScreenHint =>
      'Chặn chụp ảnh, ghi màn hình và ẩn bản xem trước trong các ứng dụng gần đây.';

  @override
  String get settingsOpenNotification => 'Thông báo cơ sở dữ liệu đang mở';

  @override
  String get settingsOpenNotificationHint =>
      'Hiển thị thông báo có nút Khóa khi cơ sở dữ liệu đang mở.';

  @override
  String get settingsAutofill => 'Tự động điền';

  @override
  String get settingsAutofillOn => 'KeePassMobile là dịch vụ tự động điền';

  @override
  String get settingsAutofillOff =>
      'Nhấn để chọn KeePassMobile trong cài đặt hệ thống';

  @override
  String get autofillChooseDatabase => 'Chọn cơ sở dữ liệu';

  @override
  String get autofillNoRecentFiles =>
      'Chưa có cơ sở dữ liệu gần đây. Hãy mở cơ sở dữ liệu trong KeePassMobile trước.';

  @override
  String get autofillClose => 'Đóng';

  @override
  String get autofillPickTitle => 'Chọn mục';

  @override
  String autofillFor(String target) {
    return 'Điền cho $target';
  }

  @override
  String get autofillMatches => 'Các mục cho ứng dụng hoặc trang web này';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain trong $app';
  }

  @override
  String get autofillApproximateTitle => 'Xác nhận nơi nhận';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry” chỉ khớp qua tên miền liên quan hoặc nội dung tìm kiếm. Điền thông tin đăng nhập này vào $target?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” được liên kết với $app. Trước khi điền thông tin đăng nhập, hãy xác nhận bạn nhận ra ứng dụng đã cài đặt này.';
  }

  @override
  String get autofillFillAndRememberApp => 'Ghi nhớ';

  @override
  String get autofillSaveAndRememberApp => 'Tạo mục và ghi nhớ ứng dụng';

  @override
  String get autofillRememberAppSignature =>
      'Chọn “Ghi nhớ” để điền ngay và lưu chứng chỉ ký của ứng dụng trên thiết bị này cho những lần điền sau.';

  @override
  String get autofillNoMatches =>
      'Không tìm thấy mục phù hợp. Hãy tìm trong cơ sở dữ liệu bên dưới.';

  @override
  String get autofillSearchAll => 'Tìm trong cơ sở dữ liệu';

  @override
  String get autofillSearchHint => 'Tìm kiếm';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'Ứng dụng $app cho biết đang hiển thị trang $domain. Ứng dụng khác có thể mạo nhận trang này để lấy thông tin đăng nhập. Chỉ dùng mục của trang nếu bạn tin cậy ứng dụng.';
  }

  @override
  String get autofillUseDomainOnce => 'Chỉ dùng trang lần này';

  @override
  String get autofillUseDomainAlways => 'Luôn dùng trang này trong ứng dụng';

  @override
  String get autofillRememberTitle => 'Ghi nhớ mục này?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Điền bằng “$entry” và ghi nhớ liên kết với $target. Trường $field sẽ được thêm vào mục, sau đó cơ sở dữ liệu sẽ được lưu.';
  }

  @override
  String get autofillFillOnly => 'Chỉ lần này';

  @override
  String get autofillFillAndRemember => 'Ghi nhớ';

  @override
  String get openNotificationChannel => 'Cơ sở dữ liệu đang mở';

  @override
  String get openNotificationText => 'Cơ sở dữ liệu đang mở';

  @override
  String get openNotificationLock => 'Khóa';

  @override
  String get settingsMaskPassword => 'Ẩn mật khẩu';

  @override
  String get settingsMaskTotp => 'Ẩn mã TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Hiện tên nhóm trong kết quả tìm kiếm';

  @override
  String get settingsShowGroupInEntry => 'Hiện nhóm trong chi tiết mục';

  @override
  String get settingsListTextSize => 'Cỡ chữ trong danh sách';

  @override
  String get settingsSizeSmall => 'Nhỏ';

  @override
  String get settingsSizeMedium => 'Vừa';

  @override
  String get settingsSizeLarge => 'Lớn';

  @override
  String get entryGroup => 'Nhóm';

  @override
  String get entryCreated => 'Ngày tạo';

  @override
  String get entryModified => 'Sửa đổi lần cuối';

  @override
  String get settingsShowUserName => 'Hiện tên người dùng trong danh sách';

  @override
  String get settingsTheme => 'Chủ đề';

  @override
  String get settingsThemeSystem => 'Theo hệ thống';

  @override
  String get settingsThemeLight => 'Sáng';

  @override
  String get settingsThemeDark => 'Tối';

  @override
  String get settingsRememberRecentFiles => 'Ghi nhớ tệp gần đây';

  @override
  String get settingsRememberKeyFile => 'Ghi nhớ tệp khóa';

  @override
  String get createDatabaseTitle => 'Cơ sở dữ liệu mới';

  @override
  String get createDatabaseConfirm => 'Xác nhận mật khẩu';

  @override
  String get createDatabaseButton => 'Tạo cơ sở dữ liệu';

  @override
  String get createDatabaseInProgress => 'Đang tạo…';

  @override
  String get createDatabaseKeyRequired => 'Nhập mật khẩu hoặc chọn tệp khóa.';

  @override
  String get createDatabaseMismatch => 'Hai mật khẩu không khớp.';

  @override
  String get createDatabaseInfo =>
      'Cơ sở dữ liệu dùng KDBX 4, AES-256 và Argon2id (64 MiB). Tiếp theo, hãy chọn nơi lưu.';

  @override
  String get errorCreateFailed =>
      'Không thể tạo cơ sở dữ liệu. Chưa mở tệp nào.';

  @override
  String get groupMore => 'Thao tác khác';

  @override
  String get groupSort => 'Sắp xếp';

  @override
  String get groupSortAscending => 'Tên: A–Z';

  @override
  String get groupSortDescending => 'Tên: Z–A';

  @override
  String get groupSortDatabase => 'Thứ tự cơ sở dữ liệu';

  @override
  String get groupSortModification => 'Sửa đổi: mới nhất trước';

  @override
  String get groupSortCreation => 'Ngày tạo: cũ nhất trước';

  @override
  String get dbSettingsTitle => 'Cài đặt cơ sở dữ liệu';

  @override
  String get dbSettingsTemplatesGroup => 'Nhóm mẫu cho mục';

  @override
  String get dbSettingsTemplatesNone => 'Không có';

  @override
  String get dbSettingsName => 'Tên cơ sở dữ liệu';

  @override
  String get dbSettingsRootGroupName => 'Tên nhóm gốc';

  @override
  String get dbSettingsDefaultUserName => 'Tên người dùng mặc định';

  @override
  String get dbSettingsRecycleBin => 'Thùng rác';

  @override
  String get dbSettingsHistoryMaxItems => 'Số phiên bản trong lịch sử mỗi mục';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Dung lượng tối đa cho lịch sử mỗi mục (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'Để trống nếu không giới hạn';

  @override
  String dbSettingsEncryption(int version) {
    return 'Mã hóa (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Thuật toán mã hóa';

  @override
  String get dbSettingsKdf => 'Dẫn xuất khóa';

  @override
  String get dbSettingsRounds => 'Số vòng biến đổi';

  @override
  String get dbSettingsMemory => 'Bộ nhớ (MiB)';

  @override
  String get dbSettingsIterations => 'Số lần lặp';

  @override
  String get dbSettingsParallelism => 'Mức song song (số luồng)';

  @override
  String get dbSettingsMeasure => 'Đo thời gian mở';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Mất khoảng $seconds giây để mở trên thiết bị này.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Nhập giá trị từ $min đến $max.';
  }

  @override
  String get dbSettingsSaved => 'Đã lưu cài đặt cơ sở dữ liệu.';

  @override
  String get cipherAes => 'AES-256';

  @override
  String get cipherChaCha20 => 'ChaCha20';

  @override
  String get cipherTwofish => 'Twofish';

  @override
  String get kdfAes => 'AES-KDF';

  @override
  String get kdfArgon2d => 'Argon2d';

  @override
  String get kdfArgon2id => 'Argon2id';

  @override
  String get changeKeyTitle => 'Đổi khóa chính';

  @override
  String get changeKeyNewPassword => 'Mật khẩu chính mới';

  @override
  String get changeKeyButton => 'Đổi khóa';

  @override
  String get changeKeyInProgress => 'Đang đổi khóa…';

  @override
  String get changeKeyInfo =>
      'Sau khi đổi, chỉ có thể dùng khóa mới để mở cơ sở dữ liệu.';

  @override
  String get changeKeyDone => 'Đã đổi khóa chính.';

  @override
  String get exportTitle => 'Xuất bản sao';

  @override
  String exportDone(String name) {
    return 'Đã xuất bản sao được mã hóa: $name';
  }

  @override
  String get entryEditTotpSetup => 'Thiết lập TOTP';

  @override
  String get entryEditTotpUri => 'URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Dán địa chỉ otpauth:// do dịch vụ cung cấp (thường nằm cạnh mã QR). Địa chỉ này sẽ thay thế thiết lập TOTP của mục.';

  @override
  String get entryEditTotpInvalid => 'URI otpauth:// không hợp lệ.';

  @override
  String get entryEditTotpApply => 'Áp dụng';

  @override
  String get generatorSaveProfile => 'Lưu thành cấu hình';

  @override
  String get generatorRemoveProfile => 'Xóa cấu hình';

  @override
  String get generatorProfileName => 'Tên cấu hình';

  @override
  String get generatorProfileReserved =>
      'Tên này đã được dùng cho một cấu hình có sẵn.';

  @override
  String get fileSelectNotPersistent =>
      'Chỉ có thể truy cập tệp này khi ứng dụng đang mở. Bạn sẽ phải chọn lại tệp vào lần sau.';

  @override
  String get deviceBlockedTitle => 'Thiết bị không an toàn';

  @override
  String get deviceBlockedBody =>
      'Không thể dùng KeePassMobile trên thiết bị đã root, bẻ khóa hoặc có cấu hình không an toàn. Ứng dụng sẽ duy trì trạng thái khóa để bảo vệ cơ sở dữ liệu.';

  @override
  String get entryIcon => 'Biểu tượng';

  @override
  String get entryEditChooseIcon => 'Chọn biểu tượng';

  @override
  String entryEditIconNumber(int number) {
    return 'Biểu tượng $number';
  }

  @override
  String get entryExpires => 'Có ngày hết hạn';

  @override
  String entryExpiresOn(String date) {
    return 'Hết hạn vào $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Đã hết hạn vào $date';
  }

  @override
  String get entryEditExpiryDate => 'Ngày hết hạn';

  @override
  String get entryTags => 'Nhãn';

  @override
  String get entryEditTagsHint => 'Phân cách bằng dấu phẩy hoặc chấm phẩy';

  @override
  String get entryHistory => 'Lịch sử';

  @override
  String entryHistoryVersion(String date) {
    return 'Phiên bản ngày $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, chỉ đọc.';
  }

  @override
  String get entryHistoryRestore => 'Khôi phục';

  @override
  String get entryHistoryDelete => 'Xóa phiên bản';

  @override
  String get entryHistoryRestoreConfirm =>
      'Khôi phục phiên bản này? Phiên bản hiện tại sẽ được giữ trong lịch sử.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Xóa phiên bản này khỏi lịch sử? Không thể hoàn tác.';

  @override
  String get entryHistoryUndated => 'Phiên bản không có ngày';

  @override
  String get close => 'Đóng';

  @override
  String get entryAttachments => 'Tệp đính kèm';

  @override
  String get entryEditAttachmentAdd => 'Thêm tệp đính kèm';

  @override
  String get entryEditAttachmentRemove => 'Bỏ tệp đính kèm';

  @override
  String get entryEditAttachmentUnreadable => 'Không thể đọc tệp đã chọn.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Tệp vượt quá kích thước tối đa $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Đã có tệp đính kèm';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Mục này đã có tệp đính kèm tên “$name”. Thay thế hay giữ cả hai?';
  }

  @override
  String get entryEditAttachmentReplace => 'Thay thế';

  @override
  String get entryEditAttachmentRename => 'Giữ cả hai';

  @override
  String get entryAttachmentNoPreview =>
      'Không có bản xem trước cho loại tệp này.';

  @override
  String entryAttachmentSave(String name) {
    return 'Lưu $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” sẽ được lưu không mã hóa và không còn được cơ sở dữ liệu bảo vệ. Bất kỳ ai có quyền truy cập tệp đều có thể đọc. Tiếp tục?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Lưu';

  @override
  String entryAttachmentSaved(String name) {
    return 'Đã lưu tệp đính kèm: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'Không thể lưu tệp đính kèm.';

  @override
  String get entryUrlOpen => 'Mở trong trình duyệt';

  @override
  String get entryUrlNotSupported => 'Chỉ có thể mở địa chỉ http và https.';

  @override
  String get entryUrlNoApp => 'Không có ứng dụng nào mở được địa chỉ này.';

  @override
  String get unlockBiometric => 'Mở khóa bằng sinh trắc học';

  @override
  String get biometricPromptTitle => 'Mở khóa cơ sở dữ liệu';

  @override
  String get biometricPromptCancel => 'Dùng mật khẩu';

  @override
  String get biometricEnableTitle => 'Bật mở khóa bằng sinh trắc học';

  @override
  String get biometricUpdateTitle => 'Cập nhật mở khóa bằng sinh trắc học';

  @override
  String get errorBiometricUnavailable =>
      'Không thể dùng sinh trắc học. Hãy đăng ký vân tay hoặc khuôn mặt và đặt khóa màn hình trên thiết bị.';

  @override
  String get errorBiometricFailed =>
      'Mở khóa bằng sinh trắc học thất bại. Hãy dùng mật khẩu.';

  @override
  String get errorBiometricInvalidated =>
      'Dữ liệu sinh trắc học trên thiết bị đã thay đổi nên tính năng mở khóa này đã tắt. Hãy mở khóa bằng mật khẩu rồi bật lại trong cài đặt cơ sở dữ liệu.';

  @override
  String get errorBiometricStale =>
      'Cơ sở dữ liệu đã được sửa ở nơi khác hoặc khóa đã đổi. Mở khóa bằng mật khẩu để cập nhật tính năng mở khóa bằng sinh trắc học.';

  @override
  String get dbSettingsBiometric => 'Mở khóa bằng sinh trắc học';

  @override
  String get dbSettingsBiometricInfo =>
      'Mở cơ sở dữ liệu này bằng vân tay hoặc khuôn mặt. Thiết bị chỉ lưu khóa dẫn xuất và bảo vệ khóa bằng sinh trắc học.';

  @override
  String get dbSettingsKdfLocked =>
      'Khi mở khóa bằng sinh trắc học, thiết lập dẫn xuất khóa được cố định. Để thay đổi, hãy tắt tính năng này, khóa cơ sở dữ liệu rồi mở lại bằng mật khẩu.';

  @override
  String get errorSaveKdfLocked =>
      'Không thể thay đổi thiết lập dẫn xuất khóa trong phiên này. Hãy mở cơ sở dữ liệu bằng mật khẩu.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Đã đổi khóa chính và tắt mở khóa bằng sinh trắc học. Bạn có thể bật lại trong cài đặt cơ sở dữ liệu.';

  @override
  String get biometricOfferTitle => 'Mở khóa bằng sinh trắc học';

  @override
  String get biometricOfferBody =>
      'Mở cơ sở dữ liệu này bằng vân tay hoặc khuôn mặt? Khóa dẫn xuất sẽ nằm trên thiết bị này và được bảo vệ bằng sinh trắc học. Chọn “Không hỏi lại” để bỏ qua lời mời sau này cho cơ sở dữ liệu này. Bạn có thể bật trong Cài đặt → Cài đặt cơ sở dữ liệu.';

  @override
  String get biometricOfferEnable => 'Bật';

  @override
  String get biometricOfferNever => 'Không hỏi lại';

  @override
  String get biometricOfferEnabled => 'Đã bật mở khóa bằng sinh trắc học.';

  @override
  String get externalChangeTitle => 'Tệp đã được sửa ở nơi khác';

  @override
  String externalChangeBody(String name) {
    return '“$name” đã được ứng dụng hoặc thiết bị khác sửa sau khi mở. “Đồng bộ” sẽ hợp nhất hai phiên bản. “Ghi đè” sẽ thay bằng phiên bản này và làm mất các thay đổi ở nơi khác.';
  }

  @override
  String get externalChangeSynchronize => 'Đồng bộ';

  @override
  String get externalChangeOverwrite => 'Ghi đè';

  @override
  String get externalChangeCancel => 'Hủy';

  @override
  String get errorSaveExternalCanceled =>
      'Đã hủy lưu vì tệp được sửa ở nơi khác. Các thay đổi của bạn chưa được lưu.';

  @override
  String get errorSyncKeyMismatch =>
      'Không thể đồng bộ vì tệp được sửa ở nơi khác dùng khóa chính khác. Chưa ghi dữ liệu nào.';

  @override
  String get errorSyncNeedsPassword =>
      'Không thể đồng bộ khi thiếu mật khẩu. Hãy khóa cơ sở dữ liệu rồi mở lại bằng mật khẩu chính. Chưa ghi dữ liệu nào.';

  @override
  String get errorSyncDifferentDatabase =>
      'Không thể đồng bộ vì tệp đã được thay bằng cơ sở dữ liệu khác. Chưa ghi dữ liệu nào.';

  @override
  String get syncNow => 'Đồng bộ ngay';

  @override
  String get syncInProgress => 'Đang đồng bộ…';

  @override
  String get syncUnchanged => 'Tệp chưa thay đổi, không có gì cần đồng bộ.';

  @override
  String get syncDone =>
      'Đã đồng bộ cơ sở dữ liệu với các thay đổi ở nơi khác.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'Dùng khóa riêng SSH';

  @override
  String get sshPrivateKey => 'Khóa riêng OpenSSH';

  @override
  String get sshChooseKey => 'Chọn tệp khóa riêng';

  @override
  String get sshPassphrase => 'Cụm mật khẩu cho khóa riêng';

  @override
  String get sshHostTitle => 'Xác minh máy chủ SSH';

  @override
  String sshHostBody(String server) {
    return 'Đây là lần đầu kết nối đến $server. Trước khi chấp nhận, hãy đối chiếu dấu vân tay này với dấu do quản trị viên máy chủ cung cấp.';
  }

  @override
  String get errorSshHostChanged =>
      'Khóa SSH của máy chủ đã thay đổi. Kết nối đã bị chặn. Hãy xác minh máy chủ với quản trị viên.';

  @override
  String get errorSshKey =>
      'Khóa riêng không hợp lệ hoặc cụm mật khẩu không đúng.';

  @override
  String get errorSftp =>
      'Thao tác SFTP thất bại. Hãy kiểm tra quyền và xem máy chủ có hỗ trợ đổi tên không.';

  @override
  String get errorRemoteConflict =>
      'Tệp trên máy chủ đã thay đổi trong lúc lưu. Chưa ghi dữ liệu nào lên máy chủ. Hãy đồng bộ rồi thử lại.';

  @override
  String get settingsRemoteCache => 'Bộ nhớ đệm cục bộ cho cơ sở dữ liệu từ xa';

  @override
  String get settingsRemoteCacheHint =>
      'Giữ một bản sao KDBX được mã hóa và loại bản sao này khỏi các bản sao lưu. Tắt tùy chọn này sẽ giữ lại các thay đổi đang chờ tải lên.';

  @override
  String get settingsRemoteCacheClear => 'Xóa các bản sao cục bộ đã đồng bộ';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Các thay đổi đang chờ tải lên sẽ được giữ lại. Cần kết nối với máy chủ để tạo lại các bản sao cục bộ.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Đã dọn xong các bản sao đã đồng bộ.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Không thể xác minh một số bản sao hoặc chúng đã thay đổi trong khi dọn dẹp.';

  @override
  String get cacheOffline =>
      'Đang ngoại tuyến, dùng bản sao cục bộ được mã hóa.';

  @override
  String get cachePending =>
      'Đã lưu các thay đổi trên thiết bị này, đang chờ tải lên máy chủ.';

  @override
  String get cacheUnavailable =>
      'Bộ nhớ đệm cục bộ không khả dụng. Có thể không có bản sao để dùng ngoại tuyến.';

  @override
  String get cacheChanged =>
      'Bản sao cục bộ đã thay đổi trong phiên khác. Hãy mở lại cơ sở dữ liệu trước khi đồng bộ. Không bản sao nào bị ghi đè.';

  @override
  String get unlockFromCache => 'Mở bản sao cục bộ mà không kết nối máy chủ';

  @override
  String get cacheSyncFailed =>
      'Đồng bộ thất bại. Bản sao cục bộ vẫn được giữ.';

  @override
  String get unlockChooseAgain => 'Chọn lại tệp';

  @override
  String get groupCreate => 'Nhóm mới';

  @override
  String get groupEdit => 'Chỉnh sửa nhóm';

  @override
  String get iconImport => 'Nhập hình ảnh';

  @override
  String get iconCustom => 'Biểu tượng tùy chỉnh';

  @override
  String get databasesClose => 'Đóng cơ sở dữ liệu';

  @override
  String get databasesMove => 'Chuyển sang cơ sở dữ liệu khác';

  @override
  String get databasesMoveIncomplete =>
      'Đã lưu bản sao nhưng không thể xóa bản gốc.';

  @override
  String get databasesCopy => 'Sao chép sang cơ sở dữ liệu khác';

  @override
  String get linkedDatabaseFailure =>
      'Không thể mở cơ sở dữ liệu liên kết. Nếu nằm trên máy chủ, trước tiên hãy mở thủ công rồi lưu thông tin đăng nhập.';

  @override
  String get linkedDatabaseAdd => 'Thêm cơ sở dữ liệu liên kết';

  @override
  String get linkedDatabaseAddHint =>
      'Liên kết một cơ sở dữ liệu khác đang mở để tự động mở khóa cùng với cơ sở dữ liệu này.';

  @override
  String get linkedDatabasePassword =>
      'Mật khẩu của cơ sở dữ liệu liên kết (lưu trong cơ sở dữ liệu này)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Liên kết này có các quy tắc riêng theo thiết bị. Việc cho phép sẽ kích hoạt liên kết trên thiết bị này.';

  @override
  String get linkedDatabaseTitle => 'Mở cơ sở dữ liệu liên kết?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Cho phép truy cập $database? Tệp khóa: $keyFile. Quyền này sẽ được ghi nhớ cho liên kết.';
  }

  @override
  String get linkedDatabaseAllow => 'Cho phép';

  @override
  String get databasesTitle => 'Cơ sở dữ liệu đang mở';

  @override
  String get databasesOpenAnother => 'Mở cơ sở dữ liệu khác';

  @override
  String get searchGoToGroup => 'Đi đến nhóm';

  @override
  String get groupName => 'Tên nhóm';

  @override
  String get groupNameRequired => 'Nhập tên nhóm.';

  @override
  String get groupDelete => 'Xóa nhóm';

  @override
  String get groupDeleteToBin =>
      'Chuyển nhóm này cùng toàn bộ nội dung vào thùng rác?';

  @override
  String get groupDeletePermanent =>
      'Xóa vĩnh viễn nhóm này cùng toàn bộ nội dung? Không thể hoàn tác.';

  @override
  String get itemMoveTitle => 'Di chuyển';

  @override
  String get itemNoDestination => 'Không có nhóm đích phù hợp.';

  @override
  String get itemRestore => 'Khôi phục';

  @override
  String get itemDuplicate => 'Nhân bản';

  @override
  String get itemDuplicateSuffix => 'bản sao';

  @override
  String get errorItemOperation =>
      'Mục hoặc nhóm đích không cho phép thao tác này.';

  @override
  String get errorFieldReference => 'Không thể phân giải tham chiếu trường.';

  @override
  String get searchOptions => 'Tùy chọn tìm kiếm';

  @override
  String get searchFieldTitle => 'Tiêu đề';

  @override
  String get searchFieldUserName => 'Tên người dùng';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Mật khẩu';

  @override
  String get searchFieldNotes => 'Ghi chú';

  @override
  String get searchFieldOther => 'Trường khác';

  @override
  String get searchFieldTags => 'Nhãn';

  @override
  String get searchFieldGroup => 'Tên nhóm';

  @override
  String get searchCaseSensitive => 'Phân biệt chữ hoa, chữ thường';

  @override
  String get searchExcludeExpired => 'Loại trừ mục đã hết hạn';

  @override
  String get searchRegex => 'Biểu thức chính quy';

  @override
  String get searchRegexError =>
      'Biểu thức không hợp lệ hoặc tìm kiếm đã hết thời gian chờ.';

  @override
  String get searchRegexSubmit => 'Gửi truy vấn tìm kiếm để chạy biểu thức.';

  @override
  String get autofillSaveTitle => 'Lưu thông tin đăng nhập';

  @override
  String get autofillSaveDescription =>
      'Kiểm tra thông tin bên dưới rồi tạo mục mới.';

  @override
  String get autofillSaveTarget => 'Trang web hoặc ứng dụng';

  @override
  String get autofillSaveUser => 'Tên người dùng';

  @override
  String get autofillSaveDatabase => 'Cơ sở dữ liệu';

  @override
  String get autofillSavePassword => 'Mật khẩu';

  @override
  String get autofillSaveConfirm => 'Tạo mục';

  @override
  String get autofillSaveRetry =>
      'Để thử lại, hãy đóng màn hình này rồi gửi lại thông tin đăng nhập.';

  @override
  String get groupAddTitle => 'Thêm';

  @override
  String get templatesInstall => 'Thêm mẫu mặc định';

  @override
  String get templatesInstallHint =>
      'Tạo nhóm Mẫu với các ví dụ làm sẵn cho thẻ, Wi-Fi và giấy tờ tùy thân.';

  @override
  String get templateShowAllFields => 'Hiện tất cả các trường';

  @override
  String get templatesInstallConfirm =>
      'Thêm các mẫu mặc định còn thiếu vào cơ sở dữ liệu?';

  @override
  String get templatesInstallSuccess => 'Các mẫu mặc định đã sẵn sàng.';

  @override
  String get templateGroup => 'Mẫu';

  @override
  String get templateIdCard => 'Thẻ căn cước';

  @override
  String get templateWlan => 'Mạng LAN không dây';

  @override
  String get templateNote => 'Ghi chú bảo mật';

  @override
  String get templateCreditCard => 'Thẻ tín dụng';

  @override
  String get templateMembership => 'Thông tin hội viên';

  @override
  String get templateNumber => 'Số';

  @override
  String get templateName => 'Tên';

  @override
  String get templatePlace => 'Nơi cấp';

  @override
  String get templateIssueDate => 'Ngày cấp';

  @override
  String get templateHolder => 'Chủ thẻ';

  @override
  String get entryTemplateEmpty => 'Mục mới';

  @override
  String get entryMoreTemplates => 'Thêm mẫu...';

  @override
  String get settingsExpireTan => 'Đánh dấu mục TAN hết hạn khi mở';

  @override
  String get settingsExpireTanHint =>
      'Đánh dấu TAN là đã dùng khi mở thông tin chi tiết.';

  @override
  String get entryEditTotpScan => 'Quét mã QR';

  @override
  String get entryEditTotpScanError =>
      'Không thể dùng camera. Hãy kiểm tra quyền rồi thử lại.';

  @override
  String get entryColor => 'Màu';

  @override
  String get entryColorNone => 'Không màu';

  @override
  String entryColorIndicator(String color) {
    return 'Màu: $color';
  }

  @override
  String get entryColorRed => 'Đỏ';

  @override
  String get entryColorOrange => 'Cam';

  @override
  String get entryColorYellow => 'Vàng';

  @override
  String get entryColorGreen => 'Xanh lá';

  @override
  String get entryColorTeal => 'Xanh mòng két';

  @override
  String get entryColorBlue => 'Xanh dương';

  @override
  String get entryColorPurple => 'Tím';

  @override
  String get entryColorPink => 'Hồng';

  @override
  String get entryColorBrown => 'Nâu';

  @override
  String get entryColorGray => 'Xám';

  @override
  String get settingsLockInBackground => 'Khóa khi chạy nền';

  @override
  String get settingsLockInBackgroundHint =>
      'Khóa cơ sở dữ liệu khi chuyển sang ứng dụng khác, trừ các màn hình hệ thống do ứng dụng này mở.';

  @override
  String get generatorSaveAsEntry => 'Lưu thành mục mới';

  @override
  String get generatorChooseGroup => 'Chọn nhóm đích';

  @override
  String get checkAllGood => 'Không phát hiện vấn đề';

  @override
  String get checkImprove => 'Có thể cải thiện';

  @override
  String get checkAttention => 'Cần chú ý';

  @override
  String get checkEmpty => 'Không có mật khẩu để phân tích';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã phân tích $count mật khẩu.',
    );
    return '$_temp0 Việc kiểm tra chỉ diễn ra trong bộ nhớ trên thiết bị.';
  }

  @override
  String get checkDuplicates => 'Trùng lặp';

  @override
  String get checkWeak => 'Mật khẩu yếu';

  @override
  String get checkOtherProtected => 'Các trường được bảo vệ khác';

  @override
  String checkExclusions(String references) {
    return 'Loại trừ các mục trong thùng rác, mẫu, trường trống, TOTP và tham chiếu $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Dùng chung trong $count mục';
  }

  @override
  String get checkVeryWeak => 'Rất yếu';

  @override
  String get checkWeakLevel => 'Yếu';

  @override
  String get checkTooShort => 'Quá ngắn';

  @override
  String get checkDigitsOnly => 'Chỉ có chữ số';

  @override
  String get checkLowVariety => 'Ít đa dạng hoặc có lặp lại';

  @override
  String get checkCommonPattern => 'Mẫu hoặc từ thông dụng';

  @override
  String get checkLimitedComplexity => 'Độ phức tạp thấp';

  @override
  String get checkProtectedExplanation =>
      'Các dịch vụ thường quy định độ dài hoặc định dạng số cho PIN, CVV và mã phụ. Chỉ cập nhật khi dịch vụ cho phép dùng giá trị dài hơn hoặc riêng biệt.';

  @override
  String get checkReused => 'Giá trị dùng lại';

  @override
  String get changeKeyCurrentPassword => 'Mật khẩu chính hiện tại';

  @override
  String get changeKeyCurrentRequired => 'Nhập mật khẩu hiện tại.';

  @override
  String get changeKeyWrongCurrentPassword => 'Mật khẩu hiện tại không đúng.';

  @override
  String get autofillNoFillableFields =>
      'Mục này chưa có giá trị cho các trường mà ứng dụng hoặc trang web yêu cầu. Hãy thêm tên người dùng hoặc mật khẩu rồi thử lại.';

  @override
  String get dialogSaveUnencryptedTitle => 'Lưu không mã hóa';

  @override
  String get dialogRestoreVersionTitle => 'Khôi phục phiên bản';

  @override
  String get dialogDeleteVersionTitle => 'Xóa phiên bản';

  @override
  String get dialogDiscardBody =>
      'Nếu thoát mà không lưu, các thay đổi sẽ bị mất.';

  @override
  String get dialogGroupBody => 'Chọn tên và biểu tượng cho nhóm.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Chọn cơ sở dữ liệu cần liên kết rồi nhập mật khẩu của cơ sở dữ liệu đó.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Nhập thông tin đăng nhập để kết nối với máy chủ.';

  @override
  String get dialogProfileBody => 'Đặt tên để lưu các tùy chọn này.';

  @override
  String get dialogFill => 'Điền';

  @override
  String get dialogAdd => 'Thêm';

  @override
  String get iconImportTooLarge =>
      'Ảnh gốc vượt quá giới hạn 15 MB. Hãy chọn tệp nhỏ hơn.';

  @override
  String get iconImportUnsupported =>
      'Không thể giải mã tệp này thành ảnh raster. Hãy chọn PNG, JPEG hoặc WebP.';

  @override
  String get iconImportReadError =>
      'Không thể đọc tệp. Tệp có thể không còn khả dụng hoặc nhà cung cấp đã từ chối truy cập. Hãy chọn lại.';

  @override
  String get iconImportOutputError =>
      'Không thể tạo biểu tượng PNG (96 × 96, tối đa 1 MB). Hãy thử ảnh khác.';

  @override
  String get iconCropTitle => 'Cắt biểu tượng';

  @override
  String get iconCropBody =>
      'Di chuyển và thu phóng ảnh để căn vào khung biểu tượng vuông.';

  @override
  String get iconCropConfirm => 'Dùng phần đã cắt';

  @override
  String get iconCropZoomIn => 'Phóng to';

  @override
  String get iconCropZoomOut => 'Thu nhỏ';

  @override
  String get generatorCombined => 'Kết hợp';

  @override
  String get generatorSuffix => 'Hậu tố ngẫu nhiên';

  @override
  String get generatorAdvanced => 'Tùy chọn nâng cao';

  @override
  String get generatorStrengthLow => 'Entropy thấp';

  @override
  String get generatorStrengthMedium => 'Entropy trung bình';

  @override
  String get generatorStrengthHigh => 'Entropy cao';

  @override
  String get generatorProfileSimple => '12 ký tự: chữ cái và chữ số';

  @override
  String get generatorProfileSpecial => '12 ký tự gồm ký hiệu và dấu ngoặc';

  @override
  String get generatorProfileLong => '64 ký tự từ tất cả các nhóm';

  @override
  String get generatorProfileWords => '7 từ viết thường từ danh sách EFF';

  @override
  String get generatorProfileCombined => '5 từ viết hoa chữ đầu + 2 ký tự';

  @override
  String get generatorRequiredCharacters => 'Ký tự bắt buộc';

  @override
  String get generatorRequiredCharactersHint =>
      'Mỗi ký tự riêng biệt đều được đưa vào, kể cả ký tự dễ nhầm.';

  @override
  String get generatorCustomSeparator => 'Dấu phân cách tùy chỉnh';

  @override
  String get recycleBinEmpty => 'Dọn sạch thùng rác';

  @override
  String get recycleBinEmptyDescription =>
      'Tất cả các mục và nhóm con trong thùng rác sẽ bị xóa vĩnh viễn. Không thể hoàn tác thao tác này.';

  @override
  String get recycleBinEmptyConfirm => 'Dọn sạch';

  @override
  String get errorSaveRecovery =>
      'Tệp gốc có thể chưa hoàn chỉnh hoặc bị hỏng. Hãy xuất bản sao được mã hóa đã xác minh trước khi đóng. Trên Android, bản sao khôi phục riêng tư được giữ lại cho đến khi xác minh lần lưu.';
}
