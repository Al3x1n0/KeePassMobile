// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get templatesEmpty => 'テンプレートがありません。＋で作成するか、設定で既定のテンプレートを追加してください。';

  @override
  String get generateKeyFile => 'キーファイルを生成';

  @override
  String get errorCreateKeyFile => 'キーファイルを保存して検証できませんでした。';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => 'システム設定に従う';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'ホーム';

  @override
  String get navigationGenerate => '生成';

  @override
  String get navigationCheck => '点検';

  @override
  String get demoDatabaseSubtitle => 'サンプルデータベース · パスワード：demo1234';

  @override
  String get demoDatabasePassword => 'サンプルのパスワード：demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'サンプルデータベースを削除';

  @override
  String get demoDatabaseRemoveMessage => 'サンプルデータベースを削除しますか？ 削除すると復元できません。';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '「最近使ったファイルを記憶」をオフにするとサンプルデータベースも削除され、復元できません。続けますか？';

  @override
  String get demoDatabaseRemoveConfirm => '確認';

  @override
  String get fileSelectTitle => 'データベースを開く';

  @override
  String get fileSelectOpenMenu => 'データベースの操作';

  @override
  String get fileSelectOpenFile => 'ファイルを開く';

  @override
  String get fileSelectNewDatabase => '新規作成';

  @override
  String get fileSelectRecentFiles => '最近使ったファイル';

  @override
  String get fileSelectNoRecent =>
      '最近使ったファイルはありません。KeePass データベース（.kdbx）を開いてください。';

  @override
  String get fileSelectRemove => '履歴から削除';

  @override
  String get remoteOpenTitle => 'サーバーから開く';

  @override
  String get remoteServerType => 'サーバーの種類';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'アドレス';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'ユーザー名';

  @override
  String get remotePassword => 'パスワード';

  @override
  String get remoteRemember => '認証情報を記憶';

  @override
  String get remoteRememberHint => '端末の安全な領域に保存します。保存しない場合は、ファイルを開くたびに入力が必要です。';

  @override
  String get remoteConnect => '接続';

  @override
  String get remoteUp => '親フォルダー';

  @override
  String get remoteEmptyFolder => '空のフォルダー';

  @override
  String get remoteCancel => 'キャンセル';

  @override
  String get remoteSignIn => 'サインイン';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server にサインイン';
  }

  @override
  String get remoteCredentialsFailed => 'サーバーがユーザー名またはパスワードを受け付けませんでした。';

  @override
  String get remoteCertificateTitle => '認識できない証明書';

  @override
  String remoteCertificateBody(String server) {
    return '$server の証明書をシステムが認識できません。以下の SHA-256 指紋が自分のサーバーのものと一致する場合にのみ承認してください。';
  }

  @override
  String get remoteCertificateAccept => '承認';

  @override
  String get errorRemoteAuth => 'サーバーがユーザー名またはパスワードを受け付けませんでした。';

  @override
  String get errorRemoteUnreachable => 'サーバーに接続できません。接続とアドレスを確認してください。';

  @override
  String get errorRemoteNotFound => 'サーバー上にファイルまたはフォルダーが見つかりません。';

  @override
  String errorRemoteServer(int status) {
    return 'サーバーからエラー（$status）が返されました。';
  }

  @override
  String get errorRemoteInsecure => '暗号化した接続が必要です。https:// のアドレスを使用してください。';

  @override
  String get errorRemoteCanceled => 'サーバーへのアクセスをキャンセルしました。';

  @override
  String get errorRemoteAddress => '無効なアドレスです。';

  @override
  String get unlockPassword => 'マスターパスワード';

  @override
  String get unlockShowPassword => 'パスワードを表示';

  @override
  String get unlockHidePassword => 'パスワードを隠す';

  @override
  String get unlockKeyFile => 'キーファイル';

  @override
  String get unlockNoKeyFile => 'キーファイルなし';

  @override
  String get unlockChooseKeyFile => 'キーファイルを選択';

  @override
  String get unlockRemoveKeyFile => 'キーファイルを外す';

  @override
  String get unlockButton => 'ロック解除';

  @override
  String get unlockInProgress => 'ロック解除中…';

  @override
  String get errorInvalidCredentials => 'パスワードまたはキーファイルが違います。';

  @override
  String get errorFileCorrupted => 'ファイルが破損しているか、KeePass データベースではありません。';

  @override
  String get errorUnsupported => 'このデータベース形式またはアルゴリズムには対応していません。';

  @override
  String get errorFileTooLarge => 'ファイルが上限の 128 MiB を超えています。';

  @override
  String get errorDatabasePayloadTooLarge => '展開後のデータベースがサイズ上限を超えています。';

  @override
  String get errorDatabaseKdfTooCostly => '鍵導出の設定が、対応するメモリ量または計算量の上限を超えています。';

  @override
  String get errorKeyFileUnavailable => 'キーファイルを読み込めません。選択し直してください。';

  @override
  String get errorFileUnavailable => 'データベースを読み込めません。ファイルを開き直してください。';

  @override
  String get errorGeneric => 'データベースを開けませんでした。';

  @override
  String get groupLock => 'データベースをロック';

  @override
  String get groupEmpty => 'このグループは空です。';

  @override
  String get entryUntitled => '（タイトルなし）';

  @override
  String get cancel => 'キャンセル';

  @override
  String get saving => '保存中…';

  @override
  String get searchTitle => '検索';

  @override
  String get searchHint => 'エントリーを検索';

  @override
  String get searchClear => '検索をクリア';

  @override
  String get searchNoResults => 'エントリーが見つかりません。';

  @override
  String get favoritesTitle => 'お気に入り';

  @override
  String get recentPasswordsTitle => '最近使ったパスワード';

  @override
  String get settingsRecentPasswordsHint =>
      'フィールドやワンタイムパスワードをコピーしたエントリーをホームに表示します。';

  @override
  String get settingsRecentPasswordLimit => '最近使ったパスワードの件数';

  @override
  String get favoritesEmpty => 'お気に入りのエントリーはありません。';

  @override
  String get entryFavoriteAdd => 'お気に入りに追加';

  @override
  String get entryFavoriteRemove => 'お気に入りから削除';

  @override
  String get groupAddEntry => 'エントリーまたはグループを追加';

  @override
  String get entryTitle => 'タイトル';

  @override
  String get entryUserName => 'ユーザー名';

  @override
  String get entryPassword => 'パスワード';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL を上書き';

  @override
  String get entryNotes => 'メモ';

  @override
  String entryCopy(String field) {
    return '$fieldをコピー';
  }

  @override
  String get entryShow => '表示';

  @override
  String get entryHide => '隠す';

  @override
  String get entryHiddenValue => '非表示の値';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'コピーしました。$seconds 秒後にクリップボードを消去します。',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => '編集';

  @override
  String get entryDelete => '削除';

  @override
  String itemsSelected(int count) {
    return '$count 件選択中';
  }

  @override
  String get itemsSelectAll => 'すべて選択';

  @override
  String get itemsSelectAllShort => '全選択';

  @override
  String get itemsDeleteRecycle => '選択した項目とその内容をごみ箱に移動しますか？';

  @override
  String get itemsDeletePermanent => '選択した項目とその内容を完全に削除しますか？ この操作は元に戻せません。';

  @override
  String get entryDeleteConfirmRecycle => 'このエントリーを削除しますか？ ごみ箱に移動します。';

  @override
  String get entryDeleteConfirmPermanent => 'このエントリーを完全に削除しますか？ この操作は元に戻せません。';

  @override
  String get entryEditTitleNew => '新規エントリー';

  @override
  String get entryEditTitle => 'エントリーを編集';

  @override
  String get entryEditSave => '保存';

  @override
  String get entryEditAddField => 'フィールドを追加';

  @override
  String get entryEditFieldName => 'フィールド名';

  @override
  String get entryEditFieldValue => '値';

  @override
  String get entryEditFieldProtected => '保護あり';

  @override
  String get entryEditRemoveField => 'フィールドを削除';

  @override
  String get entryEditFieldNameRequired => '名前を入力してください';

  @override
  String get entryEditFieldNameDuplicate => 'この名前は使用中です';

  @override
  String get entryEditFieldNameReserved => 'この名前は標準フィールド用に予約されています';

  @override
  String get entryEditDiscardTitle => '変更を破棄しますか？';

  @override
  String get entryEditDiscard => '破棄';

  @override
  String get entryEditKeepEditing => '編集を続ける';

  @override
  String get errorSaveUnavailable => 'ファイルにアクセスできなくなったため、変更を保存できませんでした。';

  @override
  String get errorSaveFailed => '保存に失敗しました。変更は保存されていません。';

  @override
  String get errorSaveBusy => '別の保存処理が進行中です。';

  @override
  String get errorSaveLocked => 'データベースがロックされました。';

  @override
  String get entryEditGenerate => 'パスワードを生成';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get entryTotpInvalid => 'TOTP の設定が正しくありません。';

  @override
  String get generatorTitle => 'パスワード生成';

  @override
  String get generatorUse => '使用';

  @override
  String get generatorRegenerate => '再生成';

  @override
  String generatorEntropy(int bits) {
    return 'エントロピー：$bits ビット';
  }

  @override
  String get generatorInvalid => '文字の種類を 1 つ以上選ぶか、単語数を指定してください。';

  @override
  String get generatorNoValue => '新しいパスワードを生成';

  @override
  String get generatorProfile => 'プロファイル';

  @override
  String get generatorProfileCustom => 'カスタム';

  @override
  String get generatorCharacters => '文字';

  @override
  String get generatorLength => '長さ';

  @override
  String get generatorUpperCase => '大文字 (A-Z)';

  @override
  String get generatorLowerCase => '小文字 (a-z)';

  @override
  String get generatorDigits => '数字 (0-9)';

  @override
  String get generatorMinus => 'ハイフン (-)';

  @override
  String get generatorUnderline => 'アンダースコア (_)';

  @override
  String get generatorSpace => '空白';

  @override
  String get generatorSpecials => '記号';

  @override
  String get generatorSpecialsExtended => '拡張記号';

  @override
  String generatorBrackets(String chars) {
    return '括弧（$chars）';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return '似た文字を除外（$chars）';
  }

  @override
  String get generatorAtLeastOne => '各グループから 1 文字以上';

  @override
  String get generatorPassphrase => 'パスフレーズ';

  @override
  String get generatorWordCount => '単語数';

  @override
  String get generatorSeparator => '区切り文字';

  @override
  String get generatorCaseLower => '小文字';

  @override
  String get generatorCaseUpper => '大文字';

  @override
  String get generatorCasePascal => '先頭を大文字';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsDatabase => 'データベース';

  @override
  String get settingsSecurity => 'セキュリティ';

  @override
  String get settingsDisplay => '外観';

  @override
  String get settingsFiles => 'ファイル';

  @override
  String get settingsSourceCode => 'ソースコード';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsAbout => 'アプリ情報';

  @override
  String get settingsAppVersion => 'アプリのバージョン';

  @override
  String get settingsClipboardTimeout => 'クリップボードを消去するまでの時間';

  @override
  String get settingsLockTimeout => '操作がないときにロックするまでの時間';

  @override
  String get settingsLockNever => 'しない';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => '画面消灯時にロック';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS では、パスコードが設定されている場合にのみ、端末のロックと同時にデータベースをロックします。';

  @override
  String get settingsSecureScreen => '画面保護';

  @override
  String get screenProtectionWarning =>
      '画面保護を適用できませんでした。続けると、スクリーンショットや画面収録にデータベースの内容が映る可能性があります。';

  @override
  String get screenProtectionContinue => 'リスクを承知で続ける';

  @override
  String get settingsSecureScreenHint =>
      'スクリーンショットと画面収録を防ぎ、最近使ったアプリのプレビューを隠します。';

  @override
  String get settingsOpenNotification => 'データベース使用中の通知';

  @override
  String get settingsOpenNotificationHint =>
      'データベースを開いている間、「ロック」操作ができる通知を表示します。';

  @override
  String get settingsAutofill => '自動入力';

  @override
  String get settingsAutofillOn => '自動入力サービスは KeePassMobile です';

  @override
  String get settingsAutofillOff => 'タップしてシステム設定で KeePassMobile を選んでください';

  @override
  String get autofillChooseDatabase => 'データベースを選択';

  @override
  String get autofillNoRecentFiles =>
      '最近使ったデータベースはありません。先に KeePassMobile でデータベースを開いてください。';

  @override
  String get autofillClose => '閉じる';

  @override
  String get autofillPickTitle => 'エントリーを選択';

  @override
  String autofillFor(String target) {
    return '入力先：$target';
  }

  @override
  String get autofillMatches => 'このアプリまたはサイトのエントリー';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app 内の $domain';
  }

  @override
  String get autofillApproximateTitle => '入力先を確認';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '「$entry」は関連ドメインまたは検索語にのみ一致しました。認証情報を $target に入力しますか？';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '「$entry」は $app に関連付けられています。認証情報を入力する前に、端末にあるこのアプリが意図したものか確認してください。';
  }

  @override
  String get autofillFillAndRememberApp => '記憶する';

  @override
  String get autofillSaveAndRememberApp => 'エントリーを作成してアプリを記憶';

  @override
  String get autofillRememberAppSignature =>
      '「記憶する」を選ぶと、今すぐ入力し、今後の自動入力のためにこの端末にアプリの署名証明書を保存します。';

  @override
  String get autofillNoMatches => '該当するエントリーがありません。下でデータベースを検索してください。';

  @override
  String get autofillSearchAll => 'データベースを検索';

  @override
  String get autofillSearchHint => '検索';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app はサイト $domain を表示していると申告しています。別のアプリが同じサイトを名乗って認証情報を取得するおそれがあります。信頼できるアプリでのみ、このサイトのエントリーを使用してください。';
  }

  @override
  String get autofillUseDomainOnce => '今回だけサイトを使用';

  @override
  String get autofillUseDomainAlways => 'このアプリでは常にサイトを使用';

  @override
  String get autofillRememberTitle => 'エントリーを記憶しますか？';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '「$entry」で入力し、$target との関連付けを記憶します。エントリーに $field フィールドを追加し、データベースを保存します。';
  }

  @override
  String get autofillFillOnly => '今回のみ';

  @override
  String get autofillFillAndRemember => '記憶する';

  @override
  String get openNotificationChannel => '使用中のデータベース';

  @override
  String get openNotificationText => 'データベースを開いています';

  @override
  String get openNotificationLock => 'ロック';

  @override
  String get settingsMaskPassword => 'パスワードを隠す';

  @override
  String get settingsMaskTotp => 'TOTP コードを隠す';

  @override
  String get settingsShowGroupNameInSearch => '検索結果にグループ名を表示';

  @override
  String get settingsShowGroupInEntry => 'エントリーの詳細にグループを表示';

  @override
  String get settingsListTextSize => '一覧の文字サイズ';

  @override
  String get settingsSizeSmall => '小';

  @override
  String get settingsSizeMedium => '中';

  @override
  String get settingsSizeLarge => '大';

  @override
  String get entryGroup => 'グループ';

  @override
  String get entryCreated => '作成日時';

  @override
  String get entryModified => '最終更新日時';

  @override
  String get settingsShowUserName => '一覧にユーザー名を表示';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsThemeSystem => 'システム設定に従う';

  @override
  String get settingsThemeLight => 'ライト';

  @override
  String get settingsThemeDark => 'ダーク';

  @override
  String get settingsRememberRecentFiles => '最近使ったファイルを記憶';

  @override
  String get settingsRememberKeyFile => 'キーファイルを記憶';

  @override
  String get createDatabaseTitle => '新しいデータベース';

  @override
  String get createDatabaseConfirm => 'パスワードを確認';

  @override
  String get createDatabaseButton => 'データベースを作成';

  @override
  String get createDatabaseInProgress => '作成中…';

  @override
  String get createDatabaseKeyRequired => 'パスワードを入力するか、キーファイルを選んでください。';

  @override
  String get createDatabaseMismatch => 'パスワードが一致しません。';

  @override
  String get createDatabaseInfo =>
      'KDBX 4、AES-256、Argon2id（64 MiB）を使用します。次に保存先を選んでください。';

  @override
  String get errorCreateFailed => 'データベースを作成できませんでした。ファイルは開かれていません。';

  @override
  String get groupMore => 'その他の操作';

  @override
  String get groupSort => '並べ替え';

  @override
  String get groupSortAscending => '名前：昇順';

  @override
  String get groupSortDescending => '名前：降順';

  @override
  String get groupSortDatabase => 'データベースの順序';

  @override
  String get groupSortModification => '更新日時：新しい順';

  @override
  String get groupSortCreation => '作成日時：古い順';

  @override
  String get dbSettingsTitle => 'データベースの設定';

  @override
  String get dbSettingsTemplatesGroup => 'エントリーテンプレートのグループ';

  @override
  String get dbSettingsTemplatesNone => 'なし';

  @override
  String get dbSettingsName => 'データベース名';

  @override
  String get dbSettingsRootGroupName => 'ルートグループ名';

  @override
  String get dbSettingsDefaultUserName => '既定のユーザー名';

  @override
  String get dbSettingsRecycleBin => 'ごみ箱';

  @override
  String get dbSettingsHistoryMaxItems => 'エントリーごとに保持する履歴の件数';

  @override
  String get dbSettingsHistoryMaxSize => 'エントリーごとの履歴サイズ上限（MiB）';

  @override
  String get dbSettingsEmptyUnlimited => '空欄の場合は無制限';

  @override
  String dbSettingsEncryption(int version) {
    return '暗号化（KDBX $version）';
  }

  @override
  String get dbSettingsCipher => '暗号方式';

  @override
  String get dbSettingsKdf => '鍵導出';

  @override
  String get dbSettingsRounds => '変換ラウンド数';

  @override
  String get dbSettingsMemory => 'メモリ（MiB）';

  @override
  String get dbSettingsIterations => '反復回数';

  @override
  String get dbSettingsParallelism => '並列度（スレッド数）';

  @override
  String get dbSettingsMeasure => '開くまでの時間を計測';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'この端末では開くまでに約 $seconds 秒かかります。';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min から $max の値を入力してください。';
  }

  @override
  String get dbSettingsSaved => 'データベースの設定を保存しました。';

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
  String get changeKeyTitle => 'マスターキーを変更';

  @override
  String get changeKeyNewPassword => '新しいマスターパスワード';

  @override
  String get changeKeyButton => 'キーを変更';

  @override
  String get changeKeyInProgress => 'キーを変更中…';

  @override
  String get changeKeyInfo => '変更後は新しいキーでのみデータベースを開けます。';

  @override
  String get changeKeyDone => 'マスターキーを変更しました。';

  @override
  String get exportTitle => 'コピーをエクスポート';

  @override
  String exportDone(String name) {
    return '暗号化したコピーを書き出しました：$name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP を設定';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      'サービスが提供する otpauth:// アドレス（通常は QR コードの横に表示）を貼り付けてください。エントリーの TOTP 設定が置き換わります。';

  @override
  String get entryEditTotpInvalid => 'otpauth:// URI が無効です。';

  @override
  String get entryEditTotpApply => '適用';

  @override
  String get generatorSaveProfile => 'プロファイルとして保存';

  @override
  String get generatorRemoveProfile => 'プロファイルを削除';

  @override
  String get generatorProfileName => 'プロファイル名';

  @override
  String get generatorProfileReserved => 'この名前は組み込みプロファイルで使用されています。';

  @override
  String get fileSelectNotPersistent =>
      'このファイルにアクセスできるのはアプリを開いている間だけです。次回は再度選択してください。';

  @override
  String get deviceBlockedTitle => '安全でない端末';

  @override
  String get deviceBlockedBody =>
      'root 化や脱獄をした端末、または安全でない設定の端末では KeePassMobile を使用できません。データベース保護のため、アプリはロックされたままになります。';

  @override
  String get entryIcon => 'アイコン';

  @override
  String get entryEditChooseIcon => 'アイコンを選択';

  @override
  String entryEditIconNumber(int number) {
    return 'アイコン $number';
  }

  @override
  String get entryExpires => '有効期限あり';

  @override
  String entryExpiresOn(String date) {
    return '有効期限：$date';
  }

  @override
  String entryExpiredOn(String date) {
    return '$date に期限切れ';
  }

  @override
  String get entryEditExpiryDate => '有効期限';

  @override
  String get entryTags => 'タグ';

  @override
  String get entryEditTagsHint => 'コンマまたはセミコロンで区切ります';

  @override
  String get entryHistory => '履歴';

  @override
  String entryHistoryVersion(String date) {
    return '$date のバージョン';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version（読み取り専用）';
  }

  @override
  String get entryHistoryRestore => '復元';

  @override
  String get entryHistoryDelete => 'バージョンを削除';

  @override
  String get entryHistoryRestoreConfirm => 'このバージョンを復元しますか？ 現在のバージョンは履歴に残ります。';

  @override
  String get entryHistoryDeleteConfirm => 'このバージョンを履歴から削除しますか？ この操作は元に戻せません。';

  @override
  String get entryHistoryUndated => '日付のないバージョン';

  @override
  String get close => '閉じる';

  @override
  String get entryAttachments => '添付ファイル';

  @override
  String get entryEditAttachmentAdd => '添付ファイルを追加';

  @override
  String get entryEditAttachmentRemove => '添付ファイルを削除';

  @override
  String get entryEditAttachmentUnreadable => '選択したファイルを読み込めませんでした。';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'ファイルがサイズ上限（$size）を超えています。';
  }

  @override
  String get entryEditAttachmentExistsTitle => '同名の添付ファイルがあります';

  @override
  String entryEditAttachmentExists(String name) {
    return 'このエントリーには「$name」という添付ファイルがあります。置き換えますか？ それとも両方残しますか？';
  }

  @override
  String get entryEditAttachmentReplace => '置き換える';

  @override
  String get entryEditAttachmentRename => '両方残す';

  @override
  String get entryAttachmentNoPreview => 'この種類のファイルはプレビューできません。';

  @override
  String entryAttachmentSave(String name) {
    return '$name を保存';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '「$name」はデータベースの暗号化の対象外となり、暗号化せずに保存されます。ファイルにアクセスできる人なら誰でも読めます。続けますか？';
  }

  @override
  String get entryAttachmentSaveConfirm => '保存';

  @override
  String entryAttachmentSaved(String name) {
    return '添付ファイルを保存しました：$name';
  }

  @override
  String get entryAttachmentSaveFailed => '添付ファイルを保存できませんでした。';

  @override
  String get entryUrlOpen => 'ブラウザーで開く';

  @override
  String get entryUrlNotSupported => '開けるのは http または https のアドレスのみです。';

  @override
  String get entryUrlNoApp => 'このアドレスを開けるアプリがありません。';

  @override
  String get unlockBiometric => '生体認証でロック解除';

  @override
  String get biometricPromptTitle => 'データベースのロックを解除';

  @override
  String get biometricPromptCancel => 'パスワードを使用';

  @override
  String get biometricEnableTitle => '生体認証でのロック解除を有効化';

  @override
  String get biometricUpdateTitle => '生体認証でのロック解除を更新';

  @override
  String get errorBiometricUnavailable =>
      '生体認証を利用できません。端末に指紋または顔を登録し、画面ロックを設定してください。';

  @override
  String get errorBiometricFailed => '生体認証でのロック解除に失敗しました。パスワードを使用してください。';

  @override
  String get errorBiometricInvalidated =>
      '端末の生体認証情報が変更されたため、生体認証でのロック解除をオフにしました。パスワードでロックを解除し、データベースの設定で再度有効にしてください。';

  @override
  String get errorBiometricStale =>
      '別の場所でデータベースが変更されたか、キーが変わりました。パスワードでロックを解除すると、生体認証の設定が更新されます。';

  @override
  String get dbSettingsBiometric => '生体認証でロック解除';

  @override
  String get dbSettingsBiometricInfo =>
      '指紋または顔でこのデータベースを開けます。端末に保存するのは導出鍵のみで、生体認証で保護されます。';

  @override
  String get dbSettingsKdfLocked =>
      '生体認証でのロック解除が有効な間は鍵導出の設定が固定されます。変更するには、生体認証でのロック解除をオフにしてデータベースをロックし、パスワードで開き直してください。';

  @override
  String get errorSaveKdfLocked =>
      'このセッションでは鍵導出の設定を変更できません。パスワードでデータベースを開いてください。';

  @override
  String get changeKeyDoneBiometricOff =>
      'マスターキーを変更し、生体認証でのロック解除をオフにしました。データベースの設定で再度有効にできます。';

  @override
  String get biometricOfferTitle => '生体認証でロック解除';

  @override
  String get biometricOfferBody =>
      '指紋または顔でこのデータベースを開きますか？ 導出鍵はこの端末に保存され、生体認証で保護されます。「今後表示しない」を選ぶと、このデータベースでは再度確認しません。「設定 → データベースの設定」から有効にできます。';

  @override
  String get biometricOfferEnable => '有効にする';

  @override
  String get biometricOfferNever => '今後表示しない';

  @override
  String get biometricOfferEnabled => '生体認証でのロック解除を有効にしました。';

  @override
  String get externalChangeTitle => '別の場所でファイルが変更されました';

  @override
  String externalChangeBody(String name) {
    return '「$name」を開いた後、別のアプリまたは端末で変更されました。「同期」は両方のバージョンを統合します。「上書き」は現在のバージョンに置き換えるため、ほかで行った変更は失われます。';
  }

  @override
  String get externalChangeSynchronize => '同期';

  @override
  String get externalChangeOverwrite => '上書き';

  @override
  String get externalChangeCancel => 'キャンセル';

  @override
  String get errorSaveExternalCanceled =>
      '別の場所でファイルが変更されたため保存をキャンセルしました。変更は保存されていません。';

  @override
  String get errorSyncKeyMismatch =>
      '別の場所で変更されたファイルのマスターキーが異なるため同期できません。書き込みは行っていません。';

  @override
  String get errorSyncNeedsPassword =>
      'パスワードがないため同期できません。データベースをロックし、マスターパスワードで開き直してください。書き込みは行っていません。';

  @override
  String get errorSyncDifferentDatabase =>
      'ファイルが別のデータベースに置き換わったため同期できません。書き込みは行っていません。';

  @override
  String get syncNow => '今すぐ同期';

  @override
  String get syncInProgress => '同期中…';

  @override
  String get syncUnchanged => 'ファイルに変更がないため、同期の必要はありません。';

  @override
  String get syncDone => '別の場所での変更をデータベースに同期しました。';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'SSH 秘密鍵を使用';

  @override
  String get sshPrivateKey => 'OpenSSH 秘密鍵';

  @override
  String get sshChooseKey => '秘密鍵ファイルを選択';

  @override
  String get sshPassphrase => '秘密鍵のパスフレーズ';

  @override
  String get sshHostTitle => 'SSH サーバーを確認';

  @override
  String sshHostBody(String server) {
    return '$server への初回接続です。承認する前に、この指紋をサーバー管理者から提示されたものと照合してください。';
  }

  @override
  String get errorSshHostChanged =>
      'サーバーの SSH キーが変わったため接続をブロックしました。サーバーの身元を管理者に確認してください。';

  @override
  String get errorSshKey => '秘密鍵が無効か、パスフレーズが違います。';

  @override
  String get errorSftp => 'SFTP 操作に失敗しました。権限と、サーバーが名前変更に対応しているかを確認してください。';

  @override
  String get errorRemoteConflict =>
      '保存中にサーバーのファイルが変更されました。サーバーには書き込んでいません。同期してから再試行してください。';

  @override
  String get settingsRemoteCache => 'リモートデータベースのローカルキャッシュ';

  @override
  String get settingsRemoteCacheHint =>
      '暗号化した KDBX のコピーをバックアップの対象外として保存します。オフにしてもアップロード待ちの変更は削除されません。';

  @override
  String get settingsRemoteCacheClear => '同期済みのローカルコピーを削除';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'アップロード待ちの変更は保持されます。ローカルコピーを再作成するにはサーバーへの接続が必要です。';

  @override
  String get settingsRemoteCacheClearDone => '同期済みのコピーを消去しました。';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      '一部のコピーを検証できなかったか、消去中に変更されました。';

  @override
  String get cacheOffline => 'オフラインのため、暗号化したローカルコピーを使用しています。';

  @override
  String get cachePending => '変更をこの端末に保存しました。サーバーへのアップロードを待っています。';

  @override
  String get cacheUnavailable => 'ローカルキャッシュを利用できません。オフラインで使えるコピーがない可能性があります。';

  @override
  String get cacheChanged =>
      '別のセッションでローカルコピーが変更されました。データベースを開き直してから同期してください。コピーは上書きされていません。';

  @override
  String get unlockFromCache => 'サーバーに接続せずにローカルコピーを開く';

  @override
  String get cacheSyncFailed => '同期に失敗しました。ローカルコピーは保持されています。';

  @override
  String get unlockChooseAgain => 'ファイルを選び直す';

  @override
  String get groupCreate => '新規グループ';

  @override
  String get groupEdit => 'グループを編集';

  @override
  String get iconImport => '画像を読み込む';

  @override
  String get iconCustom => 'カスタムアイコン';

  @override
  String get databasesClose => 'データベースを閉じる';

  @override
  String get databasesMove => '別のデータベースに移動';

  @override
  String get databasesMoveIncomplete => 'コピーは保存しましたが、元の項目を削除できませんでした。';

  @override
  String get databasesCopy => '別のデータベースにコピー';

  @override
  String get linkedDatabaseFailure =>
      'リンクされたデータベースを開けません。サーバー上にある場合は、先に手動で開いて認証情報を保存してください。';

  @override
  String get linkedDatabaseAdd => 'リンクするデータベースを追加';

  @override
  String get linkedDatabaseAddHint =>
      '開いている別のデータベースをリンクし、このデータベースと一緒に自動でロックを解除します。';

  @override
  String get linkedDatabasePassword => 'リンク先のパスワード（このデータベースに保存）';

  @override
  String get linkedDatabaseDeviceWarning =>
      'このリンクには端末固有のルールが含まれます。許可すると、この端末でリンクが有効になります。';

  @override
  String get linkedDatabaseTitle => 'リンク先のデータベースを開きますか？';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database へのアクセスを許可しますか？ キーファイル：$keyFile。このリンクに対する許可を記憶します。';
  }

  @override
  String get linkedDatabaseAllow => '許可';

  @override
  String get databasesTitle => '開いているデータベース';

  @override
  String get databasesOpenAnother => '別のデータベースを開く';

  @override
  String get searchGoToGroup => 'グループに移動';

  @override
  String get groupName => 'グループ名';

  @override
  String get groupNameRequired => 'グループ名を入力してください。';

  @override
  String get groupDelete => 'グループを削除';

  @override
  String get groupDeleteToBin => 'このグループとその内容をすべてごみ箱に移動しますか？';

  @override
  String get groupDeletePermanent => 'このグループとその内容をすべて完全に削除しますか？ この操作は元に戻せません。';

  @override
  String get itemMoveTitle => '移動';

  @override
  String get itemNoDestination => '移動先に指定できるグループがありません。';

  @override
  String get itemRestore => '復元';

  @override
  String get itemDuplicate => '複製';

  @override
  String get itemDuplicateSuffix => 'コピー';

  @override
  String get errorItemOperation => 'この項目または移動先のグループではこの操作は許可されていません。';

  @override
  String get errorFieldReference => 'フィールド参照を解決できません。';

  @override
  String get searchOptions => '検索オプション';

  @override
  String get searchFieldTitle => 'タイトル';

  @override
  String get searchFieldUserName => 'ユーザー名';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'パスワード';

  @override
  String get searchFieldNotes => 'メモ';

  @override
  String get searchFieldOther => 'その他のフィールド';

  @override
  String get searchFieldTags => 'タグ';

  @override
  String get searchFieldGroup => 'グループ名';

  @override
  String get searchCaseSensitive => '大文字と小文字を区別';

  @override
  String get searchExcludeExpired => '期限切れのエントリーを除外';

  @override
  String get searchRegex => '正規表現';

  @override
  String get searchRegexError => '式が無効か、検索がタイムアウトしました。';

  @override
  String get searchRegexSubmit => '検索を実行すると式が適用されます。';

  @override
  String get autofillSaveTitle => '認証情報を保存';

  @override
  String get autofillSaveDescription => '内容を確認して新しいエントリーを作成してください。';

  @override
  String get autofillSaveTarget => 'ウェブサイトまたはアプリ';

  @override
  String get autofillSaveUser => 'ユーザー名';

  @override
  String get autofillSaveDatabase => 'データベース';

  @override
  String get autofillSavePassword => 'パスワード';

  @override
  String get autofillSaveConfirm => 'エントリーを作成';

  @override
  String get autofillSaveRetry => 'この画面を閉じ、再度ログイン操作を行ってください。';

  @override
  String get groupAddTitle => '追加';

  @override
  String get templatesInstall => '既定のテンプレートを追加';

  @override
  String get templatesInstallHint =>
      'カード、Wi-Fi、身分証などのサンプルが入った「テンプレート」グループを作成します。';

  @override
  String get templateShowAllFields => 'すべてのフィールドを表示';

  @override
  String get templatesInstallConfirm => '不足している既定のテンプレートをデータベースに追加しますか？';

  @override
  String get templatesInstallSuccess => '既定のテンプレートを使用できます。';

  @override
  String get templateGroup => 'テンプレート';

  @override
  String get templateIdCard => '身分証';

  @override
  String get templateWlan => '無線 LAN';

  @override
  String get templateNote => 'セキュアノート';

  @override
  String get templateCreditCard => 'クレジットカード';

  @override
  String get templateMembership => '会員情報';

  @override
  String get templateNumber => '番号';

  @override
  String get templateName => '名前';

  @override
  String get templatePlace => '発行場所';

  @override
  String get templateIssueDate => '発行日';

  @override
  String get templateHolder => '名義人';

  @override
  String get entryTemplateEmpty => '新規エントリー';

  @override
  String get entryMoreTemplates => 'その他のテンプレート...';

  @override
  String get settingsExpireTan => '開いた TAN エントリーを期限切れにする';

  @override
  String get settingsExpireTanHint => 'TAN の詳細を開くと使用済みとして記録します。';

  @override
  String get entryEditTotpScan => 'QR コードをスキャン';

  @override
  String get entryEditTotpScanError => 'カメラを使用できません。権限を確認してから再試行してください。';

  @override
  String get entryColor => '色';

  @override
  String get entryColorNone => 'なし';

  @override
  String entryColorIndicator(String color) {
    return '色：$color';
  }

  @override
  String get entryColorRed => '赤';

  @override
  String get entryColorOrange => 'オレンジ';

  @override
  String get entryColorYellow => '黄';

  @override
  String get entryColorGreen => '緑';

  @override
  String get entryColorTeal => '青緑';

  @override
  String get entryColorBlue => '青';

  @override
  String get entryColorPurple => '紫';

  @override
  String get entryColorPink => 'ピンク';

  @override
  String get entryColorBrown => '茶';

  @override
  String get entryColorGray => 'グレー';

  @override
  String get settingsLockInBackground => 'バックグラウンドでロック';

  @override
  String get settingsLockInBackgroundHint =>
      '別のアプリに切り替えるとデータベースをロックします。このアプリから開いたシステム画面は対象外です。';

  @override
  String get generatorSaveAsEntry => '新しいエントリーとして保存';

  @override
  String get generatorChooseGroup => '保存先グループを選択';

  @override
  String get checkAllGood => '問題は見つかりませんでした';

  @override
  String get checkImprove => '改善の余地があります';

  @override
  String get checkAttention => '確認が必要です';

  @override
  String get checkEmpty => '分析するパスワードがありません';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'パスワード $count 件を分析しました。',
    );
    return '$_temp0点検は端末のメモリ内でのみ行います。';
  }

  @override
  String get checkDuplicates => '重複';

  @override
  String get checkWeak => '弱いパスワード';

  @override
  String get checkOtherProtected => 'その他の保護フィールド';

  @override
  String checkExclusions(String references) {
    return '対象外：ごみ箱内のエントリー、テンプレート、空のフィールド、TOTP、参照 $references。';
  }

  @override
  String checkSharedCount(int count) {
    return '$count 件のエントリーで共通';
  }

  @override
  String get checkVeryWeak => '非常に弱い';

  @override
  String get checkWeakLevel => '弱い';

  @override
  String get checkTooShort => '短すぎる';

  @override
  String get checkDigitsOnly => '数字のみ';

  @override
  String get checkLowVariety => '文字の種類が少ない、または繰り返しがある';

  @override
  String get checkCommonPattern => 'よくあるパターンまたは単語';

  @override
  String get checkLimitedComplexity => '複雑さが不十分';

  @override
  String get checkProtectedExplanation =>
      'PIN、CVV、補助コードは、サービス側で桁数や数字形式が指定されていることがあります。より長い値や個別の値を設定できる場合のみ変更してください。';

  @override
  String get checkReused => '使い回している値';

  @override
  String get changeKeyCurrentPassword => '現在のマスターパスワード';

  @override
  String get changeKeyCurrentRequired => '現在のパスワードを入力してください。';

  @override
  String get changeKeyWrongCurrentPassword => '現在のパスワードが違います。';

  @override
  String get autofillNoFillableFields =>
      'このエントリーには、アプリまたはサイトが求めるフィールドの値がありません。ユーザー名またはパスワードを追加してから再試行してください。';

  @override
  String get dialogSaveUnencryptedTitle => '暗号化せずに保存';

  @override
  String get dialogRestoreVersionTitle => 'バージョンを復元';

  @override
  String get dialogDeleteVersionTitle => 'バージョンを削除';

  @override
  String get dialogDiscardBody => '保存せずに終了すると変更が失われます。';

  @override
  String get dialogGroupBody => 'グループの名前とアイコンを指定してください。';

  @override
  String get dialogLinkedDatabaseBody => 'リンクするデータベースを選択し、そのパスワードを入力してください。';

  @override
  String get dialogRemoteCredentialsBody => 'サーバーに接続するための認証情報を入力してください。';

  @override
  String get dialogProfileBody => 'この設定を保存する名前を指定してください。';

  @override
  String get dialogFill => '入力';

  @override
  String get dialogAdd => '追加';

  @override
  String get iconImportTooLarge => '元の画像が上限の 15 MB を超えています。小さいファイルを選んでください。';

  @override
  String get iconImportUnsupported =>
      'このファイルをラスター画像として読み込めません。PNG、JPEG、WebP のいずれかを選んでください。';

  @override
  String get iconImportReadError =>
      'ファイルを読み込めません。使用できないか、提供元がアクセスを拒否した可能性があります。選び直してください。';

  @override
  String get iconImportOutputError =>
      'アイコン用 PNG（96 × 96、最大 1 MB）を作成できません。別の画像を試してください。';

  @override
  String get iconCropTitle => 'アイコンを切り抜く';

  @override
  String get iconCropBody => '画像を移動・拡大縮小して、正方形の枠に収めてください。';

  @override
  String get iconCropConfirm => '切り抜きを使用';

  @override
  String get iconCropZoomIn => '拡大';

  @override
  String get iconCropZoomOut => '縮小';

  @override
  String get generatorCombined => '組み合わせ';

  @override
  String get generatorSuffix => 'ランダムな接尾辞';

  @override
  String get generatorAdvanced => '詳細オプション';

  @override
  String get generatorStrengthLow => 'エントロピー：低';

  @override
  String get generatorStrengthMedium => 'エントロピー：中';

  @override
  String get generatorStrengthHigh => 'エントロピー：高';

  @override
  String get generatorProfileSimple => '英字と数字 12 文字';

  @override
  String get generatorProfileSpecial => '記号と括弧を含む 12 文字';

  @override
  String get generatorProfileLong => '全グループから 64 文字';

  @override
  String get generatorProfileWords => 'EFF の単語 7 語（小文字）';

  @override
  String get generatorProfileCombined => '先頭を大文字にした 5 語＋2 文字';

  @override
  String get generatorRequiredCharacters => '必須文字';

  @override
  String get generatorRequiredCharactersHint => '指定した文字は、似た文字でも種類ごとに必ず含めます。';

  @override
  String get generatorCustomSeparator => '任意の区切り文字';

  @override
  String get recycleBinEmpty => 'ごみ箱を空にする';

  @override
  String get recycleBinEmptyDescription =>
      'ごみ箱内のすべてのエントリーとサブグループを完全に削除します。この操作は元に戻せません。';

  @override
  String get recycleBinEmptyConfirm => '空にする';

  @override
  String get errorSaveRecovery =>
      '元のファイルが不完全または破損している可能性があります。閉じる前に、検証済みの暗号化されたコピーを今すぐエクスポートしてください。Androidでは、保存が検証されるまで非公開の復元用コピーが保持されます。';
}
