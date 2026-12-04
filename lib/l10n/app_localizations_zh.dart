// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get templatesEmpty => '暂无模板。点击 + 新建模板，或在设置中添加默认模板。';

  @override
  String get generateKeyFile => '生成密钥文件';

  @override
  String get errorCreateKeyFile => '无法保存并验证密钥文件。';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsLanguageSystem => '跟随系统';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => '首页';

  @override
  String get navigationGenerate => '生成';

  @override
  String get navigationCheck => '检查';

  @override
  String get demoDatabaseSubtitle => '演示数据库 · 密码：demo1234';

  @override
  String get demoDatabasePassword => '演示密码：demo1234';

  @override
  String get demoDatabaseRemoveTitle => '移除演示数据库';

  @override
  String get demoDatabaseRemoveMessage => '要移除演示数据库吗？移除后无法恢复。';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '关闭“记住最近使用的文件”也会移除演示数据库，且无法恢复。要继续吗？';

  @override
  String get demoDatabaseRemoveConfirm => '确认';

  @override
  String get fileSelectTitle => '打开数据库';

  @override
  String get fileSelectOpenMenu => '数据库操作';

  @override
  String get fileSelectOpenFile => '打开文件';

  @override
  String get fileSelectNewDatabase => '新建数据库';

  @override
  String get fileSelectRecentFiles => '最近使用的文件';

  @override
  String get fileSelectNoRecent => '暂无最近使用的文件。打开 KeePass 数据库（.kdbx）即可开始。';

  @override
  String get fileSelectRemove => '从最近使用的文件中移除';

  @override
  String get remoteOpenTitle => '从服务器打开';

  @override
  String get remoteServerType => '服务器类型';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => '地址';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => '用户名';

  @override
  String get remotePassword => '密码';

  @override
  String get remoteRemember => '记住登录凭据';

  @override
  String get remoteRememberHint => '凭据存放在设备的安全存储区。若不记住，每次打开文件时都需重新输入。';

  @override
  String get remoteConnect => '连接';

  @override
  String get remoteUp => '上级文件夹';

  @override
  String get remoteEmptyFolder => '空文件夹';

  @override
  String get remoteCancel => '取消';

  @override
  String get remoteSignIn => '登录';

  @override
  String remoteCredentialsTitle(String server) {
    return '登录到 $server';
  }

  @override
  String get remoteCredentialsFailed => '服务器拒绝了用户名或密码。';

  @override
  String get remoteCertificateTitle => '无法识别的证书';

  @override
  String remoteCertificateBody(String server) {
    return '系统无法识别 $server 的证书。请核对以下 SHA-256 指纹，只有与服务器的指纹一致时才接受：';
  }

  @override
  String get remoteCertificateAccept => '接受';

  @override
  String get errorRemoteAuth => '服务器拒绝了用户名或密码。';

  @override
  String get errorRemoteUnreachable => '无法连接服务器。请检查网络连接和地址。';

  @override
  String get errorRemoteNotFound => '服务器上找不到该文件或文件夹。';

  @override
  String errorRemoteServer(int status) {
    return '服务器返回错误（$status）。';
  }

  @override
  String get errorRemoteInsecure => '请使用 https:// 地址，连接必须加密。';

  @override
  String get errorRemoteCanceled => '已取消访问服务器。';

  @override
  String get errorRemoteAddress => '地址无效。';

  @override
  String get unlockPassword => '主密码';

  @override
  String get unlockShowPassword => '显示密码';

  @override
  String get unlockHidePassword => '隐藏密码';

  @override
  String get unlockKeyFile => '密钥文件';

  @override
  String get unlockNoKeyFile => '无密钥文件';

  @override
  String get unlockChooseKeyFile => '选择密钥文件';

  @override
  String get unlockRemoveKeyFile => '移除密钥文件';

  @override
  String get unlockButton => '解锁';

  @override
  String get unlockInProgress => '正在解锁…';

  @override
  String get errorInvalidCredentials => '密码或密钥文件不正确。';

  @override
  String get errorFileCorrupted => '文件已损坏或不是 KeePass 数据库。';

  @override
  String get errorUnsupported => '不支持此数据库格式或算法。';

  @override
  String get errorFileTooLarge => '文件超过 128 MiB 的大小限制。';

  @override
  String get errorDatabasePayloadTooLarge => '数据库解压后超过大小限制。';

  @override
  String get errorDatabaseKdfTooCostly => '密钥派生设置超出支持的内存或计算量限制。';

  @override
  String get errorKeyFileUnavailable => '无法读取密钥文件。请重新选择。';

  @override
  String get errorFileUnavailable => '无法读取数据库。请重新打开文件。';

  @override
  String get errorGeneric => '无法打开数据库。';

  @override
  String get groupLock => '锁定数据库';

  @override
  String get groupEmpty => '此群组为空。';

  @override
  String get entryUntitled => '（无标题）';

  @override
  String get cancel => '取消';

  @override
  String get saving => '正在保存…';

  @override
  String get searchTitle => '搜索';

  @override
  String get searchHint => '搜索条目';

  @override
  String get searchClear => '清除搜索';

  @override
  String get searchNoResults => '未找到条目。';

  @override
  String get favoritesTitle => '收藏夹';

  @override
  String get recentPasswordsTitle => '最近使用的密码';

  @override
  String get settingsRecentPasswordsHint => '复制条目的字段或一次性验证码后，在首页显示该条目。';

  @override
  String get settingsRecentPasswordLimit => '最近密码显示数量';

  @override
  String get favoritesEmpty => '暂无收藏的条目。';

  @override
  String get entryFavoriteAdd => '添加到收藏夹';

  @override
  String get entryFavoriteRemove => '从收藏夹中移除';

  @override
  String get groupAddEntry => '添加条目或群组';

  @override
  String get entryTitle => '标题';

  @override
  String get entryUserName => '用户名';

  @override
  String get entryPassword => '密码';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => '覆盖 URL';

  @override
  String get entryNotes => '备注';

  @override
  String entryCopy(String field) {
    return '复制$field';
  }

  @override
  String get entryShow => '显示';

  @override
  String get entryHide => '隐藏';

  @override
  String get entryHiddenValue => '已隐藏的值';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '已复制。剪贴板将在 $seconds 秒后清空。',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => '编辑';

  @override
  String get entryDelete => '删除';

  @override
  String itemsSelected(int count) {
    return '已选择 $count 项';
  }

  @override
  String get itemsSelectAll => '全选';

  @override
  String get itemsSelectAllShort => '全选';

  @override
  String get itemsDeleteRecycle => '要将选中的项目及其内容移至回收站吗？';

  @override
  String get itemsDeletePermanent => '要永久删除选中的项目及其内容吗？此操作无法撤销。';

  @override
  String get entryDeleteConfirmRecycle => '要删除此条目吗？条目将移至回收站。';

  @override
  String get entryDeleteConfirmPermanent => '要永久删除此条目吗？此操作无法撤销。';

  @override
  String get entryEditTitleNew => '新建条目';

  @override
  String get entryEditTitle => '编辑条目';

  @override
  String get entryEditSave => '保存';

  @override
  String get entryEditAddField => '添加字段';

  @override
  String get entryEditFieldName => '字段名称';

  @override
  String get entryEditFieldValue => '值';

  @override
  String get entryEditFieldProtected => '受保护';

  @override
  String get entryEditRemoveField => '移除字段';

  @override
  String get entryEditFieldNameRequired => '请输入名称';

  @override
  String get entryEditFieldNameDuplicate => '该名称已被使用';

  @override
  String get entryEditFieldNameReserved => '此名称为标准字段保留';

  @override
  String get entryEditDiscardTitle => '要放弃更改吗？';

  @override
  String get entryEditDiscard => '放弃';

  @override
  String get entryEditKeepEditing => '继续编辑';

  @override
  String get errorSaveUnavailable => '无法保存：文件已无法访问。更改尚未保存。';

  @override
  String get errorSaveFailed => '保存失败。更改尚未保存。';

  @override
  String get errorSaveBusy => '正在保存，请稍候。';

  @override
  String get errorSaveLocked => '数据库已锁定。';

  @override
  String get entryEditGenerate => '生成密码';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get entryTotpInvalid => 'TOTP 设置无效。';

  @override
  String get generatorTitle => '密码生成器';

  @override
  String get generatorUse => '使用';

  @override
  String get generatorRegenerate => '重新生成';

  @override
  String generatorEntropy(int bits) {
    return '熵值：$bits 位';
  }

  @override
  String get generatorInvalid => '请选择至少一种字符类型，或指定单词数。';

  @override
  String get generatorNoValue => '生成新密码';

  @override
  String get generatorProfile => '配置方案';

  @override
  String get generatorProfileCustom => '自定义';

  @override
  String get generatorCharacters => '字符';

  @override
  String get generatorLength => '长度';

  @override
  String get generatorUpperCase => '大写字母 (A-Z)';

  @override
  String get generatorLowerCase => '小写字母 (a-z)';

  @override
  String get generatorDigits => '数字 (0-9)';

  @override
  String get generatorMinus => '减号 (-)';

  @override
  String get generatorUnderline => '下划线 (_)';

  @override
  String get generatorSpace => '空格';

  @override
  String get generatorSpecials => '特殊符号';

  @override
  String get generatorSpecialsExtended => '扩展符号';

  @override
  String generatorBrackets(String chars) {
    return '括号（$chars）';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return '排除易混淆字符（$chars）';
  }

  @override
  String get generatorAtLeastOne => '每组至少一个字符';

  @override
  String get generatorPassphrase => '密码短语';

  @override
  String get generatorWordCount => '单词数';

  @override
  String get generatorSeparator => '分隔符';

  @override
  String get generatorCaseLower => '小写';

  @override
  String get generatorCaseUpper => '大写';

  @override
  String get generatorCasePascal => '首字母大写';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsDatabase => '数据库';

  @override
  String get settingsSecurity => '安全';

  @override
  String get settingsDisplay => '外观';

  @override
  String get settingsFiles => '文件';

  @override
  String get settingsSourceCode => '源代码';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => '隐私政策';

  @override
  String get settingsAbout => '关于';

  @override
  String get settingsAppVersion => '应用版本';

  @override
  String get settingsClipboardTimeout => '清空剪贴板的延时';

  @override
  String get settingsLockTimeout => '闲置后自动锁定';

  @override
  String get settingsLockNever => '从不';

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
      other: '$minutes 分钟',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => '熄屏时锁定';

  @override
  String get settingsLockOnScreenOffHint => '在 iOS 上，只有设置了锁屏密码，数据库才会随设备锁定。';

  @override
  String get settingsSecureScreen => '屏幕保护';

  @override
  String get screenProtectionWarning => '无法启用屏幕保护。继续操作可能会让数据库内容出现在截屏或录屏中。';

  @override
  String get screenProtectionContinue => '了解风险并继续';

  @override
  String get settingsSecureScreenHint => '禁止截屏和录屏，并隐藏最近使用的应用中的预览。';

  @override
  String get settingsOpenNotification => '数据库打开通知';

  @override
  String get settingsOpenNotificationHint => '数据库打开时，显示带有“锁定”操作的通知。';

  @override
  String get settingsAutofill => '自动填充';

  @override
  String get settingsAutofillOn => 'KeePassMobile 已设为自动填充服务';

  @override
  String get settingsAutofillOff => '点按以在系统设置中选择 KeePassMobile';

  @override
  String get autofillChooseDatabase => '选择数据库';

  @override
  String get autofillNoRecentFiles => '没有最近使用的数据库。请先在 KeePassMobile 中打开数据库。';

  @override
  String get autofillClose => '关闭';

  @override
  String get autofillPickTitle => '选择条目';

  @override
  String autofillFor(String target) {
    return '填入 $target';
  }

  @override
  String get autofillMatches => '此应用或网站的条目';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app 中的 $domain';
  }

  @override
  String get autofillApproximateTitle => '确认接收方';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry”仅匹配相关域名或搜索文本。要将其登录凭据填入 $target 吗？';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry”已关联 $app。填入凭据前，请确认你认识设备上安装的这个应用。';
  }

  @override
  String get autofillFillAndRememberApp => '记住';

  @override
  String get autofillSaveAndRememberApp => '创建条目并记住应用';

  @override
  String get autofillRememberAppSignature =>
      '选择“记住”将立即填入凭据，并在此设备上保存应用的签名证书，以供日后填充。';

  @override
  String get autofillNoMatches => '未找到匹配的条目。请在下方搜索数据库。';

  @override
  String get autofillSearchAll => '搜索数据库';

  @override
  String get autofillSearchHint => '搜索';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '应用 $app 声称其正在显示网站 $domain。其他应用也可能冒用此域名骗取网站凭据。仅在信任此应用时使用该网站的条目。';
  }

  @override
  String get autofillUseDomainOnce => '仅此次使用该网站';

  @override
  String get autofillUseDomainAlways => '始终在此应用中使用该网站';

  @override
  String get autofillRememberTitle => '记住此条目吗？';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '使用“$entry”填充并记住其与 $target 的关联。将向条目添加 $field 字段并保存数据库。';
  }

  @override
  String get autofillFillOnly => '仅此次';

  @override
  String get autofillFillAndRemember => '记住';

  @override
  String get openNotificationChannel => '打开的数据库';

  @override
  String get openNotificationText => '数据库已打开';

  @override
  String get openNotificationLock => '锁定';

  @override
  String get settingsMaskPassword => '隐藏密码';

  @override
  String get settingsMaskTotp => '隐藏 TOTP 验证码';

  @override
  String get settingsShowGroupNameInSearch => '在搜索结果中显示群组名称';

  @override
  String get settingsShowGroupInEntry => '在条目详情中显示群组';

  @override
  String get settingsListTextSize => '列表文字大小';

  @override
  String get settingsSizeSmall => '小';

  @override
  String get settingsSizeMedium => '中';

  @override
  String get settingsSizeLarge => '大';

  @override
  String get entryGroup => '群组';

  @override
  String get entryCreated => '创建时间';

  @override
  String get entryModified => '最后修改';

  @override
  String get settingsShowUserName => '在列表中显示用户名';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsThemeSystem => '跟随系统';

  @override
  String get settingsThemeLight => '浅色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsRememberRecentFiles => '记住最近使用的文件';

  @override
  String get settingsRememberKeyFile => '记住密钥文件';

  @override
  String get createDatabaseTitle => '新建数据库';

  @override
  String get createDatabaseConfirm => '确认密码';

  @override
  String get createDatabaseButton => '创建数据库';

  @override
  String get createDatabaseInProgress => '正在创建…';

  @override
  String get createDatabaseKeyRequired => '请输入密码或选择密钥文件。';

  @override
  String get createDatabaseMismatch => '两次输入的密码不一致。';

  @override
  String get createDatabaseInfo =>
      '数据库使用 KDBX 4、AES-256 和 Argon2id（64 MiB）。接下来请选择保存位置。';

  @override
  String get errorCreateFailed => '无法创建数据库。未打开任何文件。';

  @override
  String get groupMore => '更多操作';

  @override
  String get groupSort => '排序';

  @override
  String get groupSortAscending => '名称：升序';

  @override
  String get groupSortDescending => '名称：降序';

  @override
  String get groupSortDatabase => '数据库顺序';

  @override
  String get groupSortModification => '修改时间：从新到旧';

  @override
  String get groupSortCreation => '创建时间：从旧到新';

  @override
  String get dbSettingsTitle => '数据库设置';

  @override
  String get dbSettingsTemplatesGroup => '条目模板群组';

  @override
  String get dbSettingsTemplatesNone => '无';

  @override
  String get dbSettingsName => '数据库名称';

  @override
  String get dbSettingsRootGroupName => '根群组名称';

  @override
  String get dbSettingsDefaultUserName => '默认用户名';

  @override
  String get dbSettingsRecycleBin => '回收站';

  @override
  String get dbSettingsHistoryMaxItems => '每个条目保留的历史版本数';

  @override
  String get dbSettingsHistoryMaxSize => '单个条目历史记录的大小上限（MiB）';

  @override
  String get dbSettingsEmptyUnlimited => '留空表示不限制';

  @override
  String dbSettingsEncryption(int version) {
    return '加密（KDBX $version）';
  }

  @override
  String get dbSettingsCipher => '加密算法';

  @override
  String get dbSettingsKdf => '密钥派生';

  @override
  String get dbSettingsRounds => '变换轮数';

  @override
  String get dbSettingsMemory => '内存（MiB）';

  @override
  String get dbSettingsIterations => '迭代次数';

  @override
  String get dbSettingsParallelism => '并行度（线程数）';

  @override
  String get dbSettingsMeasure => '测量打开所需时间';

  @override
  String dbSettingsMeasured(String seconds) {
    return '在此设备上打开约需 $seconds 秒。';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '请输入 $min 到 $max 之间的值。';
  }

  @override
  String get dbSettingsSaved => '数据库设置已保存。';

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
  String get changeKeyTitle => '更改主密钥';

  @override
  String get changeKeyNewPassword => '新主密码';

  @override
  String get changeKeyButton => '更改密钥';

  @override
  String get changeKeyInProgress => '正在更改密钥…';

  @override
  String get changeKeyInfo => '更改后，只能使用新密钥打开数据库。';

  @override
  String get changeKeyDone => '主密钥已更改。';

  @override
  String get exportTitle => '导出副本';

  @override
  String exportDone(String name) {
    return '已导出加密副本：$name';
  }

  @override
  String get entryEditTotpSetup => '设置 TOTP';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      '粘贴服务提供的 otpauth:// 地址（通常在二维码旁边）。该地址将替换此条目的 TOTP 设置。';

  @override
  String get entryEditTotpInvalid => 'otpauth:// URI 无效。';

  @override
  String get entryEditTotpApply => '应用';

  @override
  String get generatorSaveProfile => '另存为配置方案';

  @override
  String get generatorRemoveProfile => '移除配置方案';

  @override
  String get generatorProfileName => '方案名称';

  @override
  String get generatorProfileReserved => '此名称已用于内置方案。';

  @override
  String get fileSelectNotPersistent => '此文件仅在应用打开期间可访问，下次使用时需重新选择。';

  @override
  String get deviceBlockedTitle => '设备不安全';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile 无法在已获取 root 权限、已越狱或配置不安全的设备上使用。为保护数据库，应用将保持锁定。';

  @override
  String get entryIcon => '图标';

  @override
  String get entryEditChooseIcon => '选择图标';

  @override
  String entryEditIconNumber(int number) {
    return '图标 $number';
  }

  @override
  String get entryExpires => '设定有效期';

  @override
  String entryExpiresOn(String date) {
    return '将于 $date 到期';
  }

  @override
  String entryExpiredOn(String date) {
    return '已于 $date 过期';
  }

  @override
  String get entryEditExpiryDate => '到期日期';

  @override
  String get entryTags => '标签';

  @override
  String get entryEditTagsHint => '用逗号或分号分隔';

  @override
  String get entryHistory => '历史记录';

  @override
  String entryHistoryVersion(String date) {
    return '$date 的版本';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version，只读。';
  }

  @override
  String get entryHistoryRestore => '恢复';

  @override
  String get entryHistoryDelete => '删除版本';

  @override
  String get entryHistoryRestoreConfirm => '要恢复此版本吗？当前版本将保留在历史记录中。';

  @override
  String get entryHistoryDeleteConfirm => '要从历史记录中删除此版本吗？此操作无法撤销。';

  @override
  String get entryHistoryUndated => '无日期的版本';

  @override
  String get close => '关闭';

  @override
  String get entryAttachments => '附件';

  @override
  String get entryEditAttachmentAdd => '添加附件';

  @override
  String get entryEditAttachmentRemove => '移除附件';

  @override
  String get entryEditAttachmentUnreadable => '无法读取所选文件。';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return '文件超过 $size 的大小上限。';
  }

  @override
  String get entryEditAttachmentExistsTitle => '附件已存在';

  @override
  String entryEditAttachmentExists(String name) {
    return '此条目已有名为“$name”的附件。替换它还是保留两者？';
  }

  @override
  String get entryEditAttachmentReplace => '替换';

  @override
  String get entryEditAttachmentRename => '保留两者';

  @override
  String get entryAttachmentNoPreview => '此文件类型不支持预览。';

  @override
  String entryAttachmentSave(String name) {
    return '保存 $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name”将以未加密形式保存，不受数据库加密保护。任何能访问此文件的人都能读取它。要继续吗？';
  }

  @override
  String get entryAttachmentSaveConfirm => '保存';

  @override
  String entryAttachmentSaved(String name) {
    return '附件已保存：$name';
  }

  @override
  String get entryAttachmentSaveFailed => '无法保存附件。';

  @override
  String get entryUrlOpen => '在浏览器中打开';

  @override
  String get entryUrlNotSupported => '只能打开 http 和 https 地址。';

  @override
  String get entryUrlNoApp => '没有应用可以打开此地址。';

  @override
  String get unlockBiometric => '使用生物识别解锁';

  @override
  String get biometricPromptTitle => '解锁数据库';

  @override
  String get biometricPromptCancel => '使用密码';

  @override
  String get biometricEnableTitle => '启用生物识别解锁';

  @override
  String get biometricUpdateTitle => '更新生物识别解锁';

  @override
  String get errorBiometricUnavailable => '无法使用生物识别。请在设备上录入指纹或面容，并设置屏幕锁。';

  @override
  String get errorBiometricFailed => '生物识别解锁失败。请使用密码。';

  @override
  String get errorBiometricInvalidated =>
      '设备的生物识别信息已更改，此解锁方式已关闭。请用密码解锁，然后在数据库设置中重新启用。';

  @override
  String get errorBiometricStale => '数据库在别处被修改，或密钥已更改。请使用密码解锁，以更新生物识别解锁信息。';

  @override
  String get dbSettingsBiometric => '生物识别解锁';

  @override
  String get dbSettingsBiometricInfo => '通过指纹或面容打开此数据库。设备上只保存派生密钥，并由生物识别保护。';

  @override
  String get dbSettingsKdfLocked =>
      '使用生物识别解锁时，密钥派生设置固定不变。如需修改，请关闭生物识别解锁，锁定数据库，再用密码重新打开。';

  @override
  String get errorSaveKdfLocked => '本次会话中无法更改密钥派生设置。请使用密码打开数据库。';

  @override
  String get changeKeyDoneBiometricOff => '主密钥已更改，生物识别解锁已关闭。可在数据库设置中重新启用。';

  @override
  String get biometricOfferTitle => '生物识别解锁';

  @override
  String get biometricOfferBody =>
      '使用指纹或面容打开此数据库吗？派生密钥将保存在此设备上，受生物识别保护。选择“从不”后，此数据库将不再提示。你也可以在“设置 → 数据库设置”中启用。';

  @override
  String get biometricOfferEnable => '启用';

  @override
  String get biometricOfferNever => '从不';

  @override
  String get biometricOfferEnabled => '已启用生物识别解锁。';

  @override
  String get externalChangeTitle => '文件在别处被修改';

  @override
  String externalChangeBody(String name) {
    return '“$name”打开后被其他应用或设备修改。“同步”会合并两个版本；“覆盖”会以当前版本替换文件，丢弃在别处所做的更改。';
  }

  @override
  String get externalChangeSynchronize => '同步';

  @override
  String get externalChangeOverwrite => '覆盖';

  @override
  String get externalChangeCancel => '取消';

  @override
  String get errorSaveExternalCanceled => '已取消保存：文件在别处被修改。你的更改尚未保存。';

  @override
  String get errorSyncKeyMismatch => '无法同步：在别处修改的文件使用不同的主密钥。未写入任何内容。';

  @override
  String get errorSyncNeedsPassword => '同步需要密码。请锁定数据库，再用主密码重新打开。未写入任何内容。';

  @override
  String get errorSyncDifferentDatabase => '无法同步：文件已被另一数据库替换。未写入任何内容。';

  @override
  String get syncNow => '立即同步';

  @override
  String get syncInProgress => '正在同步…';

  @override
  String get syncUnchanged => '文件未发生更改，无需同步。';

  @override
  String get syncDone => '已将别处的更改同步到数据库。';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => '使用 SSH 私钥';

  @override
  String get sshPrivateKey => 'OpenSSH 私钥';

  @override
  String get sshChooseKey => '选择私钥文件';

  @override
  String get sshPassphrase => '私钥密码短语';

  @override
  String get sshHostTitle => '验证 SSH 服务器';

  @override
  String sshHostBody(String server) {
    return '首次连接 $server。接受前，请将此指纹与服务器管理员提供的指纹进行比对。';
  }

  @override
  String get errorSshHostChanged => '服务器的 SSH 密钥已更改，连接已被阻止。请联系管理员核实服务器身份。';

  @override
  String get errorSshKey => '私钥无效或密码短语不正确。';

  @override
  String get errorSftp => 'SFTP 操作失败。请检查权限及服务器是否支持重命名。';

  @override
  String get errorRemoteConflict => '保存时服务器上的文件发生了更改。未向服务器写入任何内容。请同步后重试。';

  @override
  String get settingsRemoteCache => '远程数据库的本地缓存';

  @override
  String get settingsRemoteCacheHint =>
      '保留加密的 KDBX 副本，并将其排除在备份之外。关闭此选项不会删除等待上传的更改。';

  @override
  String get settingsRemoteCacheClear => '删除已同步的本地副本';

  @override
  String get settingsRemoteCacheClearConfirm => '等待上传的更改将被保留。重新创建本地副本时需要连接服务器。';

  @override
  String get settingsRemoteCacheClearDone => '已清理同步完成的副本。';

  @override
  String get settingsRemoteCacheClearIncomplete => '部分副本无法验证，或在清理期间发生了更改。';

  @override
  String get cacheOffline => '当前离线，正在使用加密的本地副本。';

  @override
  String get cachePending => '更改已保存在此设备上，等待上传至服务器。';

  @override
  String get cacheUnavailable => '本地缓存不可用。离线时可能没有副本可用。';

  @override
  String get cacheChanged => '本地副本已被另一会话修改。请重新打开数据库后再同步。未覆盖任何副本。';

  @override
  String get unlockFromCache => '不连接服务器，打开本地副本';

  @override
  String get cacheSyncFailed => '同步失败。本地副本已保留。';

  @override
  String get unlockChooseAgain => '重新选择文件';

  @override
  String get groupCreate => '新建群组';

  @override
  String get groupEdit => '编辑群组';

  @override
  String get iconImport => '导入图片';

  @override
  String get iconCustom => '自定义图标';

  @override
  String get databasesClose => '关闭数据库';

  @override
  String get databasesMove => '移至另一数据库';

  @override
  String get databasesMoveIncomplete => '副本已保存，但无法移除原件。';

  @override
  String get databasesCopy => '复制到另一数据库';

  @override
  String get linkedDatabaseFailure => '无法打开关联数据库。如果数据库位于服务器上，请先手动打开并保存凭据。';

  @override
  String get linkedDatabaseAdd => '添加关联数据库';

  @override
  String get linkedDatabaseAddHint => '关联另一个已打开的数据库，以后解锁此数据库时会一并解锁它。';

  @override
  String get linkedDatabasePassword => '关联数据库的密码（保存在此数据库中）';

  @override
  String get linkedDatabaseDeviceWarning => '此关联包含设备专用规则。允许后将在此设备上启用该关联。';

  @override
  String get linkedDatabaseTitle => '打开关联数据库吗？';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '允许访问 $database 吗？密钥文件：$keyFile。将记住对此关联的授权。';
  }

  @override
  String get linkedDatabaseAllow => '允许';

  @override
  String get databasesTitle => '已打开的数据库';

  @override
  String get databasesOpenAnother => '打开另一数据库';

  @override
  String get searchGoToGroup => '转到群组';

  @override
  String get groupName => '群组名称';

  @override
  String get groupNameRequired => '请输入群组名称。';

  @override
  String get groupDelete => '删除群组';

  @override
  String get groupDeleteToBin => '要将此群组及其全部内容移至回收站吗？';

  @override
  String get groupDeletePermanent => '要永久删除此群组及其全部内容吗？此操作无法撤销。';

  @override
  String get itemMoveTitle => '移动';

  @override
  String get itemNoDestination => '没有可用的目标群组。';

  @override
  String get itemRestore => '恢复';

  @override
  String get itemDuplicate => '创建副本';

  @override
  String get itemDuplicateSuffix => '副本';

  @override
  String get errorItemOperation => '此项目或目标群组不允许执行该操作。';

  @override
  String get errorFieldReference => '无法解析字段引用。';

  @override
  String get searchOptions => '搜索选项';

  @override
  String get searchFieldTitle => '标题';

  @override
  String get searchFieldUserName => '用户名';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => '密码';

  @override
  String get searchFieldNotes => '备注';

  @override
  String get searchFieldOther => '其他字段';

  @override
  String get searchFieldTags => '标签';

  @override
  String get searchFieldGroup => '群组名称';

  @override
  String get searchCaseSensitive => '区分大小写';

  @override
  String get searchExcludeExpired => '排除已过期条目';

  @override
  String get searchRegex => '正则表达式';

  @override
  String get searchRegexError => '表达式无效或搜索超时。';

  @override
  String get searchRegexSubmit => '提交搜索以运行表达式。';

  @override
  String get autofillSaveTitle => '保存登录凭据';

  @override
  String get autofillSaveDescription => '核对以下信息后创建新条目。';

  @override
  String get autofillSaveTarget => '网站或应用';

  @override
  String get autofillSaveUser => '用户名';

  @override
  String get autofillSaveDatabase => '数据库';

  @override
  String get autofillSavePassword => '密码';

  @override
  String get autofillSaveConfirm => '创建条目';

  @override
  String get autofillSaveRetry => '请关闭此页面并重新提交登录信息以重试。';

  @override
  String get groupAddTitle => '添加';

  @override
  String get templatesInstall => '添加默认模板';

  @override
  String get templatesInstallHint => '创建“模板”群组，其中包含银行卡、Wi-Fi 和身份证件等示例。';

  @override
  String get templateShowAllFields => '显示所有字段';

  @override
  String get templatesInstallConfirm => '要将缺少的默认模板添加到数据库吗？';

  @override
  String get templatesInstallSuccess => '默认模板已可使用。';

  @override
  String get templateGroup => '模板';

  @override
  String get templateIdCard => '身份证件';

  @override
  String get templateWlan => '无线局域网';

  @override
  String get templateNote => '安全笔记';

  @override
  String get templateCreditCard => '信用卡';

  @override
  String get templateMembership => '会员资格';

  @override
  String get templateNumber => '号码';

  @override
  String get templateName => '名称';

  @override
  String get templatePlace => '签发地点';

  @override
  String get templateIssueDate => '签发日期';

  @override
  String get templateHolder => '持卡人';

  @override
  String get entryTemplateEmpty => '新建条目';

  @override
  String get entryMoreTemplates => '更多模板...';

  @override
  String get settingsExpireTan => '打开 TAN 条目时将其设为过期';

  @override
  String get settingsExpireTanHint => '打开 TAN 详情时将其标为已使用。';

  @override
  String get entryEditTotpScan => '扫描二维码';

  @override
  String get entryEditTotpScanError => '摄像头不可用。请检查权限后重试。';

  @override
  String get entryColor => '颜色';

  @override
  String get entryColorNone => '无';

  @override
  String entryColorIndicator(String color) {
    return '颜色：$color';
  }

  @override
  String get entryColorRed => '红色';

  @override
  String get entryColorOrange => '橙色';

  @override
  String get entryColorYellow => '黄色';

  @override
  String get entryColorGreen => '绿色';

  @override
  String get entryColorTeal => '青绿色';

  @override
  String get entryColorBlue => '蓝色';

  @override
  String get entryColorPurple => '紫色';

  @override
  String get entryColorPink => '粉色';

  @override
  String get entryColorBrown => '棕色';

  @override
  String get entryColorGray => '灰色';

  @override
  String get settingsLockInBackground => '进入后台时锁定';

  @override
  String get settingsLockInBackgroundHint => '切换到其他应用时锁定数据库。由本应用打开的系统界面除外。';

  @override
  String get generatorSaveAsEntry => '另存为新条目';

  @override
  String get generatorChooseGroup => '选择目标群组';

  @override
  String get checkAllGood => '未发现问题';

  @override
  String get checkImprove => '有待改进';

  @override
  String get checkAttention => '需要关注';

  @override
  String get checkEmpty => '没有可分析的密码';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已分析 $count 个密码。',
    );
    return '$_temp0检查仅在本机内存中进行。';
  }

  @override
  String get checkDuplicates => '重复密码';

  @override
  String get checkWeak => '弱密码';

  @override
  String get checkOtherProtected => '其他受保护字段';

  @override
  String checkExclusions(String references) {
    return '已排除：回收站中的条目、模板、空字段、TOTP 和引用 $references。';
  }

  @override
  String checkSharedCount(int count) {
    return '$count 个条目共用';
  }

  @override
  String get checkVeryWeak => '很弱';

  @override
  String get checkWeakLevel => '弱';

  @override
  String get checkTooShort => '过短';

  @override
  String get checkDigitsOnly => '纯数字';

  @override
  String get checkLowVariety => '变化少或字符重复';

  @override
  String get checkCommonPattern => '常见模式或单词';

  @override
  String get checkLimitedComplexity => '复杂度低';

  @override
  String get checkProtectedExplanation =>
      '服务通常会对 PIN、CVV 和辅助验证码的长度或数字格式作出规定。仅在允许使用更长或不同的值时才更改它们。';

  @override
  String get checkReused => '重复使用的值';

  @override
  String get changeKeyCurrentPassword => '当前主密码';

  @override
  String get changeKeyCurrentRequired => '请输入当前密码。';

  @override
  String get changeKeyWrongCurrentPassword => '当前密码不正确。';

  @override
  String get autofillNoFillableFields => '此条目未包含应用或网站请求的字段值。请添加用户名或密码后重试。';

  @override
  String get dialogSaveUnencryptedTitle => '不加密保存';

  @override
  String get dialogRestoreVersionTitle => '恢复版本';

  @override
  String get dialogDeleteVersionTitle => '删除版本';

  @override
  String get dialogDiscardBody => '未保存就离开将丢失所做的更改。';

  @override
  String get dialogGroupBody => '请选择群组名称和图标。';

  @override
  String get dialogLinkedDatabaseBody => '请选择要关联的数据库并输入其密码。';

  @override
  String get dialogRemoteCredentialsBody => '请输入登录凭据以连接服务器。';

  @override
  String get dialogProfileBody => '选择名称以保存这些选项。';

  @override
  String get dialogFill => '填充';

  @override
  String get dialogAdd => '添加';

  @override
  String get iconImportTooLarge => '原图超过 15 MB 限制。请选择较小的文件。';

  @override
  String get iconImportUnsupported => '无法将此文件解码为位图。请选择 PNG、JPEG 或 WebP 图片。';

  @override
  String get iconImportReadError => '无法读取文件。文件可能不可用，或提供方拒绝了访问请求。请重新选择。';

  @override
  String get iconImportOutputError => '无法生成图标 PNG（96 × 96，最大 1 MB）。请尝试其他图片。';

  @override
  String get iconCropTitle => '裁剪图标';

  @override
  String get iconCropBody => '移动和缩放图片，将图标内容置于正方形框内。';

  @override
  String get iconCropConfirm => '使用裁剪结果';

  @override
  String get iconCropZoomIn => '放大';

  @override
  String get iconCropZoomOut => '缩小';

  @override
  String get generatorCombined => '组合';

  @override
  String get generatorSuffix => '随机后缀';

  @override
  String get generatorAdvanced => '高级选项';

  @override
  String get generatorStrengthLow => '低熵';

  @override
  String get generatorStrengthMedium => '中等熵';

  @override
  String get generatorStrengthHigh => '高熵';

  @override
  String get generatorProfileSimple => '12 个字符：字母和数字';

  @override
  String get generatorProfileSpecial => '12 个字符，含符号和括号';

  @override
  String get generatorProfileLong => '64 个字符，涵盖所有字符组';

  @override
  String get generatorProfileWords => '7 个小写 EFF 单词';

  @override
  String get generatorProfileCombined => '5 个首字母大写的单词 + 2 个字符';

  @override
  String get generatorRequiredCharacters => '必含字符';

  @override
  String get generatorRequiredCharactersHint => '每个不同的字符都会包含在内，即使它是易混淆字符。';

  @override
  String get generatorCustomSeparator => '自定义分隔符';

  @override
  String get recycleBinEmpty => '清空回收站';

  @override
  String get recycleBinEmptyDescription => '回收站中的所有条目和子群组都将被永久删除。此操作无法撤销。';

  @override
  String get recycleBinEmptyConfirm => '清空';

  @override
  String get errorSaveRecovery =>
      '原文件可能不完整或已损坏。关闭前请立即导出经过验证的加密副本。Android 会保留私有恢复副本，直到保存通过验证。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get templatesEmpty => '目前沒有範本。點選 + 新增範本，或在設定中新增預設範本。';

  @override
  String get generateKeyFile => '產生金鑰檔案';

  @override
  String get errorCreateKeyFile => '無法儲存並驗證金鑰檔案。';

  @override
  String get settingsLanguage => '語言';

  @override
  String get settingsLanguageSystem => '依系統設定';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => '首頁';

  @override
  String get navigationGenerate => '產生';

  @override
  String get navigationCheck => '檢查';

  @override
  String get demoDatabaseSubtitle => '示範資料庫 · 密碼：demo1234';

  @override
  String get demoDatabasePassword => '示範密碼：demo1234';

  @override
  String get demoDatabaseRemoveTitle => '移除示範資料庫';

  @override
  String get demoDatabaseRemoveMessage => '要移除示範資料庫嗎？移除後無法還原。';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '關閉「記住最近使用的檔案」也會移除示範資料庫，且無法還原。要繼續嗎？';

  @override
  String get demoDatabaseRemoveConfirm => '確認';

  @override
  String get fileSelectTitle => '開啟資料庫';

  @override
  String get fileSelectOpenMenu => '資料庫操作';

  @override
  String get fileSelectOpenFile => '開啟檔案';

  @override
  String get fileSelectNewDatabase => '新增資料庫';

  @override
  String get fileSelectRecentFiles => '最近使用的檔案';

  @override
  String get fileSelectNoRecent => '目前沒有最近使用的檔案。開啟 KeePass 資料庫（.kdbx）即可開始。';

  @override
  String get fileSelectRemove => '從最近使用的檔案中移除';

  @override
  String get remoteOpenTitle => '從伺服器開啟';

  @override
  String get remoteServerType => '伺服器類型';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => '位址';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => '使用者名稱';

  @override
  String get remotePassword => '密碼';

  @override
  String get remoteRemember => '記住登入資訊';

  @override
  String get remoteRememberHint => '登入資訊會儲存在裝置的安全儲存空間。若未儲存，每次開啟檔案時都需重新輸入。';

  @override
  String get remoteConnect => '連線';

  @override
  String get remoteUp => '上一層資料夾';

  @override
  String get remoteEmptyFolder => '空資料夾';

  @override
  String get remoteCancel => '取消';

  @override
  String get remoteSignIn => '登入';

  @override
  String remoteCredentialsTitle(String server) {
    return '登入 $server';
  }

  @override
  String get remoteCredentialsFailed => '伺服器拒絕了使用者名稱或密碼。';

  @override
  String get remoteCertificateTitle => '無法辨識的憑證';

  @override
  String remoteCertificateBody(String server) {
    return '系統無法辨識 $server 的憑證。請核對以下 SHA-256 指紋，只有與伺服器的指紋一致時才接受：';
  }

  @override
  String get remoteCertificateAccept => '接受';

  @override
  String get errorRemoteAuth => '伺服器拒絕了使用者名稱或密碼。';

  @override
  String get errorRemoteUnreachable => '無法連線伺服器。請檢查網路連線和位址。';

  @override
  String get errorRemoteNotFound => '伺服器上找不到該檔案或資料夾。';

  @override
  String errorRemoteServer(int status) {
    return '伺服器傳回錯誤（$status）。';
  }

  @override
  String get errorRemoteInsecure => '請使用 https:// 位址，連線必須加密。';

  @override
  String get errorRemoteCanceled => '已取消存取伺服器。';

  @override
  String get errorRemoteAddress => '位址無效。';

  @override
  String get unlockPassword => '主密碼';

  @override
  String get unlockShowPassword => '顯示密碼';

  @override
  String get unlockHidePassword => '隱藏密碼';

  @override
  String get unlockKeyFile => '金鑰檔案';

  @override
  String get unlockNoKeyFile => '無金鑰檔案';

  @override
  String get unlockChooseKeyFile => '選擇金鑰檔案';

  @override
  String get unlockRemoveKeyFile => '移除金鑰檔案';

  @override
  String get unlockButton => '解鎖';

  @override
  String get unlockInProgress => '正在解鎖…';

  @override
  String get errorInvalidCredentials => '密碼或金鑰檔案不正確。';

  @override
  String get errorFileCorrupted => '檔案已損壞或不是 KeePass 資料庫。';

  @override
  String get errorUnsupported => '不支援此資料庫格式或演算法。';

  @override
  String get errorFileTooLarge => '檔案超過 128 MiB 的大小限制。';

  @override
  String get errorDatabasePayloadTooLarge => '資料庫解壓縮後超過大小限制。';

  @override
  String get errorDatabaseKdfTooCostly => '金鑰衍生設定超出支援的記憶體或計算量限制。';

  @override
  String get errorKeyFileUnavailable => '無法讀取金鑰檔案。請重新選擇。';

  @override
  String get errorFileUnavailable => '無法讀取資料庫。請重新開啟檔案。';

  @override
  String get errorGeneric => '無法開啟資料庫。';

  @override
  String get groupLock => '鎖定資料庫';

  @override
  String get groupEmpty => '這個群組是空的。';

  @override
  String get entryUntitled => '（無標題）';

  @override
  String get cancel => '取消';

  @override
  String get saving => '正在儲存…';

  @override
  String get searchTitle => '搜尋';

  @override
  String get searchHint => '搜尋項目';

  @override
  String get searchClear => '清除搜尋';

  @override
  String get searchNoResults => '找不到項目。';

  @override
  String get favoritesTitle => '喜好項目';

  @override
  String get recentPasswordsTitle => '最近使用的密碼';

  @override
  String get settingsRecentPasswordsHint => '複製項目的欄位或一次性驗證碼後，在首頁顯示該項目。';

  @override
  String get settingsRecentPasswordLimit => '最近密碼顯示數量';

  @override
  String get favoritesEmpty => '目前沒有收藏的項目。';

  @override
  String get entryFavoriteAdd => '加入喜好項目';

  @override
  String get entryFavoriteRemove => '從喜好項目中移除';

  @override
  String get groupAddEntry => '新增項目或群組';

  @override
  String get entryTitle => '標題';

  @override
  String get entryUserName => '使用者名稱';

  @override
  String get entryPassword => '密碼';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => '覆寫 URL';

  @override
  String get entryNotes => '備註';

  @override
  String entryCopy(String field) {
    return '複製「$field」';
  }

  @override
  String get entryShow => '顯示';

  @override
  String get entryHide => '隱藏';

  @override
  String get entryHiddenValue => '已隱藏的值';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '已複製。剪貼簿將在 $seconds 秒後清空。',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => '編輯';

  @override
  String get entryDelete => '刪除';

  @override
  String itemsSelected(int count) {
    return '已選擇 $count 項';
  }

  @override
  String get itemsSelectAll => '全選';

  @override
  String get itemsSelectAllShort => '全選';

  @override
  String get itemsDeleteRecycle => '要將選取的項目及其內容移至資源回收筒嗎？';

  @override
  String get itemsDeletePermanent => '要永久刪除選取的項目及其內容嗎？此動作無法復原。';

  @override
  String get entryDeleteConfirmRecycle => '要刪除此項目嗎？項目將移至資源回收筒。';

  @override
  String get entryDeleteConfirmPermanent => '要永久刪除此項目嗎？此動作無法復原。';

  @override
  String get entryEditTitleNew => '新增項目';

  @override
  String get entryEditTitle => '編輯項目';

  @override
  String get entryEditSave => '儲存';

  @override
  String get entryEditAddField => '新增欄位';

  @override
  String get entryEditFieldName => '欄位名稱';

  @override
  String get entryEditFieldValue => '值';

  @override
  String get entryEditFieldProtected => '受保護';

  @override
  String get entryEditRemoveField => '移除欄位';

  @override
  String get entryEditFieldNameRequired => '請輸入名稱';

  @override
  String get entryEditFieldNameDuplicate => '該名稱已被使用';

  @override
  String get entryEditFieldNameReserved => '此名稱為標準欄位保留';

  @override
  String get entryEditDiscardTitle => '要放棄變更嗎？';

  @override
  String get entryEditDiscard => '放棄';

  @override
  String get entryEditKeepEditing => '繼續編輯';

  @override
  String get errorSaveUnavailable => '無法儲存：檔案已無法存取。變更尚未儲存。';

  @override
  String get errorSaveFailed => '儲存失敗。變更尚未儲存。';

  @override
  String get errorSaveBusy => '正在儲存，請稍候。';

  @override
  String get errorSaveLocked => '資料庫已鎖定。';

  @override
  String get entryEditGenerate => '產生密碼';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get entryTotpInvalid => 'TOTP 設定無效。';

  @override
  String get generatorTitle => '密碼產生器';

  @override
  String get generatorUse => '使用';

  @override
  String get generatorRegenerate => '重新產生';

  @override
  String generatorEntropy(int bits) {
    return '熵值：$bits 位元';
  }

  @override
  String get generatorInvalid => '請選擇至少一種字元類型，或指定單字數。';

  @override
  String get generatorNoValue => '產生新密碼';

  @override
  String get generatorProfile => '設定檔';

  @override
  String get generatorProfileCustom => '自訂';

  @override
  String get generatorCharacters => '字元';

  @override
  String get generatorLength => '長度';

  @override
  String get generatorUpperCase => '大寫字母 (A-Z)';

  @override
  String get generatorLowerCase => '小寫字母 (a-z)';

  @override
  String get generatorDigits => '數字 (0-9)';

  @override
  String get generatorMinus => '減號 (-)';

  @override
  String get generatorUnderline => '底線 (_)';

  @override
  String get generatorSpace => '空格';

  @override
  String get generatorSpecials => '特殊符號';

  @override
  String get generatorSpecialsExtended => '延伸符號';

  @override
  String generatorBrackets(String chars) {
    return '括號（$chars）';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return '排除外觀相似的字元（$chars）';
  }

  @override
  String get generatorAtLeastOne => '每組至少一個字元';

  @override
  String get generatorPassphrase => '通行片語';

  @override
  String get generatorWordCount => '單字數';

  @override
  String get generatorSeparator => '分隔符號';

  @override
  String get generatorCaseLower => '小寫';

  @override
  String get generatorCaseUpper => '大寫';

  @override
  String get generatorCasePascal => '字首大寫';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsDatabase => '資料庫';

  @override
  String get settingsSecurity => '安全';

  @override
  String get settingsDisplay => '外觀';

  @override
  String get settingsFiles => '檔案';

  @override
  String get settingsSourceCode => '原始碼';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => '隱私權政策';

  @override
  String get settingsAbout => '關於';

  @override
  String get settingsAppVersion => 'App 版本';

  @override
  String get settingsClipboardTimeout => '清除剪貼簿前的等候時間';

  @override
  String get settingsLockTimeout => '閒置後自動鎖定';

  @override
  String get settingsLockNever => '永不';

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
      other: '$minutes 分鐘',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => '螢幕關閉時鎖定';

  @override
  String get settingsLockOnScreenOffHint => '在 iOS 上，只有設定了鎖定密碼，資料庫才會隨裝置鎖定。';

  @override
  String get settingsSecureScreen => '螢幕保護';

  @override
  String get screenProtectionWarning => '無法啟用螢幕保護。繼續操作可能會讓資料庫內容出現在螢幕截圖或螢幕錄影中。';

  @override
  String get screenProtectionContinue => '瞭解風險並繼續';

  @override
  String get settingsSecureScreenHint => '防止螢幕截圖與錄影，並隱藏最近使用的 App 中的預覽。';

  @override
  String get settingsOpenNotification => '資料庫開啟通知';

  @override
  String get settingsOpenNotificationHint => '資料庫開啟時，顯示帶有「鎖定」操作的通知。';

  @override
  String get settingsAutofill => '自動填寫';

  @override
  String get settingsAutofillOn => 'KeePassMobile 已設為自動填寫服務';

  @override
  String get settingsAutofillOff => '輕觸以在系統設定中選擇 KeePassMobile';

  @override
  String get autofillChooseDatabase => '選擇資料庫';

  @override
  String get autofillNoRecentFiles => '沒有最近使用的資料庫。請先在 KeePassMobile 中開啟資料庫。';

  @override
  String get autofillClose => '關閉';

  @override
  String get autofillPickTitle => '選擇項目';

  @override
  String autofillFor(String target) {
    return '填入 $target';
  }

  @override
  String get autofillMatches => '此 App 或網站的項目';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app 中的 $domain';
  }

  @override
  String get autofillApproximateTitle => '確認接收方';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '「$entry」只符合相關網域或搜尋文字。要將這筆登入資訊填入 $target 嗎？';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '「$entry」已連結至 $app。請先確認這是你認得的 App，再填入登入資訊。';
  }

  @override
  String get autofillFillAndRememberApp => '記住';

  @override
  String get autofillSaveAndRememberApp => '建立項目並記住 App';

  @override
  String get autofillRememberAppSignature =>
      '選擇「記住」將立即填入登入資訊，並在此裝置上儲存 App 的簽署憑證，以供日後填寫。';

  @override
  String get autofillNoMatches => '找不到符合的項目。請在下方搜尋資料庫。';

  @override
  String get autofillSearchAll => '搜尋資料庫';

  @override
  String get autofillSearchHint => '搜尋';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'App $app 聲稱其正在顯示網站 $domain。其他 App 也可能冒用此網域名稱騙取網站登入資訊。僅在信任此 App 時使用該網站的項目。';
  }

  @override
  String get autofillUseDomainOnce => '僅此次使用該網站';

  @override
  String get autofillUseDomainAlways => '一律在此 App 中使用該網站';

  @override
  String get autofillRememberTitle => '記住此項目嗎？';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '使用「$entry」填寫並記住它與 $target 的關聯。將向項目新增 $field 欄位並儲存資料庫。';
  }

  @override
  String get autofillFillOnly => '僅此次';

  @override
  String get autofillFillAndRemember => '記住';

  @override
  String get openNotificationChannel => '開啟的資料庫';

  @override
  String get openNotificationText => '資料庫已開啟';

  @override
  String get openNotificationLock => '鎖定';

  @override
  String get settingsMaskPassword => '隱藏密碼';

  @override
  String get settingsMaskTotp => '隱藏 TOTP 驗證碼';

  @override
  String get settingsShowGroupNameInSearch => '在搜尋結果中顯示群組名稱';

  @override
  String get settingsShowGroupInEntry => '在項目詳細資料中顯示群組';

  @override
  String get settingsListTextSize => '清單文字大小';

  @override
  String get settingsSizeSmall => '小';

  @override
  String get settingsSizeMedium => '中';

  @override
  String get settingsSizeLarge => '大';

  @override
  String get entryGroup => '群組';

  @override
  String get entryCreated => '建立時間';

  @override
  String get entryModified => '最後修改';

  @override
  String get settingsShowUserName => '在清單中顯示使用者名稱';

  @override
  String get settingsTheme => '佈景主題';

  @override
  String get settingsThemeSystem => '依系統設定';

  @override
  String get settingsThemeLight => '淺色';

  @override
  String get settingsThemeDark => '深色';

  @override
  String get settingsRememberRecentFiles => '記住最近使用的檔案';

  @override
  String get settingsRememberKeyFile => '記住金鑰檔案';

  @override
  String get createDatabaseTitle => '新增資料庫';

  @override
  String get createDatabaseConfirm => '確認密碼';

  @override
  String get createDatabaseButton => '建立資料庫';

  @override
  String get createDatabaseInProgress => '正在建立…';

  @override
  String get createDatabaseKeyRequired => '請輸入密碼或選擇金鑰檔案。';

  @override
  String get createDatabaseMismatch => '兩次輸入的密碼不一致。';

  @override
  String get createDatabaseInfo =>
      '資料庫使用 KDBX 4、AES-256 和 Argon2id（64 MiB）。接下來請選擇儲存位置。';

  @override
  String get errorCreateFailed => '無法建立資料庫。未開啟任何檔案。';

  @override
  String get groupMore => '更多操作';

  @override
  String get groupSort => '排序';

  @override
  String get groupSortAscending => '名稱：遞增';

  @override
  String get groupSortDescending => '名稱：遞減';

  @override
  String get groupSortDatabase => '資料庫順序';

  @override
  String get groupSortModification => '修改時間：從新到舊';

  @override
  String get groupSortCreation => '建立時間：從舊到新';

  @override
  String get dbSettingsTitle => '資料庫設定';

  @override
  String get dbSettingsTemplatesGroup => '項目範本群組';

  @override
  String get dbSettingsTemplatesNone => '無';

  @override
  String get dbSettingsName => '資料庫名稱';

  @override
  String get dbSettingsRootGroupName => '根群組名稱';

  @override
  String get dbSettingsDefaultUserName => '預設使用者名稱';

  @override
  String get dbSettingsRecycleBin => '資源回收筒';

  @override
  String get dbSettingsHistoryMaxItems => '每個項目保留的歷史版本數';

  @override
  String get dbSettingsHistoryMaxSize => '單一項目歷史紀錄的大小上限（MiB）';

  @override
  String get dbSettingsEmptyUnlimited => '留空表示不限制';

  @override
  String dbSettingsEncryption(int version) {
    return '加密（KDBX $version）';
  }

  @override
  String get dbSettingsCipher => '加密演算法';

  @override
  String get dbSettingsKdf => '金鑰衍生';

  @override
  String get dbSettingsRounds => '變換輪數';

  @override
  String get dbSettingsMemory => '記憶體（MiB）';

  @override
  String get dbSettingsIterations => '迭代次數';

  @override
  String get dbSettingsParallelism => '平行度（執行緒數）';

  @override
  String get dbSettingsMeasure => '測量開啟所需時間';

  @override
  String dbSettingsMeasured(String seconds) {
    return '在此裝置上開啟約需 $seconds 秒。';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '請輸入 $min 到 $max 之間的值。';
  }

  @override
  String get dbSettingsSaved => '資料庫設定已儲存。';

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
  String get changeKeyTitle => '變更主金鑰';

  @override
  String get changeKeyNewPassword => '新主密碼';

  @override
  String get changeKeyButton => '變更金鑰';

  @override
  String get changeKeyInProgress => '正在變更金鑰…';

  @override
  String get changeKeyInfo => '變更後，只能使用新金鑰開啟資料庫。';

  @override
  String get changeKeyDone => '主金鑰已變更。';

  @override
  String get exportTitle => '匯出副本';

  @override
  String exportDone(String name) {
    return '已匯出加密副本：$name';
  }

  @override
  String get entryEditTotpSetup => '設定 TOTP';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      '貼上服務提供的 otpauth:// 網址（通常顯示在 QR 碼旁）。這會取代此項目的 TOTP 設定。';

  @override
  String get entryEditTotpInvalid => 'otpauth:// URI 無效。';

  @override
  String get entryEditTotpApply => '套用';

  @override
  String get generatorSaveProfile => '另存為設定檔';

  @override
  String get generatorRemoveProfile => '移除設定檔';

  @override
  String get generatorProfileName => '設定檔名稱';

  @override
  String get generatorProfileReserved => '此名稱已用於內建設定檔。';

  @override
  String get fileSelectNotPersistent => '此檔案僅在 App 開啟期間可存取，下次使用時需重新選擇。';

  @override
  String get deviceBlockedTitle => '裝置不安全';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile 無法在已取得 root 權限、已越獄或設定不安全的裝置上使用。為保護資料庫，App 將保持鎖定。';

  @override
  String get entryIcon => '圖示';

  @override
  String get entryEditChooseIcon => '選擇圖示';

  @override
  String entryEditIconNumber(int number) {
    return '圖示 $number';
  }

  @override
  String get entryExpires => '設定有效期';

  @override
  String entryExpiresOn(String date) {
    return '將於 $date 到期';
  }

  @override
  String entryExpiredOn(String date) {
    return '已於 $date 過期';
  }

  @override
  String get entryEditExpiryDate => '到期日期';

  @override
  String get entryTags => '標籤';

  @override
  String get entryEditTagsHint => '用逗號或分號分隔';

  @override
  String get entryHistory => '歷史紀錄';

  @override
  String entryHistoryVersion(String date) {
    return '$date 的版本';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version，唯讀。';
  }

  @override
  String get entryHistoryRestore => '還原';

  @override
  String get entryHistoryDelete => '刪除版本';

  @override
  String get entryHistoryRestoreConfirm => '要還原此版本嗎？目前版本將保留在歷史紀錄中。';

  @override
  String get entryHistoryDeleteConfirm => '要從歷史紀錄中刪除此版本嗎？此動作無法復原。';

  @override
  String get entryHistoryUndated => '無日期的版本';

  @override
  String get close => '關閉';

  @override
  String get entryAttachments => '附件';

  @override
  String get entryEditAttachmentAdd => '新增附件';

  @override
  String get entryEditAttachmentRemove => '移除附件';

  @override
  String get entryEditAttachmentUnreadable => '無法讀取所選檔案。';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return '檔案超過 $size 的大小上限。';
  }

  @override
  String get entryEditAttachmentExistsTitle => '附件已存在';

  @override
  String entryEditAttachmentExists(String name) {
    return '此項目已有名為「$name」的附件。要取代它，還是兩者皆保留？';
  }

  @override
  String get entryEditAttachmentReplace => '取代';

  @override
  String get entryEditAttachmentRename => '兩者皆保留';

  @override
  String get entryAttachmentNoPreview => '此檔案類型不支援預覽。';

  @override
  String entryAttachmentSave(String name) {
    return '儲存 $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '「$name」將以未加密形式儲存，不受資料庫加密保護。任何能存取此檔案的人都能讀取它。要繼續嗎？';
  }

  @override
  String get entryAttachmentSaveConfirm => '儲存';

  @override
  String entryAttachmentSaved(String name) {
    return '附件已儲存：$name';
  }

  @override
  String get entryAttachmentSaveFailed => '無法儲存附件。';

  @override
  String get entryUrlOpen => '在瀏覽器中開啟';

  @override
  String get entryUrlNotSupported => '只能開啟 http 和 https 位址。';

  @override
  String get entryUrlNoApp => '沒有 App 可以開啟此位址。';

  @override
  String get unlockBiometric => '使用生物辨識解鎖';

  @override
  String get biometricPromptTitle => '解鎖資料庫';

  @override
  String get biometricPromptCancel => '使用密碼';

  @override
  String get biometricEnableTitle => '啟用生物辨識解鎖';

  @override
  String get biometricUpdateTitle => '更新生物辨識解鎖';

  @override
  String get errorBiometricUnavailable => '無法使用生物辨識。請在裝置上登錄指紋或臉部資料，並設定螢幕鎖定。';

  @override
  String get errorBiometricFailed => '生物辨識解鎖失敗。請使用密碼。';

  @override
  String get errorBiometricInvalidated =>
      '裝置的生物辨識資料已變更，此解鎖方式已關閉。請用密碼解鎖，然後在資料庫設定中重新啟用。';

  @override
  String get errorBiometricStale => '資料庫在別處被修改，或金鑰已變更。請使用密碼解鎖，以更新生物辨識解鎖資訊。';

  @override
  String get dbSettingsBiometric => '生物辨識解鎖';

  @override
  String get dbSettingsBiometricInfo => '透過指紋或臉部開啟此資料庫。裝置上只儲存衍生金鑰，並由生物辨識保護。';

  @override
  String get dbSettingsKdfLocked =>
      '使用生物辨識解鎖時，金鑰衍生設定固定不變。如需修改，請關閉生物辨識解鎖，鎖定資料庫，再用密碼重新開啟。';

  @override
  String get errorSaveKdfLocked => '本次工作階段中無法變更金鑰衍生設定。請使用密碼開啟資料庫。';

  @override
  String get changeKeyDoneBiometricOff => '主金鑰已變更，生物辨識解鎖已關閉。可在資料庫設定中重新啟用。';

  @override
  String get biometricOfferTitle => '生物辨識解鎖';

  @override
  String get biometricOfferBody =>
      '使用指紋或臉部開啟此資料庫嗎？衍生金鑰將儲存在此裝置上，受生物辨識保護。選擇「從不」後，此資料庫將不再提示。你也可以在「設定 → 資料庫設定」中啟用。';

  @override
  String get biometricOfferEnable => '啟用';

  @override
  String get biometricOfferNever => '從不';

  @override
  String get biometricOfferEnabled => '已啟用生物辨識解鎖。';

  @override
  String get externalChangeTitle => '檔案在別處被修改';

  @override
  String externalChangeBody(String name) {
    return '「$name」開啟後，其他 App 或裝置修改了這個檔案。「同步」會合併兩個版本；「覆寫」會以目前的版本取代檔案，捨棄其他地方的變更。';
  }

  @override
  String get externalChangeSynchronize => '同步';

  @override
  String get externalChangeOverwrite => '覆寫';

  @override
  String get externalChangeCancel => '取消';

  @override
  String get errorSaveExternalCanceled => '已取消儲存：檔案在別處被修改。你的變更尚未儲存。';

  @override
  String get errorSyncKeyMismatch => '無法同步：在別處修改的檔案使用不同的主金鑰。未寫入任何內容。';

  @override
  String get errorSyncNeedsPassword => '同步需要密碼。請鎖定資料庫，再用主密碼重新開啟。未寫入任何內容。';

  @override
  String get errorSyncDifferentDatabase => '無法同步：檔案已被另一資料庫取代。未寫入任何內容。';

  @override
  String get syncNow => '立即同步';

  @override
  String get syncInProgress => '正在同步…';

  @override
  String get syncUnchanged => '檔案未發生變更，無需同步。';

  @override
  String get syncDone => '已將別處的變更同步到資料庫。';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => '使用 SSH 私密金鑰';

  @override
  String get sshPrivateKey => 'OpenSSH 私密金鑰';

  @override
  String get sshChooseKey => '選擇私密金鑰檔案';

  @override
  String get sshPassphrase => '私密金鑰通行片語';

  @override
  String get sshHostTitle => '驗證 SSH 伺服器';

  @override
  String sshHostBody(String server) {
    return '這是第一次連線到 $server。接受前，請比對此指紋與伺服器管理員提供的指紋。';
  }

  @override
  String get errorSshHostChanged => '伺服器的 SSH 金鑰已變更，連線已被封鎖。請聯絡管理員確認伺服器身分。';

  @override
  String get errorSshKey => '私密金鑰無效或通行片語不正確。';

  @override
  String get errorSftp => 'SFTP 操作失敗。請檢查權限及伺服器是否支援重新命名。';

  @override
  String get errorRemoteConflict => '儲存時伺服器上的檔案發生了變更。未向伺服器寫入任何內容。請同步後重試。';

  @override
  String get settingsRemoteCache => '遠端資料庫的本機快取';

  @override
  String get settingsRemoteCacheHint =>
      '保留加密的 KDBX 副本，並將其排除在備份之外。關閉此選項不會刪除等待上傳的變更。';

  @override
  String get settingsRemoteCacheClear => '刪除已同步的本機副本';

  @override
  String get settingsRemoteCacheClearConfirm => '等待上傳的變更將被保留。重新增立本機副本時需要連線伺服器。';

  @override
  String get settingsRemoteCacheClearDone => '已清除同步完成的副本。';

  @override
  String get settingsRemoteCacheClearIncomplete => '部分副本無法驗證，或在清理期間發生了變更。';

  @override
  String get cacheOffline => '目前離線，正在使用加密的本機副本。';

  @override
  String get cachePending => '變更已儲存在此裝置上，等待上傳至伺服器。';

  @override
  String get cacheUnavailable => '本機快取不可用。離線時可能沒有副本可用。';

  @override
  String get cacheChanged => '本機副本已被另一工作階段修改。請重新開啟資料庫後再同步。未覆寫任何副本。';

  @override
  String get unlockFromCache => '不連線伺服器，開啟本機副本';

  @override
  String get cacheSyncFailed => '同步失敗。本機副本已保留。';

  @override
  String get unlockChooseAgain => '重新選擇檔案';

  @override
  String get groupCreate => '新增群組';

  @override
  String get groupEdit => '編輯群組';

  @override
  String get iconImport => '匯入圖片';

  @override
  String get iconCustom => '自訂圖示';

  @override
  String get databasesClose => '關閉資料庫';

  @override
  String get databasesMove => '移至另一資料庫';

  @override
  String get databasesMoveIncomplete => '副本已儲存，但無法移除原件。';

  @override
  String get databasesCopy => '複製到另一資料庫';

  @override
  String get linkedDatabaseFailure => '無法開啟關聯資料庫。如果資料庫位於伺服器上，請先手動開啟並儲存登入資訊。';

  @override
  String get linkedDatabaseAdd => '新增關聯資料庫';

  @override
  String get linkedDatabaseAddHint => '關聯另一個已開啟的資料庫，以後解鎖此資料庫時會一併解鎖它。';

  @override
  String get linkedDatabasePassword => '關聯資料庫的密碼（儲存在此資料庫中）';

  @override
  String get linkedDatabaseDeviceWarning => '此關聯包含裝置專用規則。允許後將在此裝置上啟用該關聯。';

  @override
  String get linkedDatabaseTitle => '開啟關聯資料庫嗎？';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '允許存取 $database 嗎？金鑰檔案：$keyFile。將記住對此關聯的授權。';
  }

  @override
  String get linkedDatabaseAllow => '允許';

  @override
  String get databasesTitle => '已開啟的資料庫';

  @override
  String get databasesOpenAnother => '開啟另一資料庫';

  @override
  String get searchGoToGroup => '轉到群組';

  @override
  String get groupName => '群組名稱';

  @override
  String get groupNameRequired => '請輸入群組名稱。';

  @override
  String get groupDelete => '刪除群組';

  @override
  String get groupDeleteToBin => '要將此群組及其中所有內容移至資源回收筒嗎？';

  @override
  String get groupDeletePermanent => '要永久刪除此群組及其中所有內容嗎？此動作無法復原。';

  @override
  String get itemMoveTitle => '移動';

  @override
  String get itemNoDestination => '沒有可用的目標群組。';

  @override
  String get itemRestore => '還原';

  @override
  String get itemDuplicate => '建立副本';

  @override
  String get itemDuplicateSuffix => '副本';

  @override
  String get errorItemOperation => '此項目或目標群組不允許執行該操作。';

  @override
  String get errorFieldReference => '無法解析欄位參照。';

  @override
  String get searchOptions => '搜尋選項';

  @override
  String get searchFieldTitle => '標題';

  @override
  String get searchFieldUserName => '使用者名稱';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => '密碼';

  @override
  String get searchFieldNotes => '備註';

  @override
  String get searchFieldOther => '其他欄位';

  @override
  String get searchFieldTags => '標籤';

  @override
  String get searchFieldGroup => '群組名稱';

  @override
  String get searchCaseSensitive => '區分大小寫';

  @override
  String get searchExcludeExpired => '排除已過期項目';

  @override
  String get searchRegex => '規則運算式';

  @override
  String get searchRegexError => '運算式無效或搜尋逾時。';

  @override
  String get searchRegexSubmit => '送出搜尋以執行運算式。';

  @override
  String get autofillSaveTitle => '儲存登入資訊';

  @override
  String get autofillSaveDescription => '核對以下資訊後建立新項目。';

  @override
  String get autofillSaveTarget => '網站或 App';

  @override
  String get autofillSaveUser => '使用者名稱';

  @override
  String get autofillSaveDatabase => '資料庫';

  @override
  String get autofillSavePassword => '密碼';

  @override
  String get autofillSaveConfirm => '建立項目';

  @override
  String get autofillSaveRetry => '請關閉此畫面並重新送出登入資訊以重試。';

  @override
  String get groupAddTitle => '新增';

  @override
  String get templatesInstall => '新增預設範本';

  @override
  String get templatesInstallHint => '建立「範本」群組，其中包含銀行卡、Wi-Fi 和身分證件等範例。';

  @override
  String get templateShowAllFields => '顯示所有欄位';

  @override
  String get templatesInstallConfirm => '要將缺少的預設範本新增到資料庫嗎？';

  @override
  String get templatesInstallSuccess => '預設範本已可使用。';

  @override
  String get templateGroup => '範本';

  @override
  String get templateIdCard => '身分證件';

  @override
  String get templateWlan => '無線區域網路';

  @override
  String get templateNote => '安全筆記';

  @override
  String get templateCreditCard => '信用卡';

  @override
  String get templateMembership => '會員資格';

  @override
  String get templateNumber => '號碼';

  @override
  String get templateName => '名稱';

  @override
  String get templatePlace => '核發地點';

  @override
  String get templateIssueDate => '核發日期';

  @override
  String get templateHolder => '持卡人';

  @override
  String get entryTemplateEmpty => '新增項目';

  @override
  String get entryMoreTemplates => '更多範本...';

  @override
  String get settingsExpireTan => '開啟 TAN 項目時將其設為過期';

  @override
  String get settingsExpireTanHint => '開啟 TAN 詳細資料時將其標示為已使用。';

  @override
  String get entryEditTotpScan => '掃描 QR 碼';

  @override
  String get entryEditTotpScanError => '相機不可用。請檢查權限後重試。';

  @override
  String get entryColor => '顏色';

  @override
  String get entryColorNone => '無';

  @override
  String entryColorIndicator(String color) {
    return '顏色：$color';
  }

  @override
  String get entryColorRed => '紅色';

  @override
  String get entryColorOrange => '橘色';

  @override
  String get entryColorYellow => '黃色';

  @override
  String get entryColorGreen => '綠色';

  @override
  String get entryColorTeal => '青綠色';

  @override
  String get entryColorBlue => '藍色';

  @override
  String get entryColorPurple => '紫色';

  @override
  String get entryColorPink => '粉紅色';

  @override
  String get entryColorBrown => '褐色';

  @override
  String get entryColorGray => '灰色';

  @override
  String get settingsLockInBackground => '進入背景時鎖定';

  @override
  String get settingsLockInBackgroundHint =>
      '切換到其他 App 時鎖定資料庫。由本 App 開啟的系統介面除外。';

  @override
  String get generatorSaveAsEntry => '另存為新項目';

  @override
  String get generatorChooseGroup => '選擇目標群組';

  @override
  String get checkAllGood => '未發現問題';

  @override
  String get checkImprove => '有待改進';

  @override
  String get checkAttention => '需要留意';

  @override
  String get checkEmpty => '沒有可分析的密碼';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已分析 $count 個密碼。',
    );
    return '$_temp0檢查僅在本機記憶體中進行。';
  }

  @override
  String get checkDuplicates => '重複密碼';

  @override
  String get checkWeak => '弱密碼';

  @override
  String get checkOtherProtected => '其他受保護的欄位';

  @override
  String checkExclusions(String references) {
    return '已排除資源回收筒中的項目、範本、空白欄位、TOTP 和參照 $references。';
  }

  @override
  String checkSharedCount(int count) {
    return '$count 個項目共用';
  }

  @override
  String get checkVeryWeak => '很弱';

  @override
  String get checkWeakLevel => '弱';

  @override
  String get checkTooShort => '過短';

  @override
  String get checkDigitsOnly => '純數字';

  @override
  String get checkLowVariety => '變化少或字元重複';

  @override
  String get checkCommonPattern => '常見模式或單字';

  @override
  String get checkLimitedComplexity => '複雜度低';

  @override
  String get checkProtectedExplanation =>
      '服務通常會對 PIN、CVV 和輔助驗證碼的長度或數字格式作出規定。僅在允許使用更長或不同的值時才變更它們。';

  @override
  String get checkReused => '重複使用的值';

  @override
  String get changeKeyCurrentPassword => '目前主密碼';

  @override
  String get changeKeyCurrentRequired => '請輸入目前密碼。';

  @override
  String get changeKeyWrongCurrentPassword => '目前密碼不正確。';

  @override
  String get autofillNoFillableFields => '此項目未包含 App 或網站請求的欄位值。請新增使用者名稱或密碼後重試。';

  @override
  String get dialogSaveUnencryptedTitle => '不加密儲存';

  @override
  String get dialogRestoreVersionTitle => '還原版本';

  @override
  String get dialogDeleteVersionTitle => '刪除版本';

  @override
  String get dialogDiscardBody => '未儲存就離開將會遺失所做的變更。';

  @override
  String get dialogGroupBody => '請選擇群組名稱和圖示。';

  @override
  String get dialogLinkedDatabaseBody => '請選擇要關聯的資料庫並輸入其密碼。';

  @override
  String get dialogRemoteCredentialsBody => '請輸入登入資訊以連線伺服器。';

  @override
  String get dialogProfileBody => '選擇名稱以儲存這些選項。';

  @override
  String get dialogFill => '填寫';

  @override
  String get dialogAdd => '新增';

  @override
  String get iconImportTooLarge => '原圖超過 15 MB 限制。請選擇較小的檔案。';

  @override
  String get iconImportUnsupported => '無法將此檔案解碼為點陣圖。請選擇 PNG、JPEG 或 WebP 圖片。';

  @override
  String get iconImportReadError => '無法讀取檔案。檔案可能不可用，或提供者拒絕了存取請求。請重新選擇。';

  @override
  String get iconImportOutputError => '無法產生圖示 PNG（96 × 96，最大 1 MB）。請嘗試其他圖片。';

  @override
  String get iconCropTitle => '裁切圖示';

  @override
  String get iconCropBody => '移動和縮放圖片，將圖示內容放在正方形框內。';

  @override
  String get iconCropConfirm => '使用裁切結果';

  @override
  String get iconCropZoomIn => '放大';

  @override
  String get iconCropZoomOut => '縮小';

  @override
  String get generatorCombined => '組合';

  @override
  String get generatorSuffix => '隨機後綴';

  @override
  String get generatorAdvanced => '進階選項';

  @override
  String get generatorStrengthLow => '低熵';

  @override
  String get generatorStrengthMedium => '中等熵';

  @override
  String get generatorStrengthHigh => '高熵';

  @override
  String get generatorProfileSimple => '12 個字元：字母和數字';

  @override
  String get generatorProfileSpecial => '12 個字元，含符號和括號';

  @override
  String get generatorProfileLong => '64 個字元，涵蓋所有字元群組';

  @override
  String get generatorProfileWords => '7 個小寫 EFF 單字';

  @override
  String get generatorProfileCombined => '5 個字首大寫的單字 + 2 個字元';

  @override
  String get generatorRequiredCharacters => '必含字元';

  @override
  String get generatorRequiredCharactersHint => '每個不同的字元都會包含在內，即使與其他字元外觀相似。';

  @override
  String get generatorCustomSeparator => '自訂分隔符號';

  @override
  String get recycleBinEmpty => '清空資源回收筒';

  @override
  String get recycleBinEmptyDescription => '資源回收筒中的所有項目和子群組都將被永久刪除。此動作無法復原。';

  @override
  String get recycleBinEmptyConfirm => '清空';

  @override
  String get errorSaveRecovery =>
      '原始檔案可能不完整或已損毀。關閉前請立即匯出已驗證的加密副本。Android 會保留私有復原副本，直到儲存通過驗證。';
}
