// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get templatesEmpty => '템플릿이 없습니다. +로 만들거나 설정에서 기본 템플릿을 추가하세요.';

  @override
  String get generateKeyFile => '키 파일 생성';

  @override
  String get errorCreateKeyFile => '키 파일을 저장하고 확인할 수 없습니다.';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsLanguageSystem => '시스템 설정 따르기';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => '홈';

  @override
  String get navigationGenerate => '생성';

  @override
  String get navigationCheck => '점검';

  @override
  String get demoDatabaseSubtitle => '예제 데이터베이스 · 비밀번호: demo1234';

  @override
  String get demoDatabasePassword => '예제 비밀번호: demo1234';

  @override
  String get demoDatabaseRemoveTitle => '예제 데이터베이스 삭제';

  @override
  String get demoDatabaseRemoveMessage =>
      '예제 데이터베이스를 삭제할까요? 삭제한 후에는 복원할 수 없습니다.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '‘최근 파일 기억’을 끄면 예제 데이터베이스도 삭제되며 복원할 수 없습니다. 계속할까요?';

  @override
  String get demoDatabaseRemoveConfirm => '확인';

  @override
  String get fileSelectTitle => '데이터베이스 열기';

  @override
  String get fileSelectOpenMenu => '데이터베이스 작업';

  @override
  String get fileSelectOpenFile => '파일 열기';

  @override
  String get fileSelectNewDatabase => '새 DB';

  @override
  String get fileSelectRecentFiles => '최근 파일';

  @override
  String get fileSelectNoRecent =>
      '최근 파일이 없습니다. KeePass 데이터베이스(.kdbx)를 열어 시작하세요.';

  @override
  String get fileSelectRemove => '최근 파일에서 제거';

  @override
  String get remoteOpenTitle => '서버에서 열기';

  @override
  String get remoteServerType => '서버 유형';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => '주소';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => '사용자 이름';

  @override
  String get remotePassword => '비밀번호';

  @override
  String get remoteRemember => '인증 정보 기억';

  @override
  String get remoteRememberHint =>
      '기기의 보안 저장소에 저장합니다. 저장하지 않으면 파일을 열 때마다 입력해야 합니다.';

  @override
  String get remoteConnect => '연결';

  @override
  String get remoteUp => '상위 폴더';

  @override
  String get remoteEmptyFolder => '빈 폴더';

  @override
  String get remoteCancel => '취소';

  @override
  String get remoteSignIn => '로그인';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server에 로그인';
  }

  @override
  String get remoteCredentialsFailed => '서버에서 사용자 이름 또는 비밀번호를 거부했습니다.';

  @override
  String get remoteCertificateTitle => '인식할 수 없는 인증서';

  @override
  String remoteCertificateBody(String server) {
    return '시스템에서 $server의 인증서를 인식할 수 없습니다. 아래 SHA-256 지문이 서버의 지문과 일치할 때만 수락하세요.';
  }

  @override
  String get remoteCertificateAccept => '수락';

  @override
  String get errorRemoteAuth => '서버에서 사용자 이름 또는 비밀번호를 거부했습니다.';

  @override
  String get errorRemoteUnreachable => '서버에 연결할 수 없습니다. 연결 상태와 주소를 확인하세요.';

  @override
  String get errorRemoteNotFound => '서버에서 파일이나 폴더를 찾을 수 없습니다.';

  @override
  String errorRemoteServer(int status) {
    return '서버가 오류를 반환했습니다($status).';
  }

  @override
  String get errorRemoteInsecure => '연결을 암호화해야 합니다. https:// 주소를 사용하세요.';

  @override
  String get errorRemoteCanceled => '서버 접속을 취소했습니다.';

  @override
  String get errorRemoteAddress => '주소가 올바르지 않습니다.';

  @override
  String get unlockPassword => '마스터 비밀번호';

  @override
  String get unlockShowPassword => '비밀번호 표시';

  @override
  String get unlockHidePassword => '비밀번호 숨기기';

  @override
  String get unlockKeyFile => '키 파일';

  @override
  String get unlockNoKeyFile => '키 파일 없음';

  @override
  String get unlockChooseKeyFile => '키 파일 선택';

  @override
  String get unlockRemoveKeyFile => '키 파일 제거';

  @override
  String get unlockButton => '잠금 해제';

  @override
  String get unlockInProgress => '잠금 해제 중…';

  @override
  String get errorInvalidCredentials => '비밀번호 또는 키 파일이 잘못되었습니다.';

  @override
  String get errorFileCorrupted => '파일이 손상되었거나 KeePass 데이터베이스가 아닙니다.';

  @override
  String get errorUnsupported => '지원하지 않는 데이터베이스 형식 또는 알고리즘입니다.';

  @override
  String get errorFileTooLarge => '파일 크기가 128 MiB 한도를 초과합니다.';

  @override
  String get errorDatabasePayloadTooLarge => '압축을 푼 데이터베이스가 크기 한도를 초과합니다.';

  @override
  String get errorDatabaseKdfTooCostly => '키 파생 설정이 지원되는 메모리 또는 연산 한도를 초과합니다.';

  @override
  String get errorKeyFileUnavailable => '키 파일을 읽을 수 없습니다. 다시 선택하세요.';

  @override
  String get errorFileUnavailable => '데이터베이스를 읽을 수 없습니다. 파일을 다시 여세요.';

  @override
  String get errorGeneric => '데이터베이스를 열 수 없습니다.';

  @override
  String get groupLock => '데이터베이스 잠금';

  @override
  String get groupEmpty => '이 그룹은 비어 있습니다.';

  @override
  String get entryUntitled => '(제목 없음)';

  @override
  String get cancel => '취소';

  @override
  String get saving => '저장 중…';

  @override
  String get searchTitle => '검색';

  @override
  String get searchHint => '항목 검색';

  @override
  String get searchClear => '검색 지우기';

  @override
  String get searchNoResults => '항목을 찾을 수 없습니다.';

  @override
  String get favoritesTitle => '즐겨찾기';

  @override
  String get recentPasswordsTitle => '최근 사용한 비밀번호';

  @override
  String get settingsRecentPasswordsHint => '필드나 일회용 코드를 복사한 항목을 홈에 표시합니다.';

  @override
  String get settingsRecentPasswordLimit => '최근 비밀번호 개수';

  @override
  String get favoritesEmpty => '즐겨찾기에 추가한 항목이 없습니다.';

  @override
  String get entryFavoriteAdd => '즐겨찾기에 추가';

  @override
  String get entryFavoriteRemove => '즐겨찾기에서 제거';

  @override
  String get groupAddEntry => '항목 또는 그룹 추가';

  @override
  String get entryTitle => '제목';

  @override
  String get entryUserName => '사용자 이름';

  @override
  String get entryPassword => '비밀번호';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL 재정의';

  @override
  String get entryNotes => '메모';

  @override
  String entryCopy(String field) {
    return '$field 복사';
  }

  @override
  String get entryShow => '표시';

  @override
  String get entryHide => '숨기기';

  @override
  String get entryHiddenValue => '숨긴 값';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '복사했습니다. $seconds초 후 클립보드를 비웁니다.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => '편집';

  @override
  String get entryDelete => '삭제';

  @override
  String itemsSelected(int count) {
    return '$count개 선택됨';
  }

  @override
  String get itemsSelectAll => '모두 선택';

  @override
  String get itemsSelectAllShort => '전체 선택';

  @override
  String get itemsDeleteRecycle => '선택한 항목과 그 내용을 휴지통으로 이동할까요?';

  @override
  String get itemsDeletePermanent =>
      '선택한 항목과 그 내용을 영구 삭제할까요? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get entryDeleteConfirmRecycle => '이 항목을 삭제할까요? 휴지통으로 이동합니다.';

  @override
  String get entryDeleteConfirmPermanent => '이 항목을 영구 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String get entryEditTitleNew => '새 항목';

  @override
  String get entryEditTitle => '항목 편집';

  @override
  String get entryEditSave => '저장';

  @override
  String get entryEditAddField => '필드 추가';

  @override
  String get entryEditFieldName => '필드 이름';

  @override
  String get entryEditFieldValue => '값';

  @override
  String get entryEditFieldProtected => '보호됨';

  @override
  String get entryEditRemoveField => '필드 제거';

  @override
  String get entryEditFieldNameRequired => '이름을 입력하세요';

  @override
  String get entryEditFieldNameDuplicate => '이미 사용 중인 이름입니다';

  @override
  String get entryEditFieldNameReserved => '표준 필드용으로 예약된 이름입니다';

  @override
  String get entryEditDiscardTitle => '변경 사항을 버릴까요?';

  @override
  String get entryEditDiscard => '버리기';

  @override
  String get entryEditKeepEditing => '계속 편집';

  @override
  String get errorSaveUnavailable => '파일에 더 이상 접근할 수 없어 변경 사항을 저장하지 못했습니다.';

  @override
  String get errorSaveFailed => '저장에 실패했습니다. 변경 사항이 저장되지 않았습니다.';

  @override
  String get errorSaveBusy => '이미 저장 중입니다.';

  @override
  String get errorSaveLocked => '데이터베이스가 잠겼습니다.';

  @override
  String get entryEditGenerate => '비밀번호 생성';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds초';
  }

  @override
  String get entryTotpInvalid => 'TOTP 설정이 잘못되었습니다.';

  @override
  String get generatorTitle => '비밀번호 생성기';

  @override
  String get generatorUse => '사용';

  @override
  String get generatorRegenerate => '다시 생성';

  @override
  String generatorEntropy(int bits) {
    return '엔트로피 $bits비트';
  }

  @override
  String get generatorInvalid => '문자 유형을 하나 이상 선택하거나 단어 수를 지정하세요.';

  @override
  String get generatorNoValue => '새 비밀번호 생성';

  @override
  String get generatorProfile => '프로필';

  @override
  String get generatorProfileCustom => '사용자 지정';

  @override
  String get generatorCharacters => '문자';

  @override
  String get generatorLength => '길이';

  @override
  String get generatorUpperCase => '대문자 (A-Z)';

  @override
  String get generatorLowerCase => '소문자 (a-z)';

  @override
  String get generatorDigits => '숫자 (0-9)';

  @override
  String get generatorMinus => '빼기 기호 (-)';

  @override
  String get generatorUnderline => '밑줄 (_)';

  @override
  String get generatorSpace => '공백';

  @override
  String get generatorSpecials => '특수 문자';

  @override
  String get generatorSpecialsExtended => '확장 특수 문자';

  @override
  String generatorBrackets(String chars) {
    return '괄호($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return '비슷한 문자 제외($chars)';
  }

  @override
  String get generatorAtLeastOne => '각 그룹에서 한 글자 이상';

  @override
  String get generatorPassphrase => '암호문구';

  @override
  String get generatorWordCount => '단어 수';

  @override
  String get generatorSeparator => '구분 기호';

  @override
  String get generatorCaseLower => '소문자';

  @override
  String get generatorCaseUpper => '대문자';

  @override
  String get generatorCasePascal => '첫 글자 대문자';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsDatabase => '데이터베이스';

  @override
  String get settingsSecurity => '보안';

  @override
  String get settingsDisplay => '모양';

  @override
  String get settingsFiles => '파일';

  @override
  String get settingsSourceCode => '소스 코드';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => '개인정보 처리방침';

  @override
  String get settingsAbout => '정보';

  @override
  String get settingsAppVersion => '앱 버전';

  @override
  String get settingsClipboardTimeout => '클립보드 지우기 대기 시간';

  @override
  String get settingsLockTimeout => '미사용 시 자동 잠금';

  @override
  String get settingsLockNever => '사용 안 함';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => '화면이 꺼지면 잠금';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS에서는 기기 암호가 설정된 경우에만 기기를 잠글 때 데이터베이스가 잠깁니다.';

  @override
  String get settingsSecureScreen => '화면 보호';

  @override
  String get screenProtectionWarning =>
      '화면 보호를 적용할 수 없습니다. 계속하면 데이터베이스 내용이 스크린샷이나 화면 녹화에 담길 수 있습니다.';

  @override
  String get screenProtectionContinue => '위험을 감수하고 계속';

  @override
  String get settingsSecureScreenHint => '스크린샷과 화면 녹화를 차단하고 최근 앱의 미리보기를 숨깁니다.';

  @override
  String get settingsOpenNotification => '데이터베이스 열림 알림';

  @override
  String get settingsOpenNotificationHint =>
      '데이터베이스가 열려 있는 동안 잠금 버튼이 있는 알림을 표시합니다.';

  @override
  String get settingsAutofill => '자동 완성';

  @override
  String get settingsAutofillOn => 'KeePassMobile이 자동 완성 서비스입니다';

  @override
  String get settingsAutofillOff => '눌러서 시스템 설정에서 KeePassMobile을 선택하세요';

  @override
  String get autofillChooseDatabase => '데이터베이스 선택';

  @override
  String get autofillNoRecentFiles =>
      '최근 데이터베이스가 없습니다. 먼저 KeePassMobile에서 데이터베이스를 여세요.';

  @override
  String get autofillClose => '닫기';

  @override
  String get autofillPickTitle => '항목 선택';

  @override
  String autofillFor(String target) {
    return '입력 대상: $target';
  }

  @override
  String get autofillMatches => '이 앱 또는 사이트의 항목';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app의 $domain';
  }

  @override
  String get autofillApproximateTitle => '수신 대상 확인';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '‘$entry’ 항목은 관련 도메인 또는 검색어만 일치합니다. 이 인증 정보를 $target에 입력할까요?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '‘$entry’ 항목은 $app에 연결되어 있습니다. 인증 정보를 입력하기 전에 설치된 앱이 알고 있는 앱인지 확인하세요.';
  }

  @override
  String get autofillFillAndRememberApp => '기억';

  @override
  String get autofillSaveAndRememberApp => '항목을 만들고 앱 기억';

  @override
  String get autofillRememberAppSignature =>
      '‘기억’을 선택하면 지금 정보를 입력하고 다음 자동 완성을 위해 앱의 서명 인증서를 이 기기에 저장합니다.';

  @override
  String get autofillNoMatches => '일치하는 항목이 없습니다. 아래에서 데이터베이스를 검색하세요.';

  @override
  String get autofillSearchAll => '데이터베이스 검색';

  @override
  String get autofillSearchHint => '검색';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app 앱이 $domain 사이트를 표시한다고 알렸습니다. 다른 앱도 이 도메인을 사칭하여 사이트의 인증 정보를 얻을 수 있습니다. 신뢰하는 앱에서만 사이트 항목을 사용하세요.';
  }

  @override
  String get autofillUseDomainOnce => '이번만 사이트 사용';

  @override
  String get autofillUseDomainAlways => '이 앱에서 항상 사이트 사용';

  @override
  String get autofillRememberTitle => '이 항목을 기억할까요?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '‘$entry’ 항목으로 입력하고 대상 $target과의 연결을 기억합니다. 항목에 $field 필드를 추가하고 데이터베이스를 저장합니다.';
  }

  @override
  String get autofillFillOnly => '이번만';

  @override
  String get autofillFillAndRemember => '기억';

  @override
  String get openNotificationChannel => '열린 데이터베이스';

  @override
  String get openNotificationText => '데이터베이스가 열려 있습니다';

  @override
  String get openNotificationLock => '잠금';

  @override
  String get settingsMaskPassword => '비밀번호 숨기기';

  @override
  String get settingsMaskTotp => 'TOTP 코드 숨기기';

  @override
  String get settingsShowGroupNameInSearch => '검색 결과에 그룹 이름 표시';

  @override
  String get settingsShowGroupInEntry => '항목 상세 정보에 그룹 표시';

  @override
  String get settingsListTextSize => '목록 글자 크기';

  @override
  String get settingsSizeSmall => '작게';

  @override
  String get settingsSizeMedium => '중간';

  @override
  String get settingsSizeLarge => '크게';

  @override
  String get entryGroup => '그룹';

  @override
  String get entryCreated => '만든 날짜';

  @override
  String get entryModified => '마지막 수정';

  @override
  String get settingsShowUserName => '목록에 사용자 이름 표시';

  @override
  String get settingsTheme => '테마';

  @override
  String get settingsThemeSystem => '시스템 설정 따르기';

  @override
  String get settingsThemeLight => '라이트';

  @override
  String get settingsThemeDark => '다크';

  @override
  String get settingsRememberRecentFiles => '최근 파일 기억';

  @override
  String get settingsRememberKeyFile => '키 파일 기억';

  @override
  String get createDatabaseTitle => '새 데이터베이스';

  @override
  String get createDatabaseConfirm => '비밀번호 확인';

  @override
  String get createDatabaseButton => '데이터베이스 만들기';

  @override
  String get createDatabaseInProgress => '만드는 중…';

  @override
  String get createDatabaseKeyRequired => '비밀번호를 입력하거나 키 파일을 선택하세요.';

  @override
  String get createDatabaseMismatch => '비밀번호가 일치하지 않습니다.';

  @override
  String get createDatabaseInfo =>
      '데이터베이스는 KDBX 4, AES-256, Argon2id(64 MiB)를 사용합니다. 다음으로 저장 위치를 선택하세요.';

  @override
  String get errorCreateFailed => '데이터베이스를 만들 수 없습니다. 열린 파일은 없습니다.';

  @override
  String get groupMore => '더 많은 작업';

  @override
  String get groupSort => '정렬';

  @override
  String get groupSortAscending => '이름 오름차순';

  @override
  String get groupSortDescending => '이름 내림차순';

  @override
  String get groupSortDatabase => '데이터베이스 순서';

  @override
  String get groupSortModification => '수정일: 최신순';

  @override
  String get groupSortCreation => '생성일: 오래된순';

  @override
  String get dbSettingsTitle => '데이터베이스 설정';

  @override
  String get dbSettingsTemplatesGroup => '항목 템플릿 그룹';

  @override
  String get dbSettingsTemplatesNone => '없음';

  @override
  String get dbSettingsName => '데이터베이스 이름';

  @override
  String get dbSettingsRootGroupName => '루트 그룹 이름';

  @override
  String get dbSettingsDefaultUserName => '기본 사용자 이름';

  @override
  String get dbSettingsRecycleBin => '휴지통';

  @override
  String get dbSettingsHistoryMaxItems => '항목별 기록에 보관할 버전 수';

  @override
  String get dbSettingsHistoryMaxSize => '항목별 기록 최대 크기(MiB)';

  @override
  String get dbSettingsEmptyUnlimited => '비워 두면 무제한';

  @override
  String dbSettingsEncryption(int version) {
    return '암호화(KDBX $version)';
  }

  @override
  String get dbSettingsCipher => '암호 알고리즘';

  @override
  String get dbSettingsKdf => '키 파생';

  @override
  String get dbSettingsRounds => '변환 라운드 수';

  @override
  String get dbSettingsMemory => '메모리(MiB)';

  @override
  String get dbSettingsIterations => '반복 횟수';

  @override
  String get dbSettingsParallelism => '병렬도(스레드 수)';

  @override
  String get dbSettingsMeasure => '여는 데 걸리는 시간 측정';

  @override
  String dbSettingsMeasured(String seconds) {
    return '이 기기에서 여는 데 약 $seconds초가 걸립니다.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min~$max 범위의 값을 입력하세요.';
  }

  @override
  String get dbSettingsSaved => '데이터베이스 설정을 저장했습니다.';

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
  String get changeKeyTitle => '마스터 키 변경';

  @override
  String get changeKeyNewPassword => '새 마스터 비밀번호';

  @override
  String get changeKeyButton => '키 변경';

  @override
  String get changeKeyInProgress => '키 변경 중…';

  @override
  String get changeKeyInfo => '변경 후에는 새 키로만 데이터베이스를 열 수 있습니다.';

  @override
  String get changeKeyDone => '마스터 키를 변경했습니다.';

  @override
  String get exportTitle => '사본 내보내기';

  @override
  String exportDone(String name) {
    return '암호화된 사본을 내보냈습니다: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP 설정';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      '서비스에서 제공한 otpauth:// 주소(일반적으로 QR 코드 옆에 표시)를 붙여넣으세요. 항목의 TOTP 설정을 대체합니다.';

  @override
  String get entryEditTotpInvalid => 'otpauth:// URI가 잘못되었습니다.';

  @override
  String get entryEditTotpApply => '적용';

  @override
  String get generatorSaveProfile => '프로필로 저장';

  @override
  String get generatorRemoveProfile => '프로필 제거';

  @override
  String get generatorProfileName => '프로필 이름';

  @override
  String get generatorProfileReserved => '기본 제공 프로필에서 사용하는 이름입니다.';

  @override
  String get fileSelectNotPersistent =>
      '이 파일은 앱이 열려 있는 동안에만 접근할 수 있습니다. 나중에 다시 선택해야 합니다.';

  @override
  String get deviceBlockedTitle => '안전하지 않은 기기';

  @override
  String get deviceBlockedBody =>
      '루팅 또는 탈옥했거나 안전하지 않게 설정된 기기에서는 KeePassMobile을 사용할 수 없습니다. 데이터베이스 보호를 위해 앱은 잠긴 상태로 유지됩니다.';

  @override
  String get entryIcon => '아이콘';

  @override
  String get entryEditChooseIcon => '아이콘 선택';

  @override
  String entryEditIconNumber(int number) {
    return '아이콘 $number';
  }

  @override
  String get entryExpires => '만료일 사용';

  @override
  String entryExpiresOn(String date) {
    return '$date 만료 예정';
  }

  @override
  String entryExpiredOn(String date) {
    return '$date 만료됨';
  }

  @override
  String get entryEditExpiryDate => '만료 날짜';

  @override
  String get entryTags => '태그';

  @override
  String get entryEditTagsHint => '쉼표나 세미콜론으로 구분';

  @override
  String get entryHistory => '기록';

  @override
  String entryHistoryVersion(String date) {
    return '$date 버전';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, 읽기 전용.';
  }

  @override
  String get entryHistoryRestore => '복원';

  @override
  String get entryHistoryDelete => '버전 삭제';

  @override
  String get entryHistoryRestoreConfirm => '이 버전을 복원할까요? 현재 버전은 기록에 남습니다.';

  @override
  String get entryHistoryDeleteConfirm => '기록에서 이 버전을 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String get entryHistoryUndated => '날짜가 없는 버전';

  @override
  String get close => '닫기';

  @override
  String get entryAttachments => '첨부 파일';

  @override
  String get entryEditAttachmentAdd => '첨부 파일 추가';

  @override
  String get entryEditAttachmentRemove => '첨부 파일 제거';

  @override
  String get entryEditAttachmentUnreadable => '선택한 파일을 읽을 수 없습니다.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return '파일 크기가 한도($size)를 초과합니다.';
  }

  @override
  String get entryEditAttachmentExistsTitle => '첨부 파일이 이미 있음';

  @override
  String entryEditAttachmentExists(String name) {
    return '이 항목에는 이미 ‘$name’ 첨부 파일이 있습니다. 교체할까요, 둘 다 보관할까요?';
  }

  @override
  String get entryEditAttachmentReplace => '교체';

  @override
  String get entryEditAttachmentRename => '둘 다 보관';

  @override
  String get entryAttachmentNoPreview => '이 파일 유형은 미리 볼 수 없습니다.';

  @override
  String entryAttachmentSave(String name) {
    return '$name 저장';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '‘$name’ 파일은 데이터베이스의 암호화 없이 저장됩니다. 파일에 접근할 수 있는 사람은 누구나 읽을 수 있습니다. 계속할까요?';
  }

  @override
  String get entryAttachmentSaveConfirm => '저장';

  @override
  String entryAttachmentSaved(String name) {
    return '첨부 파일을 저장했습니다: $name';
  }

  @override
  String get entryAttachmentSaveFailed => '첨부 파일을 저장할 수 없습니다.';

  @override
  String get entryUrlOpen => '브라우저에서 열기';

  @override
  String get entryUrlNotSupported => 'http 및 https 주소만 열 수 있습니다.';

  @override
  String get entryUrlNoApp => '이 주소를 열 수 있는 앱이 없습니다.';

  @override
  String get unlockBiometric => '생체 인증으로 잠금 해제';

  @override
  String get biometricPromptTitle => '데이터베이스 잠금 해제';

  @override
  String get biometricPromptCancel => '비밀번호 사용';

  @override
  String get biometricEnableTitle => '생체 인증 잠금 해제 켜기';

  @override
  String get biometricUpdateTitle => '생체 인증 잠금 해제 갱신';

  @override
  String get errorBiometricUnavailable =>
      '생체 인증을 사용할 수 없습니다. 기기에 지문이나 얼굴을 등록하고 화면 잠금을 설정하세요.';

  @override
  String get errorBiometricFailed => '생체 인증 잠금 해제에 실패했습니다. 비밀번호를 사용하세요.';

  @override
  String get errorBiometricInvalidated =>
      '기기의 생체 정보가 변경되어 생체 인증 잠금 해제가 꺼졌습니다. 비밀번호로 잠금을 해제한 다음 데이터베이스 설정에서 다시 켜세요.';

  @override
  String get errorBiometricStale =>
      '다른 곳에서 데이터베이스가 수정되었거나 키가 변경되었습니다. 비밀번호로 잠금을 해제하면 생체 인증 정보가 갱신됩니다.';

  @override
  String get dbSettingsBiometric => '생체 인증 잠금 해제';

  @override
  String get dbSettingsBiometricInfo =>
      '지문이나 얼굴로 이 데이터베이스를 엽니다. 기기에는 파생된 키만 저장되며 생체 인증으로 보호됩니다.';

  @override
  String get dbSettingsKdfLocked =>
      '생체 인증 잠금 해제를 사용하면 키 파생 설정이 고정됩니다. 바꾸려면 생체 인증 잠금 해제를 끄고 데이터베이스를 잠근 다음 비밀번호로 다시 여세요.';

  @override
  String get errorSaveKdfLocked =>
      '이 세션에서는 키 파생 설정을 변경할 수 없습니다. 비밀번호로 데이터베이스를 여세요.';

  @override
  String get changeKeyDoneBiometricOff =>
      '마스터 키가 변경되어 생체 인증 잠금 해제가 꺼졌습니다. 데이터베이스 설정에서 다시 켜세요.';

  @override
  String get biometricOfferTitle => '생체 인증 잠금 해제';

  @override
  String get biometricOfferBody =>
      '지문이나 얼굴로 이 데이터베이스를 열까요? 파생 키는 이 기기에 저장되며 생체 인증으로 보호됩니다. ‘다시 묻지 않음’을 선택하면 이 데이터베이스에 대해 다시 묻지 않습니다. 설정 → 데이터베이스 설정에서 켤 수 있습니다.';

  @override
  String get biometricOfferEnable => '켜기';

  @override
  String get biometricOfferNever => '다시 묻지 않음';

  @override
  String get biometricOfferEnabled => '생체 인증 잠금 해제를 켰습니다.';

  @override
  String get externalChangeTitle => '다른 곳에서 파일 변경됨';

  @override
  String externalChangeBody(String name) {
    return '‘$name’ 파일을 연 뒤 다른 앱이나 기기에서 수정했습니다. ‘동기화’는 두 버전을 병합합니다. ‘덮어쓰기’는 현재 버전으로 교체하므로 다른 곳에서 수정한 내용이 사라집니다.';
  }

  @override
  String get externalChangeSynchronize => '동기화';

  @override
  String get externalChangeOverwrite => '덮어쓰기';

  @override
  String get externalChangeCancel => '취소';

  @override
  String get errorSaveExternalCanceled =>
      '다른 곳에서 파일이 수정되어 저장을 취소했습니다. 변경 사항은 저장되지 않았습니다.';

  @override
  String get errorSyncKeyMismatch =>
      '다른 곳에서 수정된 파일의 마스터 키가 달라 동기화할 수 없습니다. 아무것도 기록하지 않았습니다.';

  @override
  String get errorSyncNeedsPassword =>
      '비밀번호가 없어 동기화할 수 없습니다. 데이터베이스를 잠그고 마스터 비밀번호로 다시 여세요. 아무것도 기록하지 않았습니다.';

  @override
  String get errorSyncDifferentDatabase =>
      '파일이 다른 데이터베이스로 교체되어 동기화할 수 없습니다. 아무것도 기록하지 않았습니다.';

  @override
  String get syncNow => '지금 동기화';

  @override
  String get syncInProgress => '동기화 중…';

  @override
  String get syncUnchanged => '파일이 변경되지 않아 동기화할 내용이 없습니다.';

  @override
  String get syncDone => '다른 곳에서 변경한 내용을 데이터베이스와 동기화했습니다.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'SSH 개인 키 사용';

  @override
  String get sshPrivateKey => 'OpenSSH 개인 키';

  @override
  String get sshChooseKey => '개인 키 파일 선택';

  @override
  String get sshPassphrase => '개인 키 암호문구';

  @override
  String get sshHostTitle => 'SSH 서버 확인';

  @override
  String sshHostBody(String server) {
    return '$server에 처음 연결합니다. 수락하기 전에 이 지문을 서버 관리자가 제공한 지문과 비교하세요.';
  }

  @override
  String get errorSshHostChanged =>
      '서버의 SSH 키가 바뀌어 연결을 차단했습니다. 관리자에게 서버의 신원을 확인하세요.';

  @override
  String get errorSshKey => '개인 키가 유효하지 않거나 암호문구가 틀렸습니다.';

  @override
  String get errorSftp => 'SFTP 작업에 실패했습니다. 권한과 서버의 이름 변경 지원 여부를 확인하세요.';

  @override
  String get errorRemoteConflict =>
      '저장 중에 서버 파일이 변경되었습니다. 서버에는 아무것도 기록하지 않았습니다. 동기화 후 다시 시도하세요.';

  @override
  String get settingsRemoteCache => '원격 데이터베이스 로컬 캐시';

  @override
  String get settingsRemoteCacheHint =>
      '암호화한 KDBX 사본을 백업 대상에서 제외해 보관합니다. 이 기능을 꺼도 업로드 대기 중인 변경 사항은 삭제되지 않습니다.';

  @override
  String get settingsRemoteCacheClear => '동기화된 로컬 사본 삭제';

  @override
  String get settingsRemoteCacheClearConfirm =>
      '업로드 대기 중인 변경 사항은 유지됩니다. 로컬 사본을 다시 만들려면 서버 연결이 필요합니다.';

  @override
  String get settingsRemoteCacheClearDone => '동기화된 사본 정리를 마쳤습니다.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      '일부 사본을 확인할 수 없거나 정리 중에 변경되었습니다.';

  @override
  String get cacheOffline => '오프라인 상태여서 암호화된 로컬 사본을 사용합니다.';

  @override
  String get cachePending => '변경 사항을 이 기기에 저장했습니다. 서버 업로드를 기다리는 중입니다.';

  @override
  String get cacheUnavailable => '로컬 캐시를 사용할 수 없습니다. 오프라인 사본이 없을 수 있습니다.';

  @override
  String get cacheChanged =>
      '다른 세션에서 로컬 사본이 변경되었습니다. 동기화하기 전에 데이터베이스를 다시 여세요. 덮어쓴 사본은 없습니다.';

  @override
  String get unlockFromCache => '서버에 연결하지 않고 로컬 사본 열기';

  @override
  String get cacheSyncFailed => '동기화에 실패했습니다. 로컬 사본은 유지됩니다.';

  @override
  String get unlockChooseAgain => '파일 다시 선택';

  @override
  String get groupCreate => '새 그룹';

  @override
  String get groupEdit => '그룹 편집';

  @override
  String get iconImport => '이미지 가져오기';

  @override
  String get iconCustom => '사용자 지정 아이콘';

  @override
  String get databasesClose => '데이터베이스 닫기';

  @override
  String get databasesMove => '다른 데이터베이스로 이동';

  @override
  String get databasesMoveIncomplete => '사본을 저장했지만 원본을 제거할 수 없습니다.';

  @override
  String get databasesCopy => '다른 데이터베이스로 복사';

  @override
  String get linkedDatabaseFailure =>
      '연결된 데이터베이스를 열 수 없습니다. 서버에 있다면 먼저 직접 열어 인증 정보를 저장하세요.';

  @override
  String get linkedDatabaseAdd => '연결할 데이터베이스 추가';

  @override
  String get linkedDatabaseAddHint =>
      '열려 있는 다른 데이터베이스를 연결하여 이 데이터베이스와 함께 자동으로 잠금을 해제합니다.';

  @override
  String get linkedDatabasePassword => '연결할 데이터베이스 비밀번호(이 데이터베이스에 저장)';

  @override
  String get linkedDatabaseDeviceWarning =>
      '이 연결에는 기기별 규칙이 포함되어 있습니다. 허용하면 이 기기에서 연결이 활성화됩니다.';

  @override
  String get linkedDatabaseTitle => '연결된 데이터베이스를 열까요?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database에 접근하도록 허용할까요? 키 파일: $keyFile. 이 연결에 대한 승인이 기억됩니다.';
  }

  @override
  String get linkedDatabaseAllow => '허용';

  @override
  String get databasesTitle => '열린 데이터베이스';

  @override
  String get databasesOpenAnother => '다른 데이터베이스 열기';

  @override
  String get searchGoToGroup => '그룹으로 이동';

  @override
  String get groupName => '그룹 이름';

  @override
  String get groupNameRequired => '그룹 이름을 입력하세요.';

  @override
  String get groupDelete => '그룹 삭제';

  @override
  String get groupDeleteToBin => '이 그룹과 모든 내용을 휴지통으로 이동할까요?';

  @override
  String get groupDeletePermanent => '이 그룹과 모든 내용을 영구 삭제할까요? 되돌릴 수 없습니다.';

  @override
  String get itemMoveTitle => '이동';

  @override
  String get itemNoDestination => '대상 그룹이 없습니다.';

  @override
  String get itemRestore => '복원';

  @override
  String get itemDuplicate => '복제';

  @override
  String get itemDuplicateSuffix => '사본';

  @override
  String get errorItemOperation => '이 항목 또는 대상 그룹에는 이 작업이 허용되지 않습니다.';

  @override
  String get errorFieldReference => '필드 참조를 확인할 수 없습니다.';

  @override
  String get searchOptions => '검색 옵션';

  @override
  String get searchFieldTitle => '제목';

  @override
  String get searchFieldUserName => '사용자 이름';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => '비밀번호';

  @override
  String get searchFieldNotes => '메모';

  @override
  String get searchFieldOther => '기타 필드';

  @override
  String get searchFieldTags => '태그';

  @override
  String get searchFieldGroup => '그룹 이름';

  @override
  String get searchCaseSensitive => '대소문자 구분';

  @override
  String get searchExcludeExpired => '만료된 항목 제외';

  @override
  String get searchRegex => '정규 표현식';

  @override
  String get searchRegexError => '표현식이 잘못되었거나 검색 시간이 초과되었습니다.';

  @override
  String get searchRegexSubmit => '검색을 제출하면 표현식이 실행됩니다.';

  @override
  String get autofillSaveTitle => '인증 정보 저장';

  @override
  String get autofillSaveDescription => '내용을 확인한 후 새 항목을 만드세요.';

  @override
  String get autofillSaveTarget => '웹사이트 또는 앱';

  @override
  String get autofillSaveUser => '사용자 이름';

  @override
  String get autofillSaveDatabase => '데이터베이스';

  @override
  String get autofillSavePassword => '비밀번호';

  @override
  String get autofillSaveConfirm => '항목 만들기';

  @override
  String get autofillSaveRetry => '이 화면을 닫고 로그인 정보를 다시 제출하여 재시도하세요.';

  @override
  String get groupAddTitle => '추가';

  @override
  String get templatesInstall => '기본 템플릿 추가';

  @override
  String get templatesInstallHint => '카드, Wi-Fi, 신분증 예시가 담긴 템플릿 그룹을 만듭니다.';

  @override
  String get templateShowAllFields => '모든 필드 표시';

  @override
  String get templatesInstallConfirm => '누락된 기본 템플릿을 데이터베이스에 추가할까요?';

  @override
  String get templatesInstallSuccess => '기본 템플릿을 사용할 수 있습니다.';

  @override
  String get templateGroup => '템플릿';

  @override
  String get templateIdCard => '신분증';

  @override
  String get templateWlan => '무선 LAN';

  @override
  String get templateNote => '보안 메모';

  @override
  String get templateCreditCard => '신용카드';

  @override
  String get templateMembership => '회원 정보';

  @override
  String get templateNumber => '번호';

  @override
  String get templateName => '이름';

  @override
  String get templatePlace => '발급 장소';

  @override
  String get templateIssueDate => '발급일';

  @override
  String get templateHolder => '카드 소유자';

  @override
  String get entryTemplateEmpty => '새 항목';

  @override
  String get entryMoreTemplates => '템플릿 더보기...';

  @override
  String get settingsExpireTan => '열어 본 TAN 항목을 만료 처리';

  @override
  String get settingsExpireTanHint => 'TAN 상세 정보를 열면 사용한 것으로 표시합니다.';

  @override
  String get entryEditTotpScan => 'QR 코드 스캔';

  @override
  String get entryEditTotpScanError => '카메라를 사용할 수 없습니다. 권한을 확인하고 다시 시도하세요.';

  @override
  String get entryColor => '색상';

  @override
  String get entryColorNone => '없음';

  @override
  String entryColorIndicator(String color) {
    return '색상: $color';
  }

  @override
  String get entryColorRed => '빨강';

  @override
  String get entryColorOrange => '주황';

  @override
  String get entryColorYellow => '노랑';

  @override
  String get entryColorGreen => '초록';

  @override
  String get entryColorTeal => '청록';

  @override
  String get entryColorBlue => '파랑';

  @override
  String get entryColorPurple => '보라';

  @override
  String get entryColorPink => '분홍';

  @override
  String get entryColorBrown => '갈색';

  @override
  String get entryColorGray => '회색';

  @override
  String get settingsLockInBackground => '백그라운드에서 잠금';

  @override
  String get settingsLockInBackgroundHint =>
      '다른 앱으로 전환하면 데이터베이스를 잠급니다. 이 앱에서 연 시스템 화면은 제외됩니다.';

  @override
  String get generatorSaveAsEntry => '새 항목으로 저장';

  @override
  String get generatorChooseGroup => '대상 그룹 선택';

  @override
  String get checkAllGood => '문제 없음';

  @override
  String get checkImprove => '개선할 수 있음';

  @override
  String get checkAttention => '주의 필요';

  @override
  String get checkEmpty => '분석할 비밀번호 없음';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '비밀번호 $count개를 분석했습니다.',
    );
    return '$_temp0 이 기기의 메모리에서만 점검했습니다.';
  }

  @override
  String get checkDuplicates => '중복';

  @override
  String get checkWeak => '취약한 비밀번호';

  @override
  String get checkOtherProtected => '기타 보호된 필드';

  @override
  String checkExclusions(String references) {
    return '점검 제외 대상: 휴지통의 항목, 템플릿, 빈 필드, TOTP 및 참조 $references.';
  }

  @override
  String checkSharedCount(int count) {
    return '$count개 항목에서 함께 사용';
  }

  @override
  String get checkVeryWeak => '매우 취약';

  @override
  String get checkWeakLevel => '취약';

  @override
  String get checkTooShort => '너무 짧음';

  @override
  String get checkDigitsOnly => '숫자로만 구성';

  @override
  String get checkLowVariety => '문자 종류가 적거나 반복됨';

  @override
  String get checkCommonPattern => '흔한 패턴 또는 단어';

  @override
  String get checkLimitedComplexity => '복잡도 낮음';

  @override
  String get checkProtectedExplanation =>
      'PIN, CVV, 보조 코드는 서비스에서 길이나 숫자 형식을 지정하는 경우가 많습니다. 더 길거나 고유한 값이 허용되는 경우에만 변경하세요.';

  @override
  String get checkReused => '재사용된 값';

  @override
  String get changeKeyCurrentPassword => '현재 마스터 비밀번호';

  @override
  String get changeKeyCurrentRequired => '현재 비밀번호를 입력하세요.';

  @override
  String get changeKeyWrongCurrentPassword => '현재 비밀번호가 틀렸습니다.';

  @override
  String get autofillNoFillableFields =>
      '이 항목에는 앱이나 웹사이트가 요청한 필드의 값이 없습니다. 사용자 이름이나 비밀번호를 추가한 후 다시 시도하세요.';

  @override
  String get dialogSaveUnencryptedTitle => '암호화하지 않고 저장';

  @override
  String get dialogRestoreVersionTitle => '버전 복원';

  @override
  String get dialogDeleteVersionTitle => '버전 삭제';

  @override
  String get dialogDiscardBody => '저장하지 않고 나가면 변경 사항이 사라집니다.';

  @override
  String get dialogGroupBody => '그룹 이름과 아이콘을 지정하세요.';

  @override
  String get dialogLinkedDatabaseBody => '연결할 데이터베이스를 선택하고 해당 비밀번호를 입력하세요.';

  @override
  String get dialogRemoteCredentialsBody => '서버에 연결할 인증 정보를 입력하세요.';

  @override
  String get dialogProfileBody => '이 옵션을 저장할 이름을 지정하세요.';

  @override
  String get dialogFill => '채우기';

  @override
  String get dialogAdd => '추가';

  @override
  String get iconImportTooLarge => '원본 이미지가 15 MB 한도를 초과합니다. 더 작은 파일을 선택하세요.';

  @override
  String get iconImportUnsupported =>
      '이 파일을 비트맵 이미지로 해석할 수 없습니다. PNG, JPEG 또는 WebP를 선택하세요.';

  @override
  String get iconImportReadError =>
      '파일을 읽을 수 없습니다. 파일을 사용할 수 없거나 제공자가 접근을 거부했을 수 있습니다. 다시 선택하세요.';

  @override
  String get iconImportOutputError =>
      '아이콘 PNG(96 × 96, 최대 1 MB)를 만들 수 없습니다. 다른 이미지를 사용하세요.';

  @override
  String get iconCropTitle => '아이콘 자르기';

  @override
  String get iconCropBody => '이미지를 이동하고 확대하거나 축소해 정사각형 아이콘에 맞추세요.';

  @override
  String get iconCropConfirm => '잘라낸 이미지 사용';

  @override
  String get iconCropZoomIn => '확대';

  @override
  String get iconCropZoomOut => '축소';

  @override
  String get generatorCombined => '조합';

  @override
  String get generatorSuffix => '무작위 접미사';

  @override
  String get generatorAdvanced => '고급 옵션';

  @override
  String get generatorStrengthLow => '낮은 엔트로피';

  @override
  String get generatorStrengthMedium => '보통 엔트로피';

  @override
  String get generatorStrengthHigh => '높은 엔트로피';

  @override
  String get generatorProfileSimple => '영문자와 숫자 12자';

  @override
  String get generatorProfileSpecial => '기호와 괄호를 포함한 12자';

  @override
  String get generatorProfileLong => '모든 문자 그룹에서 64자';

  @override
  String get generatorProfileWords => 'EFF 소문자 단어 7개';

  @override
  String get generatorProfileCombined => '첫 글자가 대문자인 단어 5개 + 문자 2개';

  @override
  String get generatorRequiredCharacters => '필수 문자';

  @override
  String get generatorRequiredCharactersHint =>
      '서로 비슷한 문자여도 지정한 각 문자가 하나씩 포함됩니다.';

  @override
  String get generatorCustomSeparator => '사용자 지정 구분 기호';

  @override
  String get recycleBinEmpty => '휴지통 비우기';

  @override
  String get recycleBinEmptyDescription =>
      '휴지통의 모든 항목과 하위 그룹을 영구 삭제합니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get recycleBinEmptyConfirm => '비우기';

  @override
  String get errorSaveRecovery =>
      '원본 파일이 불완전하거나 손상되었을 수 있습니다. 닫기 전에 검증된 암호화 사본을 지금 내보내세요. Android에서는 저장이 검증될 때까지 비공개 복구 사본이 유지됩니다.';
}
